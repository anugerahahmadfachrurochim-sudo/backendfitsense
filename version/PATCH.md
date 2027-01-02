# PATCH — Perbaikan Bug

Bagian **PATCH** adalah angka ketiga pada `MAJOR.MINOR.PATCH`.
Naikkan PATCH jika hanya memperbaiki bug atau melakukan perbaikan internal tanpa menambah fitur dan tanpa mengubah kontrak API.

```text
MAJOR.MINOR.PATCH
              ▲
              └── angka ini
```

## Nilai saat ini

| Item | Nilai |
|---|---|
| PATCH | **0** |
| Contoh versi | `1.0.0` |
| Jika naik | `1.0.0` → `1.0.1` |

## Kapan PATCH harus naik

1. Memperbaiki validasi input atau error 500 pada kondisi tertentu.
2. Memperbaiki perhitungan agregat (kalori, langkah, durasi tidur).
3. Memperbaiki query/performa tanpa mengubah response.
4. Update dependensi keamanan (patch) tanpa mengubah perilaku.

## Yang wajib dilakukan saat PATCH naik

- [ ] Naikkan angka PATCH: `X.Y.Z`.
- [ ] Jalankan `pwsh version/bump.ps1 -Part patch -Message "..."` agar branch rilis `X.Y.Z` dan tag `vX.Y.Z` dibuat dan diverifikasi.
