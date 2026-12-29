# Arsitektur Server Capstone Tahap 2

## Identitas Mahasiswa

- Nama: Aditya Zaki Moreno
- NIM: A11.2025.16602
- Kelompok: A11.4302
- Mata Kuliah: Sistem Operasi
- Universitas Dian Nuswantoro

## Diagram Arsitektur

```mermaid
flowchart TD
    A[Internet] --> B[NAT - 10.0.2.15]
    C[Windows Client] --> D[Host Only - 192.168.16.62]
    B --> E[Ubuntu Server VM]
    D --> E
    E --> F[Firewall UFW]
    F --> G[Apache2]
    F --> H[BIND9 DNS]
    F --> I[FTP vsftpd]
    F --> J[SSH Key]
    F --> K[Mail Server]
    G --> L[16602.local]
    G --> M[admin.16602.local]
    L --> N[MariaDB]
    M --> N
    K --> O[Postfix]
    K --> P[Dovecot]
    G --> Q[Roundcube]
    Q --> O
    Q --> P
    R[Fail2ban] --> F
    S[Cron Backup 02.00] --> N
    S --> T[Direktori Backup]
```

## Fungsi Layanan

| Layanan | Port | Fungsi |
|---|---|---|
| SSH | 22 | Administrasi server jarak jauh |
| DNS | 53 | Resolusi nama domain |
| HTTP | 80 | Akses aplikasi web |
| HTTPS | 443 | Akses web terenkripsi |
| FTP | 21 | Transfer file |
| SMTP | 25 | Pengiriman email |
| IMAP | 143 | Penerimaan email |
| MariaDB | 3306 | Pengelolaan database internal |

## Keamanan Server

- UFW digunakan untuk mengatur akses jaringan.
- Fail2ban digunakan untuk membatasi percobaan login berulang.
- SSH menggunakan autentikasi public key.
- Autentikasi password SSH dinonaktifkan.
- Backup database dijadwalkan setiap pukul 02.00.

## Jaringan

- Adapter NAT: enp0s3
- IP NAT: 10.0.2.15
- Adapter Host-Only: enp0s8
- IP Host-Only: 192.168.16.62

Diagram mengacu pada laporan Tahap 1 dan konfigurasi
Tahap 2. Status layanan perlu diverifikasi pada server.
