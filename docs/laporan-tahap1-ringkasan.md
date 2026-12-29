# Ringkasan Laporan Capstone Projek Tahap 1 (Tersanitasi)

- **Identitas:** Aditya Zaki Moreno (`A11.2025.16602`), Kelompok A11.4302, Dosen: Adhitya Nugraha, S.Kom., M.CS.
- **Lingkungan Awal:** IP `192.168.16.62`, domain `16602.local`, basis data `db_16602` (catatan OS pada laporan awal: Ubuntu Server 25.04; pada verifikasi Tahap 2 berjalan di Ubuntu 26.04.1 LTS).
- **Layanan yang Diuji:**
  1. **DNS & Panel Admin (`admin.16602.local`):** Resolusi `nslookup` ke `192.168.16.62`, halaman login, dan tampilan data pendaftar dari `db_16602`.
  2. **FTP Server (`vsftpd`):** Uji upload/download via FileZilla dan pembatasan direktori (`chroot`) sehingga gagal berpindah ke `/etc`.
  3. **Mail & Webmail (`Postfix`, `Dovecot`, `Roundcube`):** Pengiriman, penerimaan, dan balasan email internal antara `rafly@latihan.local` dan `maul@latihan.local`.
- **Catatan Sanitasi:** Contoh kredensial/kata sandi pada dokumen sumber tidak dicantumkan secara mentah di repositori ini.
