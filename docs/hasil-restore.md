# Hasil Pengujian Backup dan Restore Database

## Identitas

- Nama: Aditya Zaki Moreno
- NIM: A11.2025.16602
- Kelompok: A11.4302
- Mata Kuliah: Sistem Operasi

## Tujuan Pengujian

Memastikan bahwa file backup database dapat digunakan
untuk memulihkan data ketika terjadi kehilangan atau
kerusakan database utama.

## Informasi Backup

| Komponen | Keterangan |
|---|---|
| Database utama | db_16602 |
| Database pengujian | db_16602_restore |
| Tabel | mahasiswa |
| Format backup | SQL GZIP |
| Jadwal backup | Setiap hari pukul 02.00 |
| Lokasi backup | /var/backups/db/ |
| File backup | db_16602_20261229_124338.sql.gz |

## Hasil Pengujian

| Pengujian | Hasil |
|---|---|
| Pemeriksaan integritas GZIP | Berhasil |
| Pembuatan database pengujian | Berhasil |
| Proses restore | Berhasil |
| Jumlah data database asli | 3 |
| Jumlah data database restore | 3 |
| Kesesuaian jumlah data | Sesuai |

## Kesimpulan

Berdasarkan hasil pengujian, proses restore database
berhasil dilakukan menggunakan file backup yang tersedia.
Tabel mahasiswa berhasil dipulihkan dengan jumlah tiga
baris data yang sama dengan database utama pada saat
pengujian. Pengujian dilakukan menggunakan database
terpisah untuk menjaga database utama.
