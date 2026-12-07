<?php
declare(strict_types=1);

require_once __DIR__ . '/bootstrap.php';

$siteKey = getenv('RECAPTCHA_SITE_KEY');
if ($siteKey === false || trim($siteKey) === '') {
    apiResponse(503, [
        'message' => 'RECAPTCHA_SITE_KEY belum dikonfigurasi. Atur environment variable PHP dan restart server.',
    ]);
}

apiResponse(200, ['siteKey' => trim($siteKey)]);
