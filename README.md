# sistem-informasi-akademik-mahasiswa-input-krs-khs

<<<<<<< HEAD
## Database

Database MariaDB/MySQL ada di `db_mahasiswa.sql`.
Data identitas pada dump ini menggunakan data fiktif untuk demo.

Untuk mengimpornya melalui phpMyAdmin:
1. Buat database bernama `db_mahasiswa` dengan collation `utf8mb4_general_ci`.
2. Pilih database tersebut, lalu buka tab **Import**.
3. Pilih file `db_mahasiswa.sql` dan jalankan **Import**.
=======
## Demo

Data mahasiswa dan mata kuliah contoh ada di `data.js`. Login mendukung pencarian
berdasarkan NPM atau nama; setelah cocok, kelas dan program studi terisi otomatis.
Google reCAPTCHA v2 diverifikasi di server melalui `verify-recaptcha.php`, jadi
jalankan login lewat PHP seperti langkah di bawah (bukan membuka file HTML langsung).

Dashboard menyediakan saran mata kuliah, penambahan ke rencana KRS, review, dan tautan
ke detail mahasiswa. Data disimpan di `localStorage`; aplikasi ini belum terhubung ke
database server. Ganti data contoh di `data.js` atau tambahkan backend/API untuk
menggunakan data kampus yang sebenarnya.

### Menjalankan login dengan reCAPTCHA

Jalankan dari folder proyek melalui PHP, bukan dengan membuka `login.html` langsung:

```powershell
$env:RECAPTCHA_SECRET_KEY = "<secret key dari Google>"
php -S 127.0.0.1:8000
```

Kemudian buka `http://127.0.0.1:8000/login.html`. `RECAPTCHA_SECRET_KEY` hanya
disimpan sebagai environment variable server dan tidak boleh dimasukkan ke HTML,
JavaScript, atau Git. Site key publik pada `login.html` harus diizinkan untuk hostname
yang digunakan; buat/gunakan site key untuk `localhost` bila key yang ada menolak
hostname tersebut.

Jika secret key yang pernah dibagikan adalah key aktif, cabut dan buat ulang melalui
Google reCAPTCHA sebelum dipakai. Meski CAPTCHA diverifikasi server-side, autentikasi
mahasiswa dan data KRS masih demo berbasis browser; jangan gunakan sebagai sistem
produksi tanpa backend autentikasi dan database.
>>>>>>> ed8135e (Initial commit)
