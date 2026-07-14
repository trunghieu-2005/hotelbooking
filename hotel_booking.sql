-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th4 20, 2026 lúc 06:18 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `hotel_booking`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `amenities`
--

CREATE TABLE `amenities` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `amenities`
--

INSERT INTO `amenities` (`id`, `name`, `description`, `icon`, `created_at`) VALUES
(1, 'wifi miễn phí', 'phục vụ 24/7', 'fa-wifi', '2026-04-18 04:06:16'),
(8, 'Phòng Gym', 'tập thể hình', 'fa-dumbbell', '2026-04-18 16:50:59'),
(9, 'Hồ bơi ngoài trời', 'bể bơi sạch và trong', 'fa-swimming-pool', '2026-04-18 16:52:29'),
(10, 'Bãi đỗ xe', 'phục vụ 24/7', 'fa-car', '2026-04-18 16:53:45');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `check_in` date NOT NULL,
  `check_out` date NOT NULL,
  `total_price` decimal(12,2) NOT NULL,
  `guests` int(11) DEFAULT 1,
  `status` enum('pending','confirmed','cancelled','completed') DEFAULT 'pending',
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `bookings`
--

INSERT INTO `bookings` (`id`, `user_id`, `room_id`, `check_in`, `check_out`, `total_price`, `guests`, `status`, `note`, `created_at`) VALUES
(1, 4, 1, '2026-04-18', '2026-04-19', 500000.00, 2, 'completed', '', '2026-04-17 16:09:03'),
(2, 4, 2, '2026-04-21', '2026-04-30', 4500000.00, 2, 'cancelled', '', '2026-04-18 01:47:15'),
(3, 4, 4, '2026-04-19', '2026-04-20', 1500000.00, 1, 'pending', '', '2026-04-18 02:56:55'),
(4, 1, 2, '2026-04-19', '2026-04-20', 500000.00, 1, 'cancelled', 'ko', '2026-04-18 04:08:00'),
(5, 5, 1, '2026-04-19', '2026-04-20', 500000.00, 1, 'completed', '', '2026-04-18 04:10:28'),
(6, 3, 1, '2026-04-20', '2026-04-21', 500000.00, 1, 'pending', '', '2026-04-18 09:46:31');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `rooms`
--

CREATE TABLE `rooms` (
  `id` int(11) NOT NULL,
  `room_number` varchar(10) NOT NULL,
  `room_type_id` int(11) NOT NULL,
  `floor` int(11) DEFAULT 1,
  `status` enum('available','booked','maintenance') DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `rooms`
--

INSERT INTO `rooms` (`id`, `room_number`, `room_type_id`, `floor`, `status`) VALUES
(1, '101', 1, 1, 'available'),
(2, '102', 1, 1, 'available'),
(3, '201', 2, 2, 'available'),
(4, '301', 3, 3, 'available');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `room_types`
--

CREATE TABLE `room_types` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price_per_night` decimal(12,2) NOT NULL,
  `capacity` int(11) NOT NULL DEFAULT 2,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `room_types`
--

INSERT INTO `room_types` (`id`, `name`, `description`, `price_per_night`, `capacity`, `image`, `created_at`) VALUES
(1, 'Standard', 'Phòng tiêu chuẩn', 500000.00, 2, 'banner3.jpg', '2026-04-07 09:34:46'),
(2, 'Deluxe', 'Phòng Deluxe view đẹp', 900000.00, 2, 'banner2.jpg', '2026-04-07 09:34:46'),
(3, 'Suite', 'Phòng Suite cao cấp', 1500000.00, 4, 'banner2.jpg', '2026-04-07 09:34:46');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `phone`, `role`, `created_at`) VALUES
(1, 'Quản trị viên', 'admin@luxstay.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, 'admin', '2026-04-07 09:34:46'),
(2, 'Nguyễn Thị Hoa', 'hoa@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0912345678', 'user', '2026-04-07 09:34:46'),
(3, 'Trần Đức Nam', 'shmode@gmail.com', '$2y$10$u56JHXAscrfyFwZz67fIQ.Yoh.dPqQwneb4u6WxzQB2vG8rZugR5K', '123456789', 'user', '2026-04-08 07:05:12'),
(4, 'Vu Tuan Minh', 'vutuanminhpc@gmail.com', '$2y$10$CbWVyaT5KiatJj8dfiK9iet3AaoPK1yVXYWUXi5E/1YbS/XfFE6Bm', '0973783105', 'user', '2026-04-17 16:06:50'),
(5, 'MINH', 'ngocminh101705@gmail.com', '$2y$10$WeKezkzG6JoKobBb4jpi6efGlLNaqJgK/ISdbvlo/6Xy8VparCD3u', '122345', 'user', '2026-04-18 04:09:56'),
(6, 'Trần Xuân Hiện', 'tranxuanhien239@gmail.com', '$2y$10$F1X400v5L0lcC3CFAG6P1ObukC6qpnhFri2ixywVToI6C2w.O2AUq', '123456', 'user', '2026-04-18 15:55:38'),
(7, 'Nguyễn Hoàng Hà', 'qyenhoaqha124@gmail.com', '$2y$10$ZQSGunhsp6YBLdFHs6Yyv.Bo.62Th/JBkAh09YLBSEOcLH1e16pUe', '0182436579', 'admin', '2026-04-19 15:52:14');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `amenities`
--
ALTER TABLE `amenities`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Chỉ mục cho bảng `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `room_number` (`room_number`),
  ADD KEY `room_type_id` (`room_type_id`);

--
-- Chỉ mục cho bảng `room_types`
--
ALTER TABLE `room_types`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `amenities`
--
ALTER TABLE `amenities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `room_types`
--
ALTER TABLE `room_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `rooms_ibfk_1` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
