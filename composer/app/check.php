<?php declare(strict_types=1);

require __DIR__ . '/vendor/autoload.php';

if (PHP_SAPI !== 'cli') {
    throw new RuntimeException('Expected PHP CLI');
}

echo 'OK — Composer запускает PHP CLI', PHP_EOL;
echo 'PHP: ', PHP_VERSION, PHP_EOL;
