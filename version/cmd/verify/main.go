package main

import (
	"encoding/json"
	"flag"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"strings"
)

type VersionData struct {
	Name          string `json:"name"`
	Package       string `json:"package"`
	VersionScheme string `json:"versionScheme"`
	Major         int    `json:"major"`
	Minor         int    `json:"minor"`
	Patch         int    `json:"patch"`
	Version       string `json:"version"`
	Branch        string `json:"branch"`
	GitTag        string `json:"gitTag"`
	UpdatedAt     string `json:"updatedAt"`
}

func normalizeArgs(args []string) []string {
	out := make([]string, 0, len(args))
	for _, a := range args {
		if strings.HasPrefix(a, "-") {
			trimmed := strings.TrimLeft(a, "-")
			lower := strings.ToLower(trimmed)
			switch lower {
			case "tag":
				a = "-tag"
			case "checkgit", "check-git":
				a = "-check-git"
			}
		}
		out = append(out, a)
	}
	return out
}

func findRepoRoot() (string, error) {
	exePath, err := os.Executable()
	if err == nil {
		dir := filepath.Dir(exePath)
		if _, err := os.Stat(filepath.Join(dir, "version.json")); err == nil {
			return filepath.Dir(dir), nil
		}
	}
	cwd, err := os.Getwd()
	if err != nil {
		return "", err
	}
	if _, err := os.Stat(filepath.Join(cwd, "version", "version.json")); err == nil {
		return cwd, nil
	}
	if _, err := os.Stat(filepath.Join(cwd, "version.json")); err == nil {
		return filepath.Dir(cwd), nil
	}
	return cwd, nil
}

func firstMatch(text, pattern string) string {
	re := regexp.MustCompile("(?m)" + pattern)
	m := re.FindStringSubmatch(text)
	if len(m) > 1 {
		return m[1]
	}
	return ""
}

func runGit(repoRoot string, args ...string) (string, int) {
	cmd := exec.Command("git", append([]string{"-C", repoRoot}, args...)...)
	out, err := cmd.Output()
	if err != nil {
		if ee, ok := err.(*exec.ExitError); ok {
			return strings.TrimSpace(string(out)), ee.ExitCode()
		}
		return "", 1
	}
	return strings.TrimSpace(string(out)), 0
}

