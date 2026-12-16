<?php declare(strict_types=1);

$healthy = PHP_SAPI === 'fpm-fcgi';
$status = [
    'status' => $healthy ? 'ok' : 'error',
    'service' => 'php-fpm',
    'version' => PHP_VERSION,
    'sapi' => PHP_SAPI,
    'hostname' => gethostname(),
];

http_response_code($healthy ? 200 : 500);
header('Cache-Control: no-store');

if (parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH) === '/health') {
    header('Content-Type: application/json');
    echo json_encode($status, JSON_THROW_ON_ERROR);
    exit;
}

header('Content-Type: text/html; charset=utf-8');
?>

<!doctype html>
<html lang="ru">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>PHP-FPM — проверка</title>
        <style>
            body {
                max-width: 720px;
                margin: 10vh auto;
                padding: 24px;
                font: 18px/1.6 system-ui;
                color: #27314c;
                background: #f3f4fa;
            }

            main {
                padding: 32px;
                border: 1px solid #d5daeb;
                border-radius: 16px;
                background: white;
            }

            pre {
                white-space: pre-wrap;
                overflow-wrap: anywhere;
                font-size: 15px;
            }

            a {
                color: #4a56a4;
            }
        </style>
    </head>
    <body>
        <main>
            <h1>PHP-FPM</h1>
            <p role="status">
                <?= $healthy ? 'OK — Nginx передал запрос в PHP-FPM' : 'Ошибка — ожидался PHP-FPM' ?>
            </p>
            <pre><?= htmlspecialchars(json_encode($status, JSON_PRETTY_PRINT | JSON_THROW_ON_ERROR), ENT_QUOTES, 'UTF-8') ?></pre>
            <a href="/health">Проверка в JSON</a>
        </main>
    </body>
</html>
