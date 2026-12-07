<?php
declare(strict_types=1);

require_once __DIR__ . '/bootstrap.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    header('Allow: GET');
    apiResponse(405, ['message' => 'Gunakan metode GET.']);
}

$field = $_GET['field'] ?? '';
$query = trim((string) ($_GET['q'] ?? ''));
if (!in_array($field, ['npm', 'nama'], true) || strlen($query) > 100) {
    apiResponse(400, ['message' => 'Parameter pencarian tidak valid.']);
}

if (strlen($query) < 2) {
    apiResponse(200, ['students' => []]);
}

$column = $field === 'npm' ? 'm.nim' : 'm.nama_mahasiswa';
$sql = "
    SELECT
        m.nim AS npm,
        m.nama_mahasiswa AS nama,
        m.kelas_prodi AS kelas,
        p.nama_prodi AS prodi
    FROM mahasiswa AS m
    INNER JOIN program_studi AS p ON p.kode_prodi = m.kode_prodi
    WHERE m.status_mahasiswa = 'Aktif'
      AND {$column} LIKE :query
    ORDER BY m.nama_mahasiswa
    LIMIT 10
";

try {
    $statement = databaseConnection()->prepare($sql);
    $statement->execute(['query' => '%' . $query . '%']);
    apiResponse(200, ['students' => $statement->fetchAll()]);
} catch (PDOException | RuntimeException $error) {
    error_log('Student lookup failed: ' . $error->getMessage());
    apiResponse(503, ['message' => 'Database mahasiswa tidak tersedia atau belum dikonfigurasi.']);
}