func main() {
	fs := flag.NewFlagSet("verify", flag.ExitOnError)
	tagFlag := fs.String("tag", "", "Tag rilis yang diverifikasi, contoh: v1.0.0")
	checkGit := fs.Bool("check-git", false, "Verifikasi Git: tag annotated, commit tag dan HEAD termasuk dalam branch rilis X.Y.Z")
	_ = fs.Parse(normalizeArgs(os.Args[1:]))

	repoRoot, err := findRepoRoot()
	if err != nil {
		fmt.Fprintf(os.Stderr, "ERROR: gagal menentukan root repo: %v\n", err)
		os.Exit(1)
	}

	var errs []string
	addErr := func(msg string) { errs = append(errs, msg) }

	readRepoText := func(rel string) string {
		b, err := os.ReadFile(filepath.Join(repoRoot, rel))
		if err != nil {
			addErr(fmt.Sprintf("File tidak ditemukan: %s", rel))
			return ""
		}
		return string(b)
	}

	// 1. version/version.json
	vJsonText := readRepoText(filepath.Join("version", "version.json"))
	if vJsonText == "" {
		for _, e := range errs {
			fmt.Fprintln(os.Stderr, "ERROR:", e)
		}
		os.Exit(1)
	}
	var rawMap map[string]any
	if err := json.Unmarshal([]byte(vJsonText), &rawMap); err != nil {
		fmt.Fprintf(os.Stderr, "ERROR: version/version.json bukan JSON yang valid: %v\n", err)
		os.Exit(1)
	}
	for _, field := range []string{"major", "minor", "patch", "version", "branch", "gitTag"} {
		if _, ok := rawMap[field]; !ok || rawMap[field] == nil {
			addErr(fmt.Sprintf("version/version.json tidak memiliki field '%s'.", field))
		}
	}

	var data VersionData
	_ = json.Unmarshal([]byte(vJsonText), &data)

	version := fmt.Sprintf("%d.%d.%d", data.Major, data.Minor, data.Patch)
	expectedTag := "v" + version

	if data.Version != version {
		addErr(fmt.Sprintf("version/version.json: 'version' bernilai '%s', seharusnya '%s'.", data.Version, version))
	}
	if data.Branch != version {
		addErr(fmt.Sprintf("version/version.json: 'branch' bernilai '%s', seharusnya '%s' (branch rilis mengikuti versi X.Y.Z).", data.Branch, version))
	}
	if data.GitTag != expectedTag {
		addErr(fmt.Sprintf("version/version.json: 'gitTag' bernilai '%s', seharusnya '%s'.", data.GitTag, expectedTag))
	}

	// 2. pom.xml
	pom := readRepoText("pom.xml")
	pomVersion := firstMatch(pom, `<artifactId>backendfitsense</artifactId>\s*<version>([^<]+)</version>`)
	if pomVersion != version {
		addErr(fmt.Sprintf("pom.xml: version bernilai '%s', seharusnya '%s'.", pomVersion, version))
	}

	// 3. VERSION.md
	versionMd := readRepoText("VERSION.md")
	mdVersion := firstMatch(versionMd, `^\| Versi \| \*\*([^*]+)\*\* \|`)
	mdBranch := firstMatch(versionMd, "^\\| Branch \\| `([^`]+)` \\|")
	mdTag := firstMatch(versionMd, "^\\| Tag Git \\| `([^`]+)` \\|")
	if mdVersion != version {
		addErr(fmt.Sprintf("VERSION.md: baris '| Versi |' bernilai '%s', seharusnya '%s'.", mdVersion, version))
	}
	if mdBranch != version {
		addErr(fmt.Sprintf("VERSION.md: baris '| Branch |' bernilai '%s', seharusnya '%s'.", mdBranch, version))
	}
	if mdTag != expectedTag {
		addErr(fmt.Sprintf("VERSION.md: baris '| Tag Git |' bernilai '%s', seharusnya '%s'.", mdTag, expectedTag))
	}
	if !strings.Contains(versionMd, "<version>"+version+"</version>") {
		addErr(fmt.Sprintf("VERSION.md: tidak menemukan '<version>%s</version>' pada baris sumber versi.", version))
	}
	if !strings.Contains(versionMd, "| Backend API (`backendfitsense`) | "+version+" |") {
		addErr(fmt.Sprintf("VERSION.md: baris kompatibilitas backend bukan '%s'.", version))
	}
	if !strings.Contains(versionMd, "| "+version+" |") {
		addErr(fmt.Sprintf("VERSION.md: riwayat versi tidak memuat baris untuk '%s'.", version))
	}

	// 4. version/README.md
	readme := readRepoText(filepath.Join("version", "README.md"))
	readmeChecks := []struct {
		pattern  string
		expected string
		label    string
	}{
		{`^\| MAJOR \| \*\*(\d+)\*\* \|`, fmt.Sprintf("%d", data.Major), "MAJOR"},
		{`^\| MINOR \| \*\*(\d+)\*\* \|`, fmt.Sprintf("%d", data.Minor), "MINOR"},
		{`^\| PATCH \| \*\*(\d+)\*\* \|`, fmt.Sprintf("%d", data.Patch), "PATCH"},
		{`^\| Versi lengkap \| \*\*([^*]+)\*\* \|`, version, "Versi lengkap"},
	}
	for _, c := range readmeChecks {
		val := firstMatch(readme, c.pattern)
		if val != c.expected {
			addErr(fmt.Sprintf("version/README.md: baris '| %s |' bernilai '%s', seharusnya '%s'.", c.label, val, c.expected))
		}
	}
	if !strings.Contains(readme, "| "+version+" |") {
		addErr(fmt.Sprintf("version/README.md: riwayat versi tidak memuat baris untuk '%s'.", version))
	}

	// 5. Git verification
	if *tagFlag != "" {
		if *tagFlag != expectedTag {
			addErr(fmt.Sprintf("Tag '%s' tidak sesuai dengan versi di version.json ('%s').", *tagFlag, expectedTag))
		}
		if *checkGit {
			if _, err := exec.LookPath("git"); err != nil {
				addErr("Git tidak ditemukan di PATH; verifikasi Git tidak dapat dijalankan.")
			} else {
				inside, code := runGit(repoRoot, "rev-parse", "--is-inside-work-tree")
				if code != 0 || inside != "true" {
					addErr(fmt.Sprintf("Bukan repositori Git: %s", repoRoot))
				} else {
					tagType, code := runGit(repoRoot, "cat-file", "-t", "refs/tags/"+*tagFlag)
					tagCommit := ""
					if code != 0 || tagType != "tag" {
						addErr(fmt.Sprintf("Tag '%s' tidak ditemukan atau bukan annotated tag (buat dengan 'git tag -a').", *tagFlag))
					} else {
						tagCommit, code = runGit(repoRoot, "rev-parse", *tagFlag+"^{commit}")
						if code != 0 || tagCommit == "" {
							addErr(fmt.Sprintf("Tidak dapat membaca commit dari tag '%s'.", *tagFlag))
						}
					}

					checkedRefs := 0
					branchContainsHead := false
					branchContainsTag := false
					for _, candidate := range []string{"refs/heads/" + version, "refs/remotes/origin/" + version} {
						sha, c := runGit(repoRoot, "rev-parse", "--verify", "--quiet", candidate)
						if c != 0 || sha == "" {
							continue
						}
						checkedRefs++
						if !branchContainsHead {
							_, hc := runGit(repoRoot, "merge-base", "--is-ancestor", "HEAD", candidate)
							if hc == 0 {
								branchContainsHead = true
							}
						}
						if tagCommit != "" && !branchContainsTag {
							_, tc := runGit(repoRoot, "merge-base", "--is-ancestor", tagCommit, candidate)
							if tc == 0 {
								branchContainsTag = true
							}
						}
					}
					if checkedRefs == 0 {
						addErr(fmt.Sprintf("Branch rilis '%s' tidak ditemukan (lokal maupun origin).", version))
					} else {
						if !branchContainsHead {
							addErr(fmt.Sprintf("Commit HEAD tidak termasuk dalam branch rilis '%s' (lokal maupun origin).", version))
						}
						if tagCommit != "" && !branchContainsTag {
							addErr(fmt.Sprintf("Commit tag '%s' (%s) tidak termasuk dalam branch rilis '%s' (lokal maupun origin).", *tagFlag, tagCommit, version))
						}
					}
				}
			}
		}
	}

	if len(errs) > 0 {
		fmt.Fprintln(os.Stderr, "")
		fmt.Fprintln(os.Stderr, "Verifikasi versioning GAGAL:")
		for _, e := range errs {
			fmt.Fprintln(os.Stderr, "  -", e)
		}
		os.Exit(1)
	}

	fmt.Printf("OK: versi %s | branch rilis %s | tag %s\n", version, version, expectedTag)
	if *tagFlag != "" {
		suffix := ""
		if *checkGit {
			suffix = ", commit, dan branch rilis"
		}
		fmt.Printf("OK: tag %s cocok dengan versi%s\n", *tagFlag, suffix)
	}
}
