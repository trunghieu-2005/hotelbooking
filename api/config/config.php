<?php
/**
 * Cấu hình trung tâm — require_once file này ĐẦU TIÊN ở mọi nơi
 */
$_protocol = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? 'https' : 'http';
$_host     = $_SERVER['HTTP_HOST'] ?? 'localhost';

// Xác định BASE_URL (xử lý lỗi phân biệt hoa/thường đường dẫn trên Windows)
$_docRoot  = rtrim(str_replace('\\', '/', realpath($_SERVER['DOCUMENT_ROOT'] ?? '') ?: $_SERVER['DOCUMENT_ROOT'] ?? ''), '/');
$_rootPath = str_replace('\\', '/', realpath(dirname(dirname(__DIR__))) ?: dirname(dirname(__DIR__)));

$_basePath = '';
// Loại bỏ phần docRoot để lấy path relative (dùng stripos để không phân biệt hoa/thường)
if (!empty($_docRoot) && stripos($_rootPath, $_docRoot) === 0) {
    $_basePath = substr($_rootPath, strlen($_docRoot));
}

// Đảm bảo bắt đầu bằng '/'
if (!empty($_basePath) && $_basePath[0] !== '/') {
    $_basePath = '/' . $_basePath;
}

// Nếu chạy qua CLI thì $_docRoot rỗng
if (empty($_SERVER['DOCUMENT_ROOT']) || php_sapi_name() === 'cli') {
    $_basePath = '/hotelbooking';
}

define('BASE_URL',  $_protocol . '://' . $_host . $_basePath); // vd: http://localhost/hotelbooking
define('ROOT_PATH', dirname(dirname(__DIR__)));            // /path/to/hotelbooking

// ── Cấu hình Database ─────────────────────────────────────────────────────
define('DB_HOST',     'localhost');
define('DB_NAME',     'hotel_booking');
define('DB_USER',     'root');
define('DB_PASS',     'Trunghieu66@');
define('DB_CHARSET',  'utf8mb4');
?>