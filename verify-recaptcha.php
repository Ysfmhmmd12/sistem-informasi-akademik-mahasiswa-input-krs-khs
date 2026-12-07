<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');

function respond(int $status, array $payload): void
{
    http_response_code($status);
    echo json_encode($payload);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Allow: POST');
    respond(405, ['valid' => false, 'message' => 'Gunakan metode POST.']);
}

$requestBody = file_get_contents('php://input');
if ($requestBody === false || strlen($requestBody) > 8192) {
    respond(400, ['valid' => false, 'message' => 'Format permintaan tidak valid.']);
}

$payload = json_decode($requestBody, true);
if (!is_array($payload)) {
    respond(400, ['valid' => false, 'message' => 'Format permintaan tidak valid.']);
}

$token = $payload['g-recaptcha-response'] ?? '';
if (!is_string($token) || trim($token) === '' || strlen($token) > 4096) {
    respond(422, ['valid' => false, 'message' => 'Token reCAPTCHA tidak tersedia atau tidak valid.']);
}

$secretKey = getenv('RECAPTCHA_SECRET_KEY');
if ($secretKey === false || trim($secretKey) === '') {
    error_log('reCAPTCHA verification is unavailable: RECAPTCHA_SECRET_KEY is not configured.');
    respond(503, ['valid' => false, 'message' => 'Verifikasi reCAPTCHA belum dikonfigurasi di server.']);
}
$secretKey = trim($secretKey);

$curl = curl_init('https://www.google.com/recaptcha/api/siteverify');
if ($curl === false) {
    error_log('reCAPTCHA verification is unavailable: cURL initialization failed.');
    respond(500, ['valid' => false, 'message' => 'Server tidak dapat menyiapkan verifikasi reCAPTCHA.']);
}

curl_setopt_array($curl, [
    CURLOPT_POST => true,
    CURLOPT_POSTFIELDS => http_build_query([
        'secret' => $secretKey,
        'response' => $token,
        'remoteip' => $_SERVER['REMOTE_ADDR'] ?? '',
    ]),
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_CONNECTTIMEOUT => 3,
    CURLOPT_TIMEOUT => 8,
    CURLOPT_SSL_VERIFYPEER => true,
    CURLOPT_SSL_VERIFYHOST => 2,
]);

$googleResponse = curl_exec($curl);
$curlError = curl_error($curl);
$httpStatus = (int) curl_getinfo($curl, CURLINFO_HTTP_CODE);
curl_close($curl);

if ($googleResponse === false) {
    error_log('reCAPTCHA verification request failed: ' . $curlError);
    respond(502, ['valid' => false, 'message' => 'Layanan verifikasi Google tidak dapat dihubungi.']);
}

if ($httpStatus < 200 || $httpStatus >= 300) {
    error_log('reCAPTCHA verification returned HTTP status ' . $httpStatus . '.');
    respond(502, ['valid' => false, 'message' => 'Layanan verifikasi Google sedang bermasalah.']);
}

$verification = json_decode($googleResponse, true);
if (!is_array($verification) || !array_key_exists('success', $verification)) {
    error_log('reCAPTCHA verification returned an invalid response.');
    respond(502, ['valid' => false, 'message' => 'Respons layanan verifikasi Google tidak valid.']);
}

if ($verification['success'] !== true) {
    respond(422, ['valid' => false, 'message' => 'Verifikasi reCAPTCHA gagal. Silakan coba lagi.']);
}

respond(200, ['valid' => true]);
