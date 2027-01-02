#Requires -Version 7.0
<#
.SYNOPSIS
  Verifikasi konsistensi versioning FitSense Backend API (versi, branch rilis, dan tag Git).

.DESCRIPTION
  Membaca version/version.json sebagai sumber kebenaran lalu memastikan:
    - pom.xml, VERSION.md, dan version/README.md cocok.
    - Branch rilis di version.json sama dengan versi X.Y.Z.
    - Tag Git di version.json sama dengan vX.Y.Z.
  Jika -Tag diisi, tag yang diberikan harus sama dengan versi di version.json.
  Jika -CheckGit dipakai bersama -Tag, skrip juga memastikan tag berupa annotated tag,
  commit tag termasuk dalam branch rilis X.Y.Z, dan commit HEAD juga termasuk
  dalam branch rilis X.Y.Z (lokal atau origin).

.PARAMETER Tag
  Tag rilis yang diverifikasi, contoh: v1.0.0.

.PARAMETER CheckGit
  Verifikasi Git: tag annotated, commit tag dan HEAD termasuk dalam branch rilis X.Y.Z.

.EXAMPLE
  pwsh version/verify.ps1

.EXAMPLE
  pwsh version/verify.ps1 -Tag v1.0.0 -CheckGit
#>
[CmdletBinding()]
param(
    [string]$Tag = '',
    [switch]$CheckGit
)

$ErrorActionPreference = 'Stop'
$VersionDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Split-Path -Parent $VersionDir

$errors = [System.Collections.Generic.List[string]]::new()
function Add-Error {
    param([Parameter(Mandatory)][string]$Message)
    [void]$errors.Add($Message)
}

function Read-RepoText {
    param([Parameter(Mandatory)][string]$RelativePath)
    $full = Join-Path $RepoRoot $RelativePath
    if (-not (Test-Path -LiteralPath $full -PathType Leaf)) {
        Add-Error "File tidak ditemukan: $RelativePath"
        return ''
    }
    return [System.IO.File]::ReadAllText($full)
}

function Get-FirstMatch {
    param(
        [Parameter(Mandatory)][AllowEmptyString()][string]$Text,
        [Parameter(Mandatory)][string]$Pattern
    )
    $m = [regex]::Match($Text, $Pattern, [System.Text.RegularExpressions.RegexOptions]::Multiline)
    if ($m.Success) { return $m.Groups[1].Value }
    return $null
}

# ---------------------------------------------------------------------------
# 1. version/version.json
# ---------------------------------------------------------------------------

$versionJson = Read-RepoText 'version/version.json'
$data = $null
if ($versionJson) {
    try {
        $data = $versionJson | ConvertFrom-Json
    } catch {
        Add-Error "version/version.json bukan JSON yang valid: $($_.Exception.Message)"
    }
}
if ($null -eq $data) {
    $errors | ForEach-Object { Write-Host "ERROR: $_" -ForegroundColor Red }
    exit 1
}

foreach ($field in @('major', 'minor', 'patch', 'version', 'branch', 'gitTag')) {
    if ($null -eq $data.$field) {
        Add-Error "version/version.json tidak memiliki field '$field'."
    }
}

$major = [int]$data.major
$minor = [int]$data.minor
$patch = [int]$data.patch
$version = "$major.$minor.$patch"
$expectedTag = "v$version"

if ([string]$data.version -ne $version) {
    Add-Error "version/version.json: 'version' bernilai '$($data.version)', seharusnya '$version'."
}
if ([string]$data.branch -ne $version) {
    Add-Error "version/version.json: 'branch' bernilai '$($data.branch)', seharusnya '$version' (branch rilis mengikuti versi X.Y.Z)."
}
if ([string]$data.gitTag -ne $expectedTag) {
    Add-Error "version/version.json: 'gitTag' bernilai '$($data.gitTag)', seharusnya '$expectedTag'."
}

# ---------------------------------------------------------------------------
# 2. pom.xml
# ---------------------------------------------------------------------------

$pom = Read-RepoText 'pom.xml'
$pomVersion = Get-FirstMatch $pom '<artifactId>backendfitsense</artifactId>\s*<version>([^<]+)</version>'
if ($pomVersion -ne $version) {
    Add-Error "pom.xml: version bernilai '$pomVersion', seharusnya '$version'."
}

# ---------------------------------------------------------------------------
# 3. VERSION.md
# ---------------------------------------------------------------------------

$versionMd = Read-RepoText 'VERSION.md'
$mdVersion = Get-FirstMatch $versionMd '^\| Versi \| \*\*([^*]+)\*\* \|'
$mdBranch = Get-FirstMatch $versionMd '^\| Branch \| `([^`]+)` \|'
$mdTag = Get-FirstMatch $versionMd '^\| Tag Git \| `([^`]+)` \|'
if ($mdVersion -ne $version) {
    Add-Error "VERSION.md: baris '| Versi |' bernilai '$mdVersion', seharusnya '$version'."
}
if ($mdBranch -ne $version) {
    Add-Error "VERSION.md: baris '| Branch |' bernilai '$mdBranch', seharusnya '$version'."
}
if ($mdTag -ne $expectedTag) {
    Add-Error "VERSION.md: baris '| Tag Git |' bernilai '$mdTag', seharusnya '$expectedTag'."
}
if ($versionMd -notmatch [regex]::Escape("<version>$version</version>")) {
    Add-Error "VERSION.md: tidak menemukan '<version>$version</version>' pada baris sumber versi."
}
if (-not $versionMd.Contains(('| Backend API (`backendfitsense`) | ' + $version + ' |'))) {
    Add-Error "VERSION.md: baris kompatibilitas backend bukan '$version'."
}
if (-not $versionMd.Contains("| $version |")) {
    Add-Error "VERSION.md: riwayat versi tidak memuat baris untuk '$version'."
}

