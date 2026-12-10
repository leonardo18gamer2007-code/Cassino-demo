<?php
/**
 * Conexão central com o banco de dados.
 * Em Docker, DB_HOST=db; fora do Docker, configure as variáveis no ambiente.
 */
date_default_timezone_set('America/Sao_Paulo');

if (!defined('SITE_URL')) {
    $https = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off')
        || (($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '') === 'https')
        || ((int)($_SERVER['SERVER_PORT'] ?? 0) === 443);
    $host = $_SERVER['HTTP_HOST'] ?? 'localhost';
    define('SITE_URL', ($https ? 'https://' : 'http://') . $host);
}

if (!defined('DATABASE_LOADED')) {
    mysqli_report(MYSQLI_REPORT_OFF);
    $dbHost = getenv('DB_HOST') ?: '127.0.0.1';
    $dbPort = (int)(getenv('DB_PORT') ?: 3306);
    $dbUser = getenv('DB_USERNAME') ?: 'alavancabet';
    $dbPass = getenv('DB_PASSWORD') ?: '';
    $dbName = getenv('DB_DATABASE') ?: 'alavancabet';

    $mysqli = @new mysqli($dbHost, $dbUser, $dbPass, $dbName, $dbPort);
    if ($mysqli->connect_errno) {
        error_log('Database connection failed (' . $mysqli->connect_errno . '): ' . $mysqli->connect_error);
        http_response_code(503);
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode([
            'status' => 'error',
            'message' => 'Serviço temporariamente indisponível. Verifique a configuração do banco de dados.'
        ], JSON_UNESCAPED_UNICODE);
        exit;
    }
    $mysqli->set_charset('utf8mb4');
    define('DATABASE_LOADED', true);
}
