# Deployment Runbook Capstone Tahap 2

## 1. Identitas

- Nama: Aditya Zaki Moreno
- NIM: A11.2025.16602
- Kelompok: A11.4302
- Mata Kuliah: Sistem Operasi
- Universitas Dian Nuswantoro

## 2. Tujuan

Dokumentasi ini menjelaskan pengelolaan layanan Ubuntu Server,
pemeriksaan konfigurasi, keamanan jaringan, serta prosedur
backup dan pemulihan database aplikasi UTS.

## 3. Lingkungan Server

| Komponen | Keterangan |
|---|---|
| Sistem Operasi | Ubuntu Server |
| IP Server | 192.168.16.62 |
| Domain | 16602.local |
| Subdomain | admin.16602.local |
| Database | db_16602 |
| Web Server | Apache2 |
| DNS Server | BIND9 |
| FTP Server | vsftpd |
| Mail Server | Postfix dan Dovecot |
| Webmail | Roundcube |

## 4. Fungsi dan Lokasi Konfigurasi

| Layanan | Fungsi | Lokasi Konfigurasi |
|---|---|---|
| Apache2 | Web server | /etc/apache2/sites-available/ |
| BIND9 | Resolusi domain | /etc/bind/ |
| MariaDB | Penyimpanan data | /etc/mysql/mariadb.conf.d/ |
| vsftpd | Transfer file | /etc/vsftpd.conf |
| Postfix | Pengiriman email | /etc/postfix/main.cf |
| Dovecot | Akses email | /etc/dovecot/ |
| Roundcube | Webmail | /etc/roundcube/ |
| UFW | Firewall | /etc/ufw/ |
| Fail2ban | Pembatasan login gagal | /etc/fail2ban/ |
| SSH | Akses jarak jauh | /etc/ssh/sshd_config.d/ |

## 5. Pemeriksaan Layanan

Jalankan perintah berikut melalui terminal Ubuntu.

    sudo systemctl status apache2
    sudo systemctl status bind9
    sudo systemctl status mariadb
    sudo systemctl status vsftpd
    sudo systemctl status postfix
    sudo systemctl status dovecot
    sudo systemctl status ssh
    sudo systemctl status fail2ban
    sudo systemctl status cron

Pastikan layanan yang digunakan berstatus active.

## 6. Pemeriksaan Keamanan

    sudo ufw status verbose
    sudo fail2ban-client status
    sudo fail2ban-client status sshd
    sudo sshd -T

Periksa aturan firewall, status jail SSH, dan metode autentikasi.
Pastikan SSH key dapat digunakan dan login password ditolak.

## 7. Pengujian Layanan

    sudo apache2ctl configtest
    sudo named-checkconf
    dig @192.168.16.62 16602.local
    dig @192.168.16.62 admin.16602.local
    curl -I http://16602.local
    curl -I http://admin.16602.local

## 8. Prosedur Backup Database

Script backup berada di /usr/local/bin/backup_db.sh.

Backup dijadwalkan setiap hari pukul 02.00 melalui Cron.

    sudo crontab -l
    sudo /usr/local/bin/backup_db.sh
    sudo ls -lh /var/backups/db/

Pastikan file hasil backup tersedia dan tidak kosong.
Periksa integritas arsip menggunakan gzip -t.

## 9. Prosedur Restore Database

Gunakan database pengujian terpisah agar database utama
tetap aman. Periksa terlebih dahulu bahwa arsip tidak
mengandung perintah yang mengalihkan database tujuan.

    sudo mariadb -e "CREATE DATABASE db_16602_restore;"
    sudo gzip -dc /var/backups/db/NAMA_BACKUP.sql.gz | sudo mariadb db_16602_restore
    sudo mariadb -e "SHOW TABLES FROM db_16602_restore;"

Ganti NAMA_BACKUP.sql.gz dengan nama file backup yang tersedia.
Jalankan impor hanya jika database pengujian berhasil dibuat.
Bandingkan tabel dan jumlah data dengan database sumber
pada waktu backup untuk memverifikasi hasil pemulihan.

## 10. Keamanan Repository

Repository menyimpan cuplikan konfigurasi yang relevan.
Password, token, private key, dan isi database tidak disertakan.
File konfigurasi dokumentasi perlu disesuaikan sebelum
digunakan untuk deployment ulang.