# ---------------------------------------------------------------------------
# 4. version/README.md
# ---------------------------------------------------------------------------

$readme = Read-RepoText 'version/README.md'
$readmeFields = @(
    @{ Pattern = '^\| MAJOR \| \*\*(\d+)\*\* \|'; Expected = "$major"; Label = 'MAJOR' },
    @{ Pattern = '^\| MINOR \| \*\*(\d+)\*\* \|'; Expected = "$minor"; Label = 'MINOR' },
    @{ Pattern = '^\| PATCH \| \*\*(\d+)\*\* \|'; Expected = "$patch"; Label = 'PATCH' },
    @{ Pattern = '^\| Versi lengkap \| \*\*([^*]+)\*\* \|'; Expected = $version; Label = 'Versi lengkap' }
)
foreach ($field in $readmeFields) {
    $value = Get-FirstMatch $readme $field.Pattern
    if ($value -ne $field.Expected) {
        Add-Error "version/README.md: baris '| $($field.Label) |' bernilai '$value', seharusnya '$($field.Expected)'."
    }
}
if (-not $readme.Contains("| $version |")) {
    Add-Error "version/README.md: riwayat versi tidak memuat baris untuk '$version'."
}

# ---------------------------------------------------------------------------
# 5. Tag Git (opsional)
# ---------------------------------------------------------------------------

if ($Tag) {
    if ($Tag -ne $expectedTag) {
        Add-Error "Tag '$Tag' tidak sesuai dengan versi di version.json ('$expectedTag')."
    }

    if ($CheckGit) {
        if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
            Add-Error 'Git tidak ditemukan di PATH; verifikasi Git tidak dapat dijalankan.'
        } else {
            $inside = (& git -C $RepoRoot rev-parse --is-inside-work-tree 2>$null | Out-String).Trim()
            if ($LASTEXITCODE -ne 0 -or $inside -ne 'true') {
                Add-Error "Bukan repositori Git: $RepoRoot"
            } else {
                $tagType = (& git -C $RepoRoot cat-file -t "refs/tags/$Tag" 2>$null | Out-String).Trim()
                $tagCommit = ''
                if ($LASTEXITCODE -ne 0 -or $tagType -ne 'tag') {
                    Add-Error "Tag '$Tag' tidak ditemukan atau bukan annotated tag (buat dengan 'git tag -a')."
                } else {
                    $tagCommit = (& git -C $RepoRoot rev-parse "$Tag^{commit}" 2>$null | Out-String).Trim()
                    if ($LASTEXITCODE -ne 0 -or -not $tagCommit) {
                        Add-Error "Tidak dapat membaca commit dari tag '$Tag'."
                    }
                }

                $checkedRefs = 0
                $branchContainsHead = $false
                $branchContainsTag = $false
                foreach ($candidate in @("refs/heads/$version", "refs/remotes/origin/$version")) {
                    $branchSha = (& git -C $RepoRoot rev-parse --verify --quiet $candidate 2>$null | Out-String).Trim()
                    if ($LASTEXITCODE -ne 0 -or -not $branchSha) { continue }
                    $checkedRefs++
                    if (-not $branchContainsHead) {
                        & git -C $RepoRoot merge-base --is-ancestor HEAD $candidate 2>$null
                        if ($LASTEXITCODE -eq 0) { $branchContainsHead = $true }
                    }
                    if ($tagCommit -and -not $branchContainsTag) {
                        & git -C $RepoRoot merge-base --is-ancestor $tagCommit $candidate 2>$null
                        if ($LASTEXITCODE -eq 0) { $branchContainsTag = $true }
                    }
                }
                if ($checkedRefs -eq 0) {
                    Add-Error "Branch rilis '$version' tidak ditemukan (lokal maupun origin)."
                } else {
                    if (-not $branchContainsHead) {
                        Add-Error "Commit HEAD tidak termasuk dalam branch rilis '$version' (lokal maupun origin)."
                    }
                    if ($tagCommit -and -not $branchContainsTag) {
                        Add-Error "Commit tag '$Tag' ($tagCommit) tidak termasuk dalam branch rilis '$version' (lokal maupun origin)."
                    }
                }
            }
        }
    }
}

# ---------------------------------------------------------------------------
# Hasil
# ---------------------------------------------------------------------------

if ($errors.Count -gt 0) {
    Write-Host ''
    Write-Host 'Verifikasi versioning GAGAL:' -ForegroundColor Red
    foreach ($e in $errors) {
        Write-Host "  - $e" -ForegroundColor Red
    }
    exit 1
}

Write-Host "OK: versi $version | branch rilis $version | tag $expectedTag"
if ($Tag) {
    $suffix = if ($CheckGit) { ', commit, dan branch rilis' } else { '' }
    Write-Host "OK: tag $Tag cocok dengan versi$suffix"
}
exit 0
