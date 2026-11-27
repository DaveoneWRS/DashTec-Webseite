<?php

// Deploy-Webhook: wird von GitHub Actions nach jedem Push auf main aufgerufen.
// Secret liegt außerhalb des Webroots in /home/dashtec/.dashtec_deploy_secret.
declare(strict_types=1);

$secretFile = '/home/dashtec/.dashtec_deploy_secret';

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
    http_response_code(405);
    exit('Method Not Allowed');
}

$token = $_SERVER['HTTP_X_DEPLOY_TOKEN'] ?? '';
$secret = is_readable($secretFile) ? trim((string) file_get_contents($secretFile)) : '';

if ($secret === '' || $token === '' || !hash_equals($secret, $token)) {
    http_response_code(403);
    exit('Forbidden');
}

$cmd = 'export HOME=/home/dashtec && cd /home/dashtec/htdocs/dashtec.de'
    . ' && git fetch origin 2>&1 && git reset --hard origin/main 2>&1';
exec($cmd, $output, $code);

http_response_code($code === 0 ? 200 : 500);
header('Content-Type: text/plain; charset=utf-8');
echo implode("\n", $output) . "\n" . ($code === 0 ? 'OK' : 'FAILED') . "\n";
