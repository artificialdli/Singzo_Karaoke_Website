<?php

$dbHost = getenv('MYSQLHOST') ?: 'localhost';
$dbPort = getenv('MYSQLPORT') ?: '3306';
$dbName = getenv('MYSQLDATABASE') ?: 'singzo_karaoke_db';
$dbUser = getenv('MYSQLUSER') ?: 'root';
$dbPass = getenv('MYSQLPASSWORD') !== false ? getenv('MYSQLPASSWORD') : '';

try {
    $pdo = new PDO(
        'mysql:host=' . $dbHost . ';port=' . $dbPort . ';dbname=' . $dbName . ';charset=utf8mb4',
        $dbUser,
        $dbPass,
        array(
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_EMULATE_PREPARES => false,
            PDO::MYSQL_ATTR_INIT_COMMAND => "SET time_zone = '+07:00'"
        )
    );
    $cekTabel = $pdo->query("SHOW TABLES LIKE 'customers'")->fetchColumn();
    if ($cekTabel === false) {
        $sql = file_get_contents(dirname(__DIR__) . '/database/singzo_karaoke_db.sql');
        $sql = preg_replace('/^\s*(CREATE DATABASE[^;]*;|USE [^;]*;)/mi', '', $sql);
        foreach (preg_split('/;\s*[\r\n]+/', $sql) as $statement) {
            $statement = trim($statement);
            if ($statement !== '') {
                $pdo->exec($statement);
            }
        }
    }
} catch (PDOException $exception) {
    error_log('Koneksi database SINGZO gagal: ' . $exception->getMessage());
    throw new RuntimeException('Koneksi database belum tersedia. Periksa konfigurasi dan layanan MySQL.');
}
