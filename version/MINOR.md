# MINOR — Fitur Baru yang Kompatibel

Bagian **MINOR** adalah angka kedua pada `MAJOR.MINOR.PATCH`.
Naikkan MINOR jika menambah endpoint atau kemampuan baru tanpa merusak klien lama.

```text
MAJOR.MINOR.PATCH
        ▲
        └── angka ini
```

## Nilai saat ini

| Item | Nilai |
|---|---|
| MINOR | **0** |
| Contoh versi | `1.0.0` |
| Jika naik | `1.0.0` → `1.1.0` |

## Kapan MINOR harus naik

1. Menambah endpoint baru (misalnya `GET /api/nutrition/summary`).
2. Menambah field opsional baru di response.
3. Menambah parameter query opsional atau filter baru.
4. Menambah tabel/kolom database yang bersifat aditif.

## Yang wajib dilakukan saat MINOR naik

- [ ] Reset PATCH ke `0`: `X.Y.0`.
- [ ] Jalankan `pwsh version/bump.ps1 -Part minor -Message "..."` agar branch rilis `X.Y.0` dan tag `vX.Y.0` dibuat dan diverifikasi.
