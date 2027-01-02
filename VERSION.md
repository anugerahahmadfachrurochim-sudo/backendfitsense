# VERSION — FitSense Backend API

Panduan lengkap versioning untuk **backendfitsense** (FitSense API, Spring Boot).

Aplikasi ini memakai **Semantic Versioning 2.0.0 (SemVer)** dengan format:

```text
MAJOR.MINOR.PATCH
  │     │     └── perbaikan bug / patch (tidak mengubah API)
  │     └──────── fitur baru yang kompatibel ke belakang
  └────────────── perubahan besar / breaking change
```

## Versi saat ini

| Item | Nilai |
|---|---|
| Versi | **1.0.0** |
| Branch | `1.0.0` |
| Tag Git | `v1.0.0` |
| Sumber versi di kode | `pom.xml` → `<version>1.0.0</version>` |

## Arti setiap angka

### 1. MAJOR — perubahan besar / breaking change

Naikkan **MAJOR** (dan reset MINOR & PATCH ke `0`) jika perubahan membuat klien lama
tidak bisa lagi bekerja tanpa penyesuaian, atau mengubah kontrak API secara sengaja.

Contoh untuk backend FitSense:

- Menghapus endpoint atau field JSON yang sebelumnya dipakai mobile.
- Mengganti path/verb endpoint, misalnya `/api/activity` → `/api/v2/activities`.
- Mengubah tipe atau format field response (contoh: `heartRate` dari integer menjadi object).
- Mengubah aturan autentikasi/otorisasi yang mewajibkan update mobile.
- Mengubah skema database secara tidak kompatibel tanpa migrasi mundur.
- Mengganti framework/runtime utama (misalnya migrasi besar Spring Boot).

Efek: `1.4.2 → 2.0.0`

### 2. MINOR — fitur baru yang kompatibel

Naikkan **MINOR** (dan reset PATCH ke `0`) jika menambah fitur atau endpoint baru
tanpa merusak klien yang sudah ada.

Contoh untuk backend FitSense:

- Menambah endpoint baru, misalnya `GET /api/nutrition/summary`.
- Menambah field opsional baru di response (klien lama tetap jalan).
- Menambah parameter query opsional atau filter baru.
- Menambah dukungan locale/terjemahan baru.
- Menambah integrasi baru yang tidak mengubah alur lama (misalnya adapter wearable baru).
- Menambah tabel/kolom database yang bersifat aditif.

Efek: `1.4.2 → 1.5.0`

### 3. PATCH — perbaikan bug

Naikkan **PATCH** jika hanya memperbaiki bug atau melakukan perubahan internal
tanpa menambah fitur dan tanpa mengubah kontrak API.

Contoh untuk backend FitSense:

- Memperbaiki validasi input yang salah menerima data tidak valid.
- Memperbaiki error 500 pada kondisi tertentu.
- Memperbaiki perhitungan agregat (kalori, langkah, durasi tidur).
- Memperbaiki penanganan zona waktu atau tanggal.
- Memperbaiki query/performa tanpa mengubah response.
- Update dependensi keamanan (patch) yang tidak mengubah perilaku.

Efek: `1.4.2 → 1.4.3`

## Aturan penting

1. Format selalu `MAJOR.MINOR.PATCH` dengan angka bulat non-negatif, tanpa awalan `v`
   di dalam file versi (`v1.0.0` hanya dipakai untuk tag Git).
2. Satu rilis hanya menaikkan **satu** angka:
   - Breaking → MAJOR naik, MINOR dan PATCH jadi `0`.
   - Fitur baru → MINOR naik, PATCH jadi `0`.
   - Bug fix → PATCH naik.
3. **1.0.0** adalah rilis stabil pertama; setelah rilis, isi versi yang sudah
   dipublikasikan tidak boleh diubah — buat versi baru.
4. Sebelum 1.0.0 (`0.y.z`) aplikasi masih tahap awal, API boleh berubah kapan saja;
   PATCH dipakai untuk perbaikan, MINOR untuk fitur.
5. Pre-release ditulis dengan tanda hubung: `1.0.0-alpha.1`, `1.0.0-beta.1`,
   `1.0.0-rc.1`. Build metadata dengan tanda plus: `1.0.0+build.42`.
6. Urutan versi: `1.0.0-alpha.1 < 1.0.0-beta.1 < 1.0.0-rc.1 < 1.0.0 < 1.0.1 < 1.1.0 < 2.0.0`.

## Cara menentukan kenaikan versi

Tanyakan berurutan:

1. Apakah ada klien (mobile/watch) atau pengguna API yang **rusak** oleh perubahan ini? → **MAJOR**
2. Apakah ada **endpoint/fitur/field baru** yang bisa dipakai? → **MINOR**
3. Apakah hanya **memperbaiki yang salah** tanpa fitur baru? → **PATCH**

Jika ragu antara dua pilihan, pilih yang lebih tinggi dampaknya bagi konsumen API.

## Contoh riwayat versi

| Versi | Jenis | Perubahan |
|---|---|---|
| 1.0.0 | MAJOR awal | Rilis stabil pertama backend FitSense |
| 1.0.1 | PATCH | Perbaiki validasi log aktivitas |
| 1.0.2 | PATCH | Perbaiki perhitungan agregat tidur |
| 1.1.0 | MINOR | Tambah endpoint ringkasan nutrisi |
| 1.1.1 | PATCH | Perbaiki error 500 saat profil kosong |
| 1.2.0 | MINOR | Tambah field opsional `source` di response aktivitas |
| 2.0.0 | MAJOR | Ubah format response health records (breaking) |

## Rilis, branch, dan tag Git

- Branch rilis aktif: `1.0.0` (mengikuti nomor MAJOR.MINOR.PATCH rilis berjalan).
- Setiap rilis stabil diberi tag: `v<MAJOR>.<MINOR>.<PATCH>` (contoh `v1.0.0`).
- Pre-release boleh diberi tag `v1.0.0-rc.1`.
- Perubahan yang masuk sebelum rilis ditulis di changelog/commit; setelah rilis,
  naikkan versi sebelum push perubahan berikutnya.

## Kompatibilitas antar komponen FitSense

| Komponen | Versi saat ini | Catatan kompatibilitas |
|---|---|---|
| Backend API (`backendfitsense`) | 1.0.0 | Kontrak API untuk mobile & ML |
| Mobile (`mobilefitsense`) | 1.0.0+1 | Klien utama API |
| ML (`machine-learning-fitsense`) | 1.0.0 | Dipanggil backend untuk prediksi |

- Perubahan **MINOR** backend harus tetap kompatibel dengan mobile versi 1.x.
- Perubahan **MAJOR** backend wajib disertai penyesuaian mobile dan catatan rilis.
- Perubahan internal ML yang tidak mengubah kontrak backend tidak perlu menaikkan versi backend.

## Checklist sebelum rilis

- [ ] Tentukan jenis perubahan (MAJOR / MINOR / PATCH).
- [ ] Jalankan `pwsh version/bump.ps1 -Part <major|minor|patch> -Message "..."` (otomatis memperbarui `version/version.json`, `pom.xml`, `VERSION.md`, `version/*.md`, menjalankan test, membuat branch rilis `X.Y.Z`, commit, annotated tag `vX.Y.Z`, verifikasi `version/verify.ps1`, dan push branch + tag).
- [ ] Untuk verifikasi manual kapan saja, jalankan `pwsh version/verify.ps1 -Tag vX.Y.Z -CheckGit`.
