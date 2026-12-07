<?php
declare(strict_types=1);

require_once __DIR__ . '/bootstrap.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Allow: POST');
    apiResponse(405, ['success' => false, 'message' => 'Gunakan metode POST.']);
}

$requestBody = file_get_contents('php://input');
if ($requestBody === false || strlen($requestBody) > 8192) {
    apiResponse(400, ['success' => false, 'message' => 'Format permintaan tidak valid.']);
}

$payload = json_decode($requestBody, true);
if (!is_array($payload)) {
    apiResponse(400, ['success' => false, 'message' => 'Format permintaan tidak valid.']);
}

$npm = trim((string) ($payload['npm'] ?? ''));
$name = trim((string) ($payload['nama'] ?? ''));
$class = trim((string) ($payload['kelas'] ?? ''));
$program = trim((string) ($payload['prodi'] ?? ''));
$token = $payload['g-recaptcha-response'] ?? '';

if ($npm === '' || $name === '' || $class === '' || $program === '') {
    apiResponse(422, ['success' => false, 'message' => 'Lengkapi data mahasiswa terlebih dahulu.']);
}

if (!is_string($token) || trim($token) === '' || strlen($token) > 4096) {
    apiResponse(422, ['success' => false, 'message' => 'Selesaikan verifikasi reCAPTCHA terlebih dahulu.']);
}

try {
    if (!verifyRecaptchaToken($token)) {
        apiResponse(422, ['success' => false, 'message' => 'Verifikasi reCAPTCHA tidak valid. Silakan coba lagi.']);
    }
} catch (RuntimeException $error) {
    error_log('reCAPTCHA login verification failed: ' . $error->getMessage());
    apiResponse(503, ['success' => false, 'message' => 'Layanan verifikasi reCAPTCHA tidak tersedia.']);
}

$sql = "
    SELECT
        m.nim AS npm,
        m.nama_mahasiswa AS nama,
        m.kelas_prodi AS kelas,
        p.nama_prodi AS prodi
    FROM mahasiswa AS m
    INNER JOIN program_studi AS p ON p.kode_prodi = m.kode_prodi
    WHERE m.nim = :npm
      AND m.nama_mahasiswa = :nama
      AND m.kelas_prodi = :kelas
      AND p.nama_prodi = :prodi
      AND m.status_mahasiswa = 'Aktif'
    LIMIT 1
";

try {
    $statement = databaseConnection()->prepare($sql);
    $statement->execute([
        'npm' => $npm,
        'nama' => $name,
        'kelas' => $class,
        'prodi' => $program,
    ]);
    $student = $statement->fetch();
} catch (PDOException | RuntimeException $error) {
    error_log('Database login validation failed: ' . $error->getMessage());
    apiResponse(503, ['success' => false, 'message' => 'Database mahasiswa tidak tersedia atau belum dikonfigurasi.']);
}

if ($student === false) {
    apiResponse(401, ['success' => false, 'message' => 'Data mahasiswa tidak cocok dengan database.']);
}

apiResponse(200, ['success' => true, 'student' => $student]);
