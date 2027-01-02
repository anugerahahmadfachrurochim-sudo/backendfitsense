# version/ — Versi FitSense Backend API

Folder ini adalah pusat informasi **versioning FitSense Backend API** (Spring Boot).
Format versi mengikuti **Semantic Versioning 2.0.0 (SemVer)**:

```text
MAJOR.MINOR.PATCH
  │     │     └── PATCH : perbaikan bug
  │     └──────── MINOR : fitur / endpoint baru yang kompatibel
  └────────────── MAJOR : perubahan besar / breaking change
```

## Versi saat ini

| Bagian | Nilai | Keterangan |
|---|---|---|
| MAJOR | **1** | Angka major saat ini |
| MINOR | **0** | Angka minor saat ini |
| PATCH | **0** | Angka patch saat ini |
| Versi lengkap | **1.0.0** | Ditulis di `pom.xml` → `<version>1.0.0</version>` |

## Isi folder ini

| File | Isi |
|---|---|
| [`README.md`](README.md) | Ringkasan aturan versioning (dokumen ini) |
| [`MAJOR.md`](MAJOR.md) | Panduan lengkap kapan & bagaimana menaikkan MAJOR |
| [`MINOR.md`](MINOR.md) | Panduan lengkap kapan & bagaimana menaikkan MINOR |
| [`PATCH.md`](PATCH.md) | Panduan lengkap kapan & bagaimana menaikkan PATCH |
| [`version.json`](version.json) | Versi saat ini dalam format mesin (major/minor/patch/branch/gitTag) |
| [`bump.exe`](bump.exe) | Script bump otomatis: naikkan versi, siapkan branch rilis `X.Y.Z`, update semua file, test, commit di branch rilis, annotated tag `vX.Y.Z`, verifikasi, push branch dan tag |
| [`verify.exe`](verify.exe) | Script verifikasi: cocokkan versi di semua file, branch rilis `X.Y.Z`, tag `vX.Y.Z`, dan (dengan `-CheckGit`) keberadaan annotated tag serta branch rilis di Git |

## Riwayat versi

| Versi | Jenis | Perubahan |
|---|---|---|
| 1.0.0 | MAJOR awal | Rilis stabil pertama backend FitSense |
