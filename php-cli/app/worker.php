<?php declare(strict_types=1);

if (PHP_SAPI !== 'cli') {
    throw new RuntimeException('This script must run with PHP CLI');
}

$runs = 0;

while (true) {
    $status = [
        'status' => 'ok',
        'service' => 'php-cli',
        'version' => PHP_VERSION,
        'sapi' => PHP_SAPI,
        'hostname' => gethostname(),
        'pid' => getmypid(),
        'runs' => ++$runs,
        'updatedAt' => time(),
    ];

    $json = json_encode($status, JSON_PRETTY_PRINT | JSON_THROW_ON_ERROR);

    if (file_put_contents('/output/status.json.tmp', $json) === false
        || !rename('/output/status.json.tmp', '/output/status.json')) {
        throw new RuntimeException('Cannot write PHP CLI status');
    }

    echo $json . PHP_EOL;
    sleep(5);
}
