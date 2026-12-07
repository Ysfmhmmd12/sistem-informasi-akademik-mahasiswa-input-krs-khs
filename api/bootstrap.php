<?php
declare(strict_types=1);

/**
 * Load key=value pairs from a .env file into the process environment
 * without overwriting variables that are already set.
 */
function loadEnvFile(string $path): void
{
    if (!is_file($path)) {
        return;
    }

    $lines = @file($path, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
    if ($lines === false) {
        return;
    }

    foreach ($lines as $line) {
        $trimmed = trim($line);
        if ($trimmed === '' || str_starts_with($trimmed, '#')) {
            continue;
        }

        if (str_starts_with($trimmed, 'export ')) {
            $trimmed = trim(substr($trimmed, 7));
        }

        $separatorPos = strpos($trimmed, '=');
        if ($separatorPos === false) {
            continue;
        }

        $key = trim(substr($trimmed, 0, $separatorPos));
        if ($key === '' || getenv($key) !== false) {
            continue;
        }

        $value = trim(substr($trimmed, $separatorPos + 1));
        if (strlen($value) >= 2) {
            $first = $value[0];
            $last = $value[strlen($value) - 1];
            if (($first === '"' && $last === '"') || ($first === "'" && $last === "'")) {
                $value = substr($value, 1, -1);
            }
        }

        putenv("{$key}={$value}");
        $_ENV[$key] = $value;
    }
}

loadEnvFile(dirname(__DIR__) . '/.env');

function apiResponse(int $status, array $payload): void
{
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-store');
    echo json_encode($payload, JSON_UNESCAPED_UNICODE);
    exit;
}

function databaseConnection(): PDO
{
    $host = getenv('DB_HOST');
    $database = getenv('DB_NAME');
    $username = getenv('DB_USER');
    $password = getenv('DB_PASSWORD');
    $port = getenv('DB_PORT');

    if ($host === false || trim($host) === '' ||
        $database === false || trim($database) === '' ||
        $username === false || trim($username) === '') {
        throw new RuntimeException('Database environment variables are not configured.');
    }

    $port = $port === false || $port === '' ? '3306' : $port;
    $password = $password === false ? '' : $password;
    $dsn = "mysql:host={$host};port={$port};dbname={$database};charset=utf8mb4";

    return new PDO($dsn, $username, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
}

function verifyRecaptchaToken(string $token): bool
{
    $secret = getenv('RECAPTCHA_SECRET_KEY');
    if ($secret === false || trim($secret) === '') {
        throw new RuntimeException('RECAPTCHA_SECRET_KEY is not configured.');
    }

    $curl = curl_init('https://www.google.com/recaptcha/api/siteverify');
    if ($curl === false) {
        throw new RuntimeException('Could not initialize the reCAPTCHA request.');
    }

    curl_setopt_array($curl, [
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => http_build_query([
            'secret' => trim($secret),
            'response' => $token,
            'remoteip' => $_SERVER['REMOTE_ADDR'] ?? '',
        ]),
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_CONNECTTIMEOUT => 3,
        CURLOPT_TIMEOUT => 8,
        CURLOPT_SSL_VERIFYPEER => true,
        CURLOPT_SSL_VERIFYHOST => 2,
    ]);

    $response = curl_exec($curl);
    $curlError = curl_error($curl);
    $httpStatus = (int) curl_getinfo($curl, CURLINFO_HTTP_CODE);
    curl_close($curl);

    if ($response === false) {
        throw new RuntimeException('The reCAPTCHA service could not be reached: ' . $curlError);
    }

    if ($httpStatus < 200 || $httpStatus >= 300) {
        throw new RuntimeException('The reCAPTCHA service returned HTTP ' . $httpStatus . '.');
    }

    $result = json_decode($response, true);
    if (!is_array($result) || !array_key_exists('success', $result)) {
        throw new RuntimeException('The reCAPTCHA service returned an invalid response.');
    }

    return $result['success'] === true;
}
