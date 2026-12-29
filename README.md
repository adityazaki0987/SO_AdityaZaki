# Capstone Projek Tahap 1 & Tahap 2 — Sistem Operasi

Repositori dokumentasi dan skrip pendukung milik **Aditya Zaki Moreno** (`A11.2025.16602`, Kelompok A11.4302).

## Isi Repositori
- `docs/laporan-tahap1-ringkasan.md` — Ringkasan tersanitasi dari `laporan zaki.docx` (DNS, Panel Admin, FTP, Mail/Roundcube).
- `docs/verifikasi-tahap2.md` — Catatan SSH key hardening, `~/.my.cnf`, serta validasi backup/restore (`CHECKSUM TABLE` & `COUNT(*)`).
- `scripts/backup_db.sh` — Skrip backup basis data terkompresi dan validasi `gzip -t` tanpa kredensial hardcode.
- `.gitignore` — Aturan pengecualian file kredensial, kunci privat, dan arsip dump mentah.
