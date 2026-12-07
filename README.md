# sistem-informasi-akademik-mahasiswa-input-krs-khs

## Database mahasiswa

Dump database yang tersedia adalah `db_mahasiswa.sql` (file `db_database.sql` tidak
ada di repository). Dump tersebut dibuat untuk database `db_mahasiswa` dan berisi
data mahasiswa demo. Buat database `db_mahasiswa` di phpMyAdmin, pilih database itu,
lalu import `db_mahasiswa.sql`. Jika Anda menggunakan dump/nama database lain,
sesuaikan `DB_NAME` dan pastikan skema tabelnya sama.

Login mencari data dari tabel `mahasiswa` dan `program_studi`. NPM/NIM, nama, kelas,
dan prodi harus cocok dengan baris mahasiswa aktif. Database dump saat ini hanya
memiliki NIM contoh seperti `MHS-DEMO-001` sampai `MHS-DEMO-004`.

## Menjalankan aplikasi lokal

Atur environment variable di PowerShell sesuai konfigurasi MariaDB/MySQL dan pasangan
site key/secret key reCAPTCHA yang terdaftar untuk domain lokal:

```powershell
$env:DB_HOST = "127.0.0.1"
$env:DB_PORT = "3306"
$env:DB_NAME = "db_mahasiswa"
$env:DB_USER = "root"
$env:DB_PASSWORD = ""
$env:RECAPTCHA_SITE_KEY = "<site key untuk localhost>"
$env:RECAPTCHA_SECRET_KEY = "<secret key pasangan site key>"
php -S 127.0.0.1:8000
```

Lalu buka `http://127.0.0.1:8000/login.html`. Jangan membuka halaman dengan `file://`;
endpoint PHP dan koneksi database tidak akan berjalan.

Di Google reCAPTCHA Admin Console, daftarkan `localhost` dan `127.0.0.1` sebagai
domain yang diizinkan untuk pengembangan lokal. Error "Invalid domain for site key"
berarti site key yang digunakan belum mengizinkan hostname halaman. Untuk hosting,
daftarkan hostname produksi juga. Site key dan secret harus berasal dari pasangan yang
sama; secret hanya disimpan di environment server dan jangan pernah di-commit ke Git.

API `api/student-lookup.php` menyediakan saran nama/NPM dari database. API
`api/login.php` memverifikasi reCAPTCHA ke Google dan mencocokkan ulang data mahasiswa
di server sebelum dashboard dibuka.

Dashboard saat ini masih memakai daftar contoh mata kuliah di `data.js`. Database ini
tidak menyimpan password mahasiswa, jadi pencocokan data identitas plus reCAPTCHA
belum setara autentikasi produksi.
