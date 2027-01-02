# MAJOR — Perubahan Besar / Breaking

Bagian **MAJOR** adalah angka pertama pada `MAJOR.MINOR.PATCH`.
Naikkan MAJOR jika perubahan membuat klien lama (mobile/ML) tidak kompatibel lagi dengan API backend.

```text
MAJOR.MINOR.PATCH
  ▲
  └── angka ini
```

## Nilai saat ini

| Item | Nilai |
|---|---|
| MAJOR | **1** |
| Contoh versi | `1.0.0` |
| Jika naik | `1.0.0` → `2.0.0` |

## Kapan MAJOR harus naik

1. Menghapus endpoint atau field JSON yang dipakai klien.
2. Mengganti path/verb endpoint (misalnya `/api/activity` → `/api/v2/activities`).
3. Mengubah tipe atau format field response secara tidak kompatibel.
4. Mengubah aturan autentikasi/otorisasi yang mewajibkan update klien.
5. Mengubah skema database secara tidak kompatibel tanpa migrasi mundur.

## Yang wajib dilakukan saat MAJOR naik

- [ ] Reset MINOR dan PATCH ke `0`: `X.0.0`.
- [ ] Jalankan `pwsh version/bump.ps1 -Part major -Message "..."` agar branch rilis `X.0.0` dan tag `vX.0.0` dibuat dan diverifikasi.
