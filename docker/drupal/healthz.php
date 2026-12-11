<?php

header('Content-Type: application/json');

try {
    $pdo = new PDO(
        'mysql:host=mysql;dbname=' . getenv('MYSQL_DATABASE'),
        getenv('MYSQL_USER'),
        getenv('MYSQL_PASSWORD'),
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_TIMEOUT => 3,
        ]
    );

    $pdo->query('SELECT 1');

    http_response_code(200);

    echo json_encode([
        'status' => 'healthy',
        'database' => 'connected',
        'instance' => gethostname(),
    ]);
} catch (Throwable $error) {
    http_response_code(503);

    echo json_encode([
        'status' => 'unhealthy',
        'database' => 'unavailable',
    ]);
}
