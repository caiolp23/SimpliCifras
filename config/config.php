<?php
require __DIR__ . '/../vendor/autoload.php';

$dotenv = Dotenv\Dotenv::createImmutable(__DIR__ . '/..');
$dotenv->safeLoad();

define ('DB_HOST', $_ENV['DB_HOST'] ?? 'localhost');
define ('DB_NAME', $_ENV['DB_NAME'] ?? '');
define ('USER', $_ENV['DB_USER'] ?? '');
define ('PASS', $_ENV['DB_PASS'] ?? '');

$debug = filter_var($_ENV['APP_DEBUG'] ?? false, FILTER_VALIDATE_BOOLEAN);
ini_set('display_errores', $debug ? '1' : '0');
ini_set('log_erros', '1');
error_reporting(E_ALL);