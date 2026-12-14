-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 12, 2026 at 10:36 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fimura_cafe`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_name` varchar(100) NOT NULL,
  `user_role` varchar(30) NOT NULL,
  `shift_label` varchar(40) DEFAULT '-',
  `action_type` varchar(60) NOT NULL,
  `target_code` varchar(60) DEFAULT '',
  `description` text NOT NULL,
  `severity` enum('info','warning','danger') NOT NULL DEFAULT 'info',
  `ip_address` varchar(45) DEFAULT '',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `user_name`, `user_role`, `shift_label`, `action_type`, `target_code`, `description`, `severity`, `ip_address`, `created_at`) VALUES
(1, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'VERIFIKASI_BAYAR', 'ORD-003', 'Memverifikasi pembayaran Transfer ORD-003 menjadi Lunas.', 'info', '127.0.0.1', '2026-12-04 11:37:14'),
(2, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'SELISIH_KAS_SHIFT', 'SHIFT-MALAM', 'Tutup Shift Malam tercatat selisih kas -Rp 10.000 (Kas sistem Rp 276.000, setor fisik Rp 266.000).', 'danger', '127.0.0.1', '2026-12-04 19:37:14'),
(3, 3, 'Aulya Ramadhani', 'admin', 'Shift Malam', 'SETUJUI_RESERVASI', 'RSV-003', 'Menyetujui reservasi RSV-003 dan menetapkan Meja 04 (Window).', 'info', '127.0.0.1', '2026-12-05 03:37:14'),
(4, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-05 06:00:07'),
(5, 3, 'Aulya Ramadhani', 'admin', 'Shift Malam', 'LOGIN', 'aulya@fimuracafe.id', 'Aulya Ramadhani (Admin) masuk ke sistem pada 14:00 WITA.', 'info', '::1', '2026-12-05 06:00:14'),
(6, 3, 'Aulya Ramadhani', 'admin', 'Shift Malam', 'LOGOUT', 'aulya@fimuracafe.id', 'Aulya Ramadhani (Admin) keluar dari sistem.', 'info', '::1', '2026-12-05 06:26:08'),
(7, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 14:26 WITA.', 'info', '::1', '2026-12-05 06:26:44'),
(8, 2, 'Riska', 'admin', 'Shift Pagi', 'HAPUS_MEJA', 'M-02', 'Menghapus data Meja 02 (M-02).', 'warning', '::1', '2026-12-05 06:27:28'),
(9, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-05 06:44:22'),
(10, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 14:47 WITA.', 'info', '::1', '2026-12-05 06:47:50'),
(11, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGIN', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) masuk ke sistem pada 11:44 WITA.', 'info', '::1', '2026-12-10 03:44:03'),
(12, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'MULAI_SHIFT', 'SHF-3', 'Meutia Ramadhani memulai Shift Pagi pada 10/12/2026 11:45 dengan modal kas awal Rp 200.000.', 'info', '::1', '2026-12-10 03:45:27'),
(13, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'TUTUP_SHIFT', 'SHF-3', 'Tutup Shift Pagi (SHF-3): Penjualan Tunai Rp 0, Non-Tunai Rp 0, Seharusnya di laci Rp 200.000, Disetor fisik Rp 200.000, Selisih Rp 0', 'info', '::1', '2026-12-10 03:46:45'),
(14, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'UBAH_PESANAN', 'ORD-007', 'Memperbarui ORD-007: Status Diterima → Diterima, Pembayaran Menunggu Verifikasi → Menunggu Verifikasi (Total Rp 63.000).', 'info', '::1', '2026-12-10 03:48:20'),
(15, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'VERIFIKASI_BAYAR', 'ORD-007', 'Memperbarui ORD-007: Status Diterima → Diterima, Pembayaran Menunggu Verifikasi → Lunas (Total Rp 63.000).', 'info', '::1', '2026-12-10 03:49:33'),
(16, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'UBAH_PESANAN', 'ORD-007', 'Memperbarui ORD-007: Status Diterima → Selesai, Pembayaran Lunas → Lunas (Total Rp 63.000).', 'info', '::1', '2026-12-10 03:49:53'),
(17, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGOUT', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 03:50:12'),
(18, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGIN', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) masuk ke sistem pada 11:50 WITA.', 'info', '::1', '2026-12-10 03:50:40'),
(19, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGOUT', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 03:51:04'),
(20, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGIN', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) masuk ke sistem pada 11:51 WITA.', 'info', '::1', '2026-12-10 03:51:29'),
(21, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGOUT', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 03:53:04'),
(22, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 11:53 WITA.', 'info', '::1', '2026-12-10 03:53:11'),
(23, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 03:54:49'),
(24, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGIN', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) masuk ke sistem pada 11:54 WITA.', 'info', '::1', '2026-12-10 03:54:56'),
(25, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'MULAI_SHIFT', 'SHF-4', 'Meutia Ramadhani memulai Shift Malam pada 10/12/2026 11:56 dengan modal kas awal Rp 200.000.', 'info', '::1', '2026-12-10 03:56:41'),
(26, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'UBAH_PESANAN', 'ORD-007', 'Memperbarui ORD-007: Status Selesai → Selesai, Pembayaran Lunas → Lunas (Total Rp 63.000).', 'info', '::1', '2026-12-10 04:01:11'),
(27, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'UBAH_STATUS_MEJA', 'M-01', 'Mengubah status Meja 01 (M-01) dari Kosong menjadi Terisi.', 'info', '::1', '2026-12-10 04:02:16'),
(28, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGOUT', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 04:02:55'),
(29, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGIN', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) masuk ke sistem pada 12:03 WITA.', 'info', '::1', '2026-12-10 04:03:36'),
(30, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGOUT', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 04:04:01'),
(31, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 12:04 WITA.', 'info', '::1', '2026-12-10 04:04:09'),
(32, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 04:04:36'),
(33, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 12:04 WITA.', 'info', '::1', '2026-12-10 04:04:38'),
(34, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 04:05:19'),
(35, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGIN', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) masuk ke sistem pada 12:05 WITA.', 'info', '::1', '2026-12-10 04:05:25'),
(36, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 04:05:38'),
(37, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 12:05 WITA.', 'info', '::1', '2026-12-10 04:05:50'),
(38, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 04:06:05'),
(39, 1, 'Prof. Syahrir', 'owner', 'Shift Fleksibel', 'LOGIN', 'syahrir@fimuracafe.id', 'Prof. Syahrir (Pemilik Cafe) masuk ke sistem pada 12:06 WITA.', 'info', '::1', '2026-12-10 04:06:09'),
(40, 1, 'Prof. Syahrir', 'owner', 'Shift Fleksibel', 'LOGOUT', 'syahrir@fimuracafe.id', 'Prof. Syahrir (Pemilik Cafe) keluar dari sistem.', 'info', '::1', '2026-12-10 04:08:12'),
(41, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 12:08 WITA.', 'info', '::1', '2026-12-10 04:08:16'),
(42, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 04:10:58'),
(43, 1, 'Prof. Syahrir', 'owner', 'Shift Fleksibel', 'LOGIN', 'syahrir@fimuracafe.id', 'Prof. Syahrir (Pemilik Cafe) masuk ke sistem pada 12:14 WITA.', 'info', '::1', '2026-12-10 04:14:56'),
(44, 1, 'Prof. Syahrir', 'owner', 'Shift Fleksibel', 'LOGOUT', 'syahrir@fimuracafe.id', 'Prof. Syahrir (Pemilik Cafe) keluar dari sistem.', 'info', '::1', '2026-12-10 04:15:31'),
(45, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 12:15 WITA.', 'info', '::1', '2026-12-10 04:15:52'),
(46, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 04:32:42'),
(47, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGIN', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) masuk ke sistem pada 12:32 WITA.', 'info', '::1', '2026-12-10 04:32:48'),
(48, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'TUTUP_SHIFT', 'SHF-4', 'Tutup Shift Malam (SHF-4): Penjualan Tunai Rp 0, Non-Tunai Rp 63.000, Seharusnya di laci Rp 200.000, Disetor fisik Rp 200.000, Selisih Rp 0', 'info', '::1', '2026-12-10 04:33:12'),
(49, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGOUT', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 04:33:17'),
(50, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGIN', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) masuk ke sistem pada 12:33 WITA.', 'info', '::1', '2026-12-10 04:33:26'),
(51, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 04:34:04'),
(52, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGIN', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) masuk ke sistem pada 12:54 WITA.', 'info', '::1', '2026-12-10 04:54:22'),
(53, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 04:54:41'),
(54, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGIN', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) masuk ke sistem pada 12:58 WITA.', 'info', '::1', '2026-12-10 04:58:43'),
(55, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 05:21:07'),
(56, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGIN', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) masuk ke sistem pada 13:21 WITA.', 'info', '::1', '2026-12-10 05:21:13'),
(57, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'VERIFIKASI_DP_RESERVASI', 'RSV-006', 'Memverifikasi DP 50% (Rp 37.500) untuk RSV-006 (Riska).', 'info', '::1', '2026-12-10 05:21:35'),
(58, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'PELUNASAN_RESERVASI', 'RSV-006', 'Menerima pelunasan sisa reservasi (Rp 37.500) sehingga RSV-006 berstatus Lunas (Total Rp 75.000).', 'info', '::1', '2026-12-10 05:21:43'),
(59, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'SETUJUI_RESERVASI', 'RSV-006', 'Menyetujui RSV-006 (Riska) pada Meja 02 (Pembayaran: Lunas).', 'info', '::1', '2026-12-10 05:21:52'),
(60, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'CHECKIN_RESERVASI', 'RSV-006', 'Check-in pelanggan RSV-006 (Riska).', 'info', '::1', '2026-12-10 05:22:16'),
(61, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'SELESAI_RESERVASI', 'RSV-006', 'Menyelesaikan reservasi RSV-006; meja kembali kosong.', 'info', '::1', '2026-12-10 05:22:25'),
(62, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGOUT', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 05:23:26'),
(63, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGIN', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) masuk ke sistem pada 13:24 WITA.', 'info', '::1', '2026-12-10 05:24:22'),
(64, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 05:28:58'),
(65, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 13:29 WITA.', 'info', '::1', '2026-12-10 05:29:03'),
(66, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 05:31:43'),
(67, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 13:31 WITA.', 'info', '::1', '2026-12-10 05:31:47'),
(68, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 05:32:17'),
(69, 1, 'Prof. Syahrir', 'owner', 'Shift Fleksibel', 'LOGIN', 'syahrir@fimuracafe.id', 'Prof. Syahrir (Pemilik Cafe) masuk ke sistem pada 13:32 WITA.', 'info', '::1', '2026-12-10 05:32:25'),
(70, 1, 'Prof. Syahrir', 'owner', 'Shift Fleksibel', 'LOGOUT', 'syahrir@fimuracafe.id', 'Prof. Syahrir (Pemilik Cafe) keluar dari sistem.', 'info', '::1', '2026-12-10 05:45:16'),
(71, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 13:45 WITA.', 'info', '::1', '2026-12-10 05:45:37'),
(72, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 05:45:46'),
(73, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGIN', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) masuk ke sistem pada 13:45 WITA.', 'info', '::1', '2026-12-10 05:45:51'),
(74, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 05:45:57'),
(75, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGIN', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) masuk ke sistem pada 13:46 WITA.', 'info', '::1', '2026-12-10 05:46:46'),
(76, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 05:47:06'),
(77, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGIN', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) masuk ke sistem pada 13:47 WITA.', 'info', '::1', '2026-12-10 05:47:11'),
(78, 5, 'Meutia Ramadhani', 'kasir', 'Shift Malam', 'LOGOUT', 'meutia@fimuracafe.id', 'Meutia Ramadhani (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 05:47:20'),
(79, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGIN', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) masuk ke sistem pada 13:47 WITA.', 'info', '::1', '2026-12-10 05:47:24'),
(80, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 06:22:48'),
(81, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGIN', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) masuk ke sistem pada 14:36 WITA.', 'info', '::1', '2026-12-10 06:36:15'),
(82, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'MULAI_SHIFT', 'SHF-5', 'Siti Nursyafika Bahar memulai Shift Pagi pada 10/12/2026 14:36 dengan modal kas awal Rp 200.000.', 'info', '::1', '2026-12-10 06:36:44'),
(83, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'VERIFIKASI_BAYAR', 'ORD-008', 'Memperbarui ORD-008: Status Diterima → Selesai, Pembayaran Menunggu Verifikasi → Lunas (Total Rp 56.100).', 'info', '::1', '2026-12-10 06:37:14'),
(84, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'VERIFIKASI_DP_RESERVASI', 'RSV-008', 'Memverifikasi DP 50% (Rp 30.000) untuk RSV-008 (Riska).', 'info', '::1', '2026-12-10 06:37:38'),
(85, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'SETUJUI_RESERVASI', 'RSV-008', 'Menyetujui RSV-008 (Riska) pada Meja 02 (Pembayaran: DP Lunas).', 'info', '::1', '2026-12-10 06:37:52'),
(86, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'CHECKIN_RESERVASI', 'RSV-008', 'Check-in pelanggan RSV-008 (Riska).', 'info', '::1', '2026-12-10 06:37:57'),
(87, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'SELESAI_RESERVASI', 'RSV-008', 'Menyelesaikan reservasi RSV-008; meja kembali kosong.', 'info', '::1', '2026-12-10 06:38:01'),
(88, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'UBAH_STATUS_MEJA', 'M-01', 'Mengubah status Meja 01 (M-01) dari Terisi menjadi Terisi.', 'info', '::1', '2026-12-10 06:38:19'),
(89, 4, 'Siti Nursyafika Bahar', 'kasir', 'Shift Pagi', 'LOGOUT', 'siti@fimuracafe.id', 'Siti Nursyafika Bahar (Kasir) keluar dari sistem.', 'info', '::1', '2026-12-10 06:39:39'),
(90, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGIN', 'riska@fimuracafe.id', 'Riska (Admin) masuk ke sistem pada 14:39 WITA.', 'info', '::1', '2026-12-10 06:39:43'),
(91, 2, 'Riska', 'admin', 'Shift Pagi', 'MULAI_SHIFT', 'SHF-6', 'Riska memulai Shift Pagi pada 10/12/2026 14:41 dengan modal kas awal Rp 200.000.', 'info', '::1', '2026-12-10 06:41:18'),
(92, 2, 'Riska', 'admin', 'Shift Pagi', 'LOGOUT', 'riska@fimuracafe.id', 'Riska (Admin) keluar dari sistem.', 'info', '::1', '2026-12-10 06:42:32'),
(93, 1, 'Prof. Syahrir', 'owner', 'Shift Fleksibel', 'LOGIN', 'syahrir@fimuracafe.id', 'Prof. Syahrir (Pemilik Cafe) masuk ke sistem pada 14:42 WITA.', 'info', '::1', '2026-12-10 06:42:40'),
(94, 1, 'Prof. Syahrir', 'owner', 'Shift Fleksibel', 'LOGOUT', 'syahrir@fimuracafe.id', 'Prof. Syahrir (Pemilik Cafe) keluar dari sistem.', 'info', '::1', '2026-12-10 07:06:13'),
(95, 1, 'Prof. Syahrir', 'owner', 'Shift Fleksibel', 'LOGIN', 'syahrir@fimuracafe.id', 'Prof. Syahrir (Pemilik Cafe) masuk ke sistem pada 15:08 WITA.', 'info', '::1', '2026-12-10 07:08:07');

-- --------------------------------------------------------

--
-- Table structure for table `cafe_events`
--

CREATE TABLE `cafe_events` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `category` enum('Live Music','Workshop','Event Spesial') NOT NULL DEFAULT 'Live Music',
  `event_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time DEFAULT NULL,
  `performer` varchar(120) DEFAULT '',
  `location` varchar(100) DEFAULT 'Area Indoor & Teras Fimura',
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cafe_events`
--

INSERT INTO `cafe_events` (`id`, `title`, `category`, `event_date`, `start_time`, `end_time`, `performer`, `location`, `description`, `image`, `is_active`, `created_at`) VALUES
(1, 'Akustik Malam Akhir Pekan', 'Live Music', '2026-12-07', '19:00:00', '21:30:00', 'Loka Akustik Makassar', 'Teras Outdoor Fimura', 'Sesi musik akustik santai menemani makan malam, camilan hangat, dan obrolan akhir pekan bersama sahabat.', 'event_livemusic.jpg', 1, '2026-12-05 05:37:14'),
(2, 'Workshop Pastry & Menghias Camilan Rumahan', 'Workshop', '2026-12-10', '14:00:00', '16:30:00', 'Chef Dapur Fimura Cafe', 'Ruang Dapur & Meja Kreasi', 'Belajar langsung teknik memanggang pastry renyah dan menghias camilan manis. Sudah termasuk bahan dan hasil kreasi dibawa pulang.', 'event_workshop.jpg', 1, '2026-12-05 05:37:14'),
(3, 'Malam Jazz & Santai Bersama', 'Live Music', '2026-12-13', '19:30:00', '22:00:00', 'Trio Nada Makassar', 'Area Indoor Utama', 'Alunan musik jazz hangat di ruang indoor Fimura untuk melepas penat sambil menikmati makan malam dan minuman segar.', 'event_jazz.jpg', 1, '2026-12-05 05:37:14'),
(4, 'Diskusi Buku & Ngobrol Bisnis Kreatif', 'Event Spesial', '2026-12-15', '16:00:00', '18:30:00', 'Komunitas Kreatif Makassar', 'Ruang Meeting Fimura', 'Terbuka untuk mahasiswa dan umum. Berbagi gagasan seputar bisnis kreatif, desain, dan literasi di suasana santai.', 'event_diskusi.jpg', 1, '2026-12-05 05:37:14');

-- --------------------------------------------------------

--
-- Table structure for table `cafe_reviews`
--

CREATE TABLE `cafe_reviews` (
  `id` int(11) NOT NULL,
  `reviewer_name` varchar(100) NOT NULL,
  `rating` tinyint(4) NOT NULL DEFAULT 5,
  `comment` text NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cafe_reviews`
--

INSERT INTO `cafe_reviews` (`id`, `reviewer_name`, `rating`, `comment`, `avatar`, `created_at`) VALUES
(1, 'Meutia Ramadhani', 5, 'Tempatnya nyaman banget buat nugas dan kumpul bareng teman. Almond croissant dan matcha lattenya enak, pelayanannya juga ramah.', 'review_1.jpg', '2026-12-01 05:37:14'),
(2, 'Raja', 5, 'Makanan beratnya porsinya pas dan disajikan hangat. Sistem pesan dari meja dan reservasi pakai DP 50% sangat memudahkan kalau datang ramai.', 'review_2.jpg', '2026-12-02 05:37:14'),
(3, 'Rifqatul Nabila', 5, 'Suka sekali suasana sore di Fimura Cafe, apalagi pas ada live music akustik. Ruangannya bersih, estetik, dan musik latarnya bikin betah.', 'review_3.jpg', '2026-12-03 05:37:14'),
(4, 'Iput Zikma', 4, 'Minuman non-kopinya segar dan pilihan menunya beragam, jadi yang tidak minum kopi tetap punya banyak pilihan favorit di sini.', 'review_4.png', '2026-12-04 05:37:14'),
(5, 'Barbie Ken', 5, 'Cocok untuk rapat kecil maupun makan santai bersama keluarga. Kasirnya sigap, struk jelas, dan sering ada promo voucher menarik.', 'review_5.jpg', '2026-12-04 23:37:14'),
(6, 'ibu Fida S.Tr AB', 5, 'Makanannya sangat enak dan layannya ramah', 'rev_20261210131549_e6a12932.jpg', '2026-12-10 05:15:49'),
(7, 'Mas Yanto kapling', 5, 'Makananya enak-enak dan banyak pilihan', NULL, '2026-12-10 05:18:33'),
(8, 'angel', 5, 'suasana ruangannyys enak dan nyaman', NULL, '2026-12-10 06:35:13');

-- --------------------------------------------------------

--
-- Table structure for table `cafe_tables`
--

CREATE TABLE `cafe_tables` (
  `id` int(11) NOT NULL,
  `table_code` varchar(20) NOT NULL,
  `table_name` varchar(50) NOT NULL,
  `area` varchar(50) NOT NULL DEFAULT 'Indoor',
  `capacity` int(11) NOT NULL DEFAULT 4,
  `status` enum('Kosong','Dipesan','Terisi') NOT NULL DEFAULT 'Kosong',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cafe_tables`
--

INSERT INTO `cafe_tables` (`id`, `table_code`, `table_name`, `area`, `capacity`, `status`, `created_at`) VALUES
(1, 'M-01', 'Meja 01', 'Indoor', 2, 'Terisi', '2026-12-05 05:36:32'),
(3, 'M-03', 'Meja 03', 'Indoor', 4, 'Terisi', '2026-12-05 05:36:32'),
(4, 'M-04', 'Meja 04', 'Window', 4, 'Dipesan', '2026-12-05 05:36:32'),
(5, 'M-05', 'Meja 05', 'Outdoor', 6, 'Kosong', '2026-12-05 05:36:32'),
(6, 'M-06', 'Meja 06', 'Meeting', 8, 'Kosong', '2026-12-05 05:36:32'),
(7, 'M-07', 'Meja 07', 'Meeting', 20, 'Kosong', '2026-12-05 06:27:18'),
(8, 'M-02', 'Meja 02', 'Smoking', 15, 'Kosong', '2026-12-05 06:27:49'),
(9, 'M-08', 'Meja 08', 'VIP', 8, 'Kosong', '2026-12-05 06:28:28'),
(10, 'M-09', 'Meja 09', 'VVIP', 10, 'Kosong', '2026-12-05 06:28:49'),
(11, 'M-10', 'Meja 10', 'Bar', 5, 'Kosong', '2026-12-05 06:29:38');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(60) NOT NULL,
  `slug` varchar(60) NOT NULL,
  `video_key` varchar(40) NOT NULL DEFAULT 'kopi',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `video_key`, `created_at`) VALUES
(1, 'Kopi', 'kopi', 'kopi', '2026-12-05 05:36:32'),
(2, 'Non-Kopi', 'non-kopi', 'spesial', '2026-12-05 05:36:32'),
(3, 'Makanan Berat', 'makanan-berat', 'makanan', '2026-12-05 05:36:32'),
(4, 'Camilan', 'camilan', 'spesial', '2026-12-05 05:36:32');

-- --------------------------------------------------------

--
-- Table structure for table `gallery_photos`
--

CREATE TABLE `gallery_photos` (
  `id` int(11) NOT NULL,
  `title` varchar(120) NOT NULL,
  `caption` varchar(255) DEFAULT '',
  `image` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gallery_photos`
--

INSERT INTO `gallery_photos` (`id`, `title`, `caption`, `image`, `sort_order`, `is_active`, `created_at`) VALUES
(1, 'Ruang Duduk Indoor Fimura', 'Meja kayu hangat dan pencahayaan tenang untuk bersantai maupun bekerja.', 'galeri_1.jpg', 1, 1, '2026-12-05 05:37:14'),
(2, 'Meja Temu & Diskusi', 'Berbagi kopi seduh manual, camilan hangat, dan cerita panjang bersama teman.', 'galeri_2.jpg', 2, 1, '2026-12-05 05:37:14'),
(3, 'Racikan Latte Art Harian', 'Microfoam lembut dituang langsung oleh barista dari meja bar Fimura.', 'galeri_3.jpg', 3, 1, '2026-12-05 05:37:14'),
(4, 'Sudut Jendela Pagi', 'Cahaya alami di tepi jendela, favorit pengunjung di jam buka pagi.', 'galeri_4.jpg', 4, 1, '2026-12-05 05:37:14'),
(5, 'Meja Bar & Mesin Espresso', 'Pusat racikan espresso dan minuman signature Fimura Cafe.', 'galeri_5.jpg', 5, 1, '2026-12-05 05:37:14'),
(6, 'Area Terang & Biji Sangrai', 'Ruang terbuka bergaya minimalis dengan koleksi biji kopi Nusantara.', 'galeri_6.jpg', 6, 1, '2026-12-05 05:37:14');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `price` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `category_id`, `name`, `description`, `price`, `image`, `is_available`, `created_at`) VALUES
(1, 1, 'Cappuccino Fimura', 'Espresso house blend dengan microfoam susu lembut dan taburan cokelat.', 26000, 'menu_1.jpg', 1, '2026-12-05 05:36:32'),
(2, 1, 'Kopi Susu Gula Aren', 'Perpaduan espresso arabika, gula aren organik, dan susu segar creamy.', 24000, 'menu_2.jpg', 1, '2026-12-05 05:36:32'),
(3, 1, 'V60 Single Origin', 'Kopi seduh manual biji Gayo pilihan dengan aroma floral dan karamel.', 28000, 'menu_3.jpg', 1, '2026-12-05 05:36:32'),
(4, 2, 'Matcha Latte Ceremonial', 'Teh hijau Jepang murni dengan susu lembut, tersedia hangat atau dingin.', 29000, 'menu_4.jpg', 1, '2026-12-05 05:36:32'),
(5, 2, 'Lychee Tea Sparkle', 'Teh hitam dingin menyegarkan dengan buah leci asli dan daun mint.', 25000, 'menu_5.jpg', 1, '2026-12-05 05:36:32'),
(6, 3, 'Nasi Ayam Sambal Matah', 'Ayam goreng crispy disajikan hangat bersama nasi pulen dan sambal matah.', 38000, 'menu_20261205141217_190d23b8.jpg', 1, '2026-12-05 05:36:32'),
(7, 3, 'Beef Rice Bowl Teriyaki', 'Irisan daging sapi empuk saus teriyaki rumahan dengan telur setengah matang.', 42000, 'menu_7.jpg', 1, '2026-12-05 05:36:32'),
(8, 3, 'Aglio Olio Smoked Beef', 'Pasta spaghetti tumis bawang putih, cabai kering, dan daging asap.', 39000, 'menu_8.jpg', 1, '2026-12-05 05:36:32'),
(9, 4, 'Almond Butter Croissant', 'Pastry renyah berlapis mentega dengan taburan kacang almond panggang.', 24000, 'menu_20261205140200_3f7f3550.jpg', 1, '2026-12-05 05:36:32'),
(10, 4, 'Truffle French Fries', 'Kentang goreng renyah beraroma minyak truffle dengan keju parmesan.', 26000, 'menu_20261205140215_91a9a7f3.jpg', 1, '2026-12-05 05:36:32');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `target_roles` varchar(60) NOT NULL DEFAULT 'owner,admin,kasir',
  `title` varchar(120) NOT NULL,
  `message` varchar(255) NOT NULL,
  `link` varchar(200) DEFAULT '/dashboard/index.php',
  `type` enum('order','reservation','shift','alert','info') NOT NULL DEFAULT 'info',
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `target_roles`, `title`, `message`, `link`, `type`, `is_read`, `created_at`) VALUES
(1, 'owner,admin', 'Deteksi Selisih Kas Shift Malam', 'Meutia Ramadhani mencatat selisih kas -Rp 10.000 pada penutupan Shift Malam.', '/shift/index.php', 'alert', 0, '2026-12-05 05:37:14'),
(2, 'owner,admin,kasir', 'Bukti Bayar Menunggu Verifikasi', 'Pesanan ORD-005 (QRIS) membutuhkan pemeriksaan bukti pembayaran.', '/pesanan/index.php', 'order', 0, '2026-12-05 05:37:14'),
(3, 'owner,admin,kasir', 'Reservasi Baru Menunggu', 'Reservasi RSV-004 (Raka Wijaya, 6 orang) menunggu persetujuan meja.', '/reservasi/index.php', 'reservation', 0, '2026-12-05 05:37:14'),
(4, 'owner,admin,kasir', 'Pesanan Baru + Bukti Bayar (ORD-007)', 'MUTIA (Dine-in (Meja 01)), Total Rp 63.000 (QRIS).', '/pesanan/detail.php?id=7', 'order', 1, '2026-12-10 03:43:06'),
(5, 'owner,admin', 'Shift Pagi Dimulai', 'Meutia Ramadhani masuk Shift Pagi pukul 11:45 (Modal kas Rp 200.000).', '/shift/index.php', 'shift', 0, '2026-12-10 03:45:27'),
(6, 'owner,admin', 'Shift Malam Dimulai', 'Meutia Ramadhani masuk Shift Malam pukul 11:56 (Modal kas Rp 200.000).', '/shift/index.php', 'shift', 0, '2026-12-10 03:56:41'),
(7, 'owner,admin,kasir', 'Reservasi Baru (RSV-005) - DP Rp 37.500', 'Riska (5 org) tgl 2026-12-10 14:00. Status DP: Menunggu Verifikasi DP.', '/reservasi/index.php?q=RSV-005', 'reservation', 0, '2026-12-10 05:07:14'),
(8, 'owner,admin,kasir', 'Reservasi Dibatalkan (RSV-005)', 'Riska membatalkan reservasi RSV-005. Meja telah kembali kosong.', '/reservasi/index.php', 'reservation', 0, '2026-12-10 05:08:33'),
(9, 'owner,admin', 'Ulasan Baru (5 Bintang)', 'ibu Fida S.Tr AB: Makanannya sangat enak dan layannya ramah', '/dashboard/index.php', 'info', 0, '2026-12-10 05:15:49'),
(10, 'owner,admin', 'Ulasan Baru (5 Bintang)', 'Mas Yanto kapling: Makananya enak-enak dan banyak pilihan', '/dashboard/index.php', 'info', 0, '2026-12-10 05:18:33'),
(11, 'owner,admin,kasir', 'Reservasi Baru (RSV-006) - DP Rp 37.500', 'Riska (5 org) tgl 2026-12-10 18:30. Status DP: Menunggu Verifikasi DP.', '/reservasi/index.php?q=RSV-006', 'reservation', 0, '2026-12-10 05:20:35'),
(12, 'owner,admin,kasir', 'Reservasi Baru (RSV-007) - DP Rp 30.000', 'MUTIA (4 org) tgl 2026-12-10 18:30. Status DP: Menunggu Verifikasi DP.', '/reservasi/index.php?q=RSV-007', 'reservation', 0, '2026-12-10 05:46:39'),
(13, 'owner,admin,kasir', 'Pesanan Baru + Bukti Bayar (ORD-008)', 'mutia (Dine-in (Meja 05)), Total Rp 56.100 (QRIS).', '/pesanan/detail.php?id=8', 'order', 0, '2026-12-10 06:30:48'),
(14, 'owner,admin,kasir', 'Reservasi Baru (RSV-008) - DP Rp 30.000', 'Riska (4 org) tgl 2026-12-14 14:00. Status DP: Menunggu Verifikasi DP.', '/reservasi/index.php?q=RSV-008', 'reservation', 0, '2026-12-10 06:33:28'),
(15, 'owner,admin', 'Ulasan Baru (5 Bintang)', 'angel: suasana ruangannyys enak dan nyaman', '/dashboard/index.php', 'info', 0, '2026-12-10 06:35:13'),
(16, 'owner,admin', 'Shift Pagi Dimulai', 'Siti Nursyafika Bahar masuk Shift Pagi pukul 14:36 (Modal kas Rp 200.000).', '/shift/index.php', 'shift', 0, '2026-12-10 06:36:44'),
(17, 'owner,admin', 'Shift Pagi Dimulai', 'Riska masuk Shift Pagi pukul 14:41 (Modal kas Rp 200.000).', '/shift/index.php', 'shift', 0, '2026-12-10 06:41:18');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_code` varchar(20) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_phone` varchar(30) NOT NULL,
  `order_type` enum('Dine-in','Takeaway','Pre-Order Reservasi') NOT NULL DEFAULT 'Dine-in',
  `reservation_id` int(11) DEFAULT NULL,
  `table_id` int(11) DEFAULT NULL,
  `total_amount` int(11) NOT NULL DEFAULT 0,
  `voucher_code` varchar(40) DEFAULT NULL,
  `discount_amount` int(11) NOT NULL DEFAULT 0,
  `payment_method` enum('Tunai','Transfer','QRIS') NOT NULL DEFAULT 'Tunai',
  `payment_status` enum('Belum Bayar','Menunggu Verifikasi','Lunas') NOT NULL DEFAULT 'Belum Bayar',
  `payment_proof` varchar(255) DEFAULT NULL,
  `status` enum('Diterima','Diproses','Siap','Selesai') NOT NULL DEFAULT 'Diterima',
  `note` varchar(255) DEFAULT '',
  `handled_by` int(11) DEFAULT NULL,
  `shift_session_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `customer_name`, `customer_phone`, `order_type`, `reservation_id`, `table_id`, `total_amount`, `voucher_code`, `discount_amount`, `payment_method`, `payment_status`, `payment_proof`, `status`, `note`, `handled_by`, `shift_session_id`, `created_at`, `updated_at`) VALUES
(1, 'ORD-001', 'Reza Mahendra', '0822-9988-7766', 'Dine-in', NULL, NULL, 158000, NULL, 0, 'Tunai', 'Lunas', NULL, 'Selesai', '-', NULL, NULL, '2026-12-02 05:36:32', '2026-12-05 05:36:32'),
(2, 'ORD-002', 'Nabila Putri', '0811-2233-4455', 'Takeaway', NULL, NULL, 92000, NULL, 0, 'QRIS', 'Lunas', NULL, 'Selesai', '-', NULL, NULL, '2026-12-03 05:36:32', '2026-12-05 05:36:32'),
(3, 'ORD-003', 'Siti Rahma', '0819-3311-9090', 'Dine-in', 1, 1, 114000, NULL, 0, 'Transfer', 'Lunas', NULL, 'Selesai', '-', NULL, NULL, '2026-12-04 05:36:32', '2026-12-05 05:36:32'),
(4, 'ORD-004', 'Budi Santoso', '0812-3400-1122', 'Dine-in', 2, 3, 76000, NULL, 0, 'Tunai', 'Lunas', NULL, 'Selesai', 'Es sedikit', NULL, NULL, '2026-12-05 03:36:32', '2026-12-05 05:36:32'),
(5, 'ORD-005', 'Aulya Ramadhani', '0813-5521-8890', 'Pre-Order Reservasi', 3, 4, 134000, NULL, 0, 'QRIS', 'Menunggu Verifikasi', NULL, 'Diproses', 'Siapkan pukul 18:30 saat tiba', NULL, NULL, '2026-12-05 05:01:32', '2026-12-05 05:36:32'),
(6, 'ORD-006', 'Dimas Pratama', '0852-9910-4400', 'Takeaway', NULL, NULL, 26000, NULL, 0, 'Tunai', 'Belum Bayar', NULL, 'Diterima', 'Less sugar', NULL, NULL, '2026-12-05 05:26:32', '2026-12-05 05:36:32'),
(7, 'ORD-007', 'MUTIA', '085825092048', 'Dine-in', NULL, 1, 63000, NULL, 0, 'QRIS', 'Lunas', 'bukti_20261210114306_9b30f185.png', 'Selesai', 'DEKAT CWO GANTENG', 5, 4, '2026-12-10 03:43:06', '2026-12-10 04:01:11'),
(8, 'ORD-008', 'mutia', '085825092048', 'Dine-in', NULL, 5, 56100, 'NGOPIPAGI', 9900, 'QRIS', 'Lunas', 'bukti_20261210143048_15368dd7.jpg', 'Selesai', 'less sugar', 4, 5, '2026-12-10 06:30:48', '2026-12-10 06:37:14');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `menu_id` int(11) DEFAULT NULL,
  `menu_name` varchar(120) NOT NULL,
  `unit_price` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `menu_id`, `menu_name`, `unit_price`, `quantity`, `subtotal`) VALUES
(1, 1, 7, 'Beef Rice Bowl Teriyaki', 42000, 2, 84000),
(2, 1, 1, 'Cappuccino Fimura', 26000, 2, 52000),
(3, 1, 9, 'Almond Butter Croissant', 22000, 1, 22000),
(4, 2, 2, 'Kopi Susu Gula Aren', 24000, 2, 48000),
(5, 2, 9, 'Almond Butter Croissant', 24000, 1, 24000),
(6, 2, 10, 'Truffle French Fries', 20000, 1, 20000),
(7, 3, 6, 'Nasi Ayam Sambal Matah', 38000, 3, 114000),
(8, 4, 1, 'Cappuccino Fimura', 26000, 2, 52000),
(9, 4, 9, 'Almond Butter Croissant', 24000, 1, 24000),
(10, 5, 4, 'Matcha Latte Ceremonial', 29000, 2, 58000),
(11, 5, 6, 'Nasi Ayam Sambal Matah', 38000, 2, 76000),
(12, 6, 1, 'Cappuccino Fimura', 26000, 1, 26000),
(13, 7, 2, 'Kopi Susu Gula Aren', 24000, 1, 24000),
(14, 7, 8, 'Aglio Olio Smoked Beef', 39000, 1, 39000),
(15, 8, 2, 'Kopi Susu Gula Aren', 24000, 1, 24000),
(16, 8, 7, 'Beef Rice Bowl Teriyaki', 42000, 1, 42000);

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `id` int(11) NOT NULL,
  `reservation_code` varchar(20) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_phone` varchar(30) NOT NULL,
  `reservation_date` date NOT NULL,
  `reservation_time` time NOT NULL,
  `guest_count` int(11) NOT NULL,
  `reservation_fee` int(11) NOT NULL DEFAULT 0,
  `dp_amount` int(11) NOT NULL DEFAULT 0,
  `remaining_amount` int(11) NOT NULL DEFAULT 0,
  `dp_payment_method` enum('QRIS','Transfer','Tunai') NOT NULL DEFAULT 'QRIS',
  `dp_proof` varchar(255) DEFAULT NULL,
  `payment_status` enum('Belum DP','Menunggu Verifikasi DP','DP Lunas','Lunas') NOT NULL DEFAULT 'Belum DP',
  `settled_at` datetime DEFAULT NULL,
  `table_id` int(11) DEFAULT NULL,
  `status` enum('Menunggu','Disetujui','Check-in','Selesai','Batal','Batal (Tidak Hadir)','Ditolak') NOT NULL DEFAULT 'Menunggu',
  `note` varchar(255) DEFAULT '',
  `cancel_reason` varchar(255) DEFAULT '',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`id`, `reservation_code`, `customer_name`, `customer_phone`, `reservation_date`, `reservation_time`, `guest_count`, `reservation_fee`, `dp_amount`, `remaining_amount`, `dp_payment_method`, `dp_proof`, `payment_status`, `settled_at`, `table_id`, `status`, `note`, `cancel_reason`, `created_at`, `updated_at`) VALUES
(1, 'RSV-001', 'Siti Rahma', '0819-3311-9090', '2026-12-04', '11:00:00', 2, 30000, 15000, 15000, 'QRIS', NULL, 'Lunas', NULL, 1, 'Selesai', '-', '', '2026-12-04 05:36:32', '2026-12-05 05:37:13'),
(2, 'RSV-002', 'Budi Santoso', '0812-3400-1122', '2026-12-05', '13:00:00', 3, 45000, 22500, 22500, 'QRIS', NULL, 'Lunas', NULL, 3, 'Check-in', 'Dekat stop kontak', '', '2026-12-05 02:36:32', '2026-12-05 05:37:13'),
(3, 'RSV-003', 'Aulya Ramadhani', '0813-5521-8890', '2026-12-05', '18:30:00', 4, 60000, 30000, 30000, 'QRIS', NULL, 'DP Lunas', NULL, 4, 'Disetujui', 'Dekat jendela untuk diskusi tugas', '', '2026-12-05 04:36:32', '2026-12-05 05:37:13'),
(4, 'RSV-004', 'Raka Wijaya', '0821-7788-1234', '2026-12-05', '19:00:00', 6, 90000, 45000, 45000, 'QRIS', NULL, 'Menunggu Verifikasi DP', NULL, NULL, 'Menunggu', 'Area outdoor jika tersedia', '', '2026-12-05 05:16:32', '2026-12-05 05:37:13'),
(5, 'RSV-005', 'Riska', '085825092048', '2026-12-10', '14:00:00', 5, 75000, 37500, 37500, 'QRIS', 'dp_20261210130714_e64f9d58.png', 'Menunggu Verifikasi DP', NULL, NULL, 'Batal', 'Menghadiri Workshop Pastry & Menghias Camilan Rumahan', 'Dibatalkan oleh pelanggan sebelum kedatangan', '2026-12-10 05:07:14', '2026-12-10 05:08:33'),
(6, 'RSV-006', 'Riska', '085825092048', '2026-12-10', '18:30:00', 5, 75000, 37500, 37500, 'QRIS', 'dp_20261210132035_66f3825a.jpg', 'Lunas', '2026-12-10 13:21:43', 8, 'Selesai', 'Pilihan meja: Meja 02 (Smoking)', '', '2026-12-10 05:20:35', '2026-12-10 05:22:25'),
(7, 'RSV-007', 'MUTIA', '085825092048', '2026-12-10', '18:30:00', 4, 60000, 30000, 30000, 'QRIS', 'dp_20261210134639_5a22b13a.jpg', 'Menunggu Verifikasi DP', NULL, NULL, 'Menunggu', '', '', '2026-12-10 05:46:39', '2026-12-10 05:46:39'),
(8, 'RSV-008', 'Riska', '085825092048', '2026-12-14', '14:00:00', 4, 60000, 30000, 30000, 'QRIS', 'dp_20261210143328_3ce22999.jpg', 'DP Lunas', NULL, 8, 'Selesai', 'Menghadiri Workshop Pastry & Menghias Camilan Rumahan', '', '2026-12-10 06:33:28', '2026-12-10 06:38:01');

-- --------------------------------------------------------

--
-- Table structure for table `shift_sessions`
--

CREATE TABLE `shift_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `shift_type` enum('Pagi','Malam','Fleksibel') NOT NULL DEFAULT 'Pagi',
  `clock_in` datetime NOT NULL DEFAULT current_timestamp(),
  `clock_out` datetime DEFAULT NULL,
  `opening_cash` int(11) NOT NULL DEFAULT 200000,
  `system_cash_sales` int(11) NOT NULL DEFAULT 0,
  `system_noncash_sales` int(11) NOT NULL DEFAULT 0,
  `reported_cash` int(11) DEFAULT NULL,
  `discrepancy` int(11) NOT NULL DEFAULT 0,
  `notes` varchar(255) DEFAULT '',
  `status` enum('Aktif','Selesai','Selisih') NOT NULL DEFAULT 'Aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shift_sessions`
--

INSERT INTO `shift_sessions` (`id`, `user_id`, `shift_type`, `clock_in`, `clock_out`, `opening_cash`, `system_cash_sales`, `system_noncash_sales`, `reported_cash`, `discrepancy`, `notes`, `status`) VALUES
(1, 4, 'Pagi', '2026-12-04 13:37:14', '2026-12-04 20:37:14', 200000, 158000, 114000, 358000, 0, 'Setoran kas shift pagi sesuai perhitungan sistem.', 'Selesai'),
(2, 5, 'Malam', '2026-12-04 20:37:14', '2026-12-05 03:37:14', 200000, 76000, 92000, 266000, -10000, 'Terdapat selisih kurang Rp 10.000 saat pengembalian uang tunai pelanggan.', 'Selisih'),
(3, 5, 'Pagi', '2026-12-10 11:45:27', '2026-12-10 11:46:45', 200000, 0, 0, 200000, 0, '', 'Selesai'),
(4, 5, 'Malam', '2026-12-10 11:56:41', '2026-12-10 12:33:12', 200000, 0, 63000, 200000, 0, '', 'Selesai'),
(5, 4, 'Pagi', '2026-12-10 14:36:44', NULL, 200000, 0, 0, NULL, 0, '', 'Aktif'),
(6, 2, 'Pagi', '2026-12-10 14:41:18', NULL, 200000, 0, 0, NULL, 0, '', 'Aktif');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `pass_ref` varchar(120) DEFAULT NULL,
  `role` enum('owner','admin','kasir') NOT NULL DEFAULT 'kasir',
  `shift_type` enum('Pagi','Malam','Fleksibel') NOT NULL DEFAULT 'Fleksibel',
  `shift_hours` varchar(40) NOT NULL DEFAULT '08:00 - 22:00',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `pass_ref`, `role`, `shift_type`, `shift_hours`, `is_active`, `last_login_at`, `created_at`) VALUES
(1, 'Prof. Syahrir', 'syahrir@fimuracafe.id', '$2y$10$H9Tm4/HK2LWWjUyuCyB9Ue4RYt6AWWof1GiD7/otRg893g9Oh/NpK', 'owner123', 'owner', 'Fleksibel', '08:00 - 22:00', 1, '2026-12-10 15:08:07', '2026-12-05 05:37:14'),
(2, 'Riska', 'riska@fimuracafe.id', '$2y$10$HdGdS/HK/DM74U7LLiWTqezGr2xyyAitcasnLxNI6QwDtaWZcx7MS', 'admin123', 'admin', 'Pagi', '08:00 - 15:00', 1, '2026-12-10 14:39:43', '2026-12-05 05:37:14'),
(3, 'Aulya Ramadhani', 'aulya@fimuracafe.id', '$2y$10$5qu4Vs33FsQV2QnXYGO.A.1bbF1kakzNNO0.5Y3z7VsgpxzPi39b6', 'admin123', 'admin', 'Malam', '15:00 - 22:00', 1, '2026-12-05 14:00:14', '2026-12-05 05:37:14'),
(4, 'Siti Nursyafika Bahar', 'siti@fimuracafe.id', '$2y$10$nKlsla9mGFME2dhrQ67DVuehhOEfQrDq9/w2Q7N.ROJKY/hg8EfWK', 'kasir123', 'kasir', 'Pagi', '08:00 - 15:00', 1, '2026-12-10 14:36:15', '2026-12-05 05:37:14'),
(5, 'Meutia Ramadhani', 'meutia@fimuracafe.id', '$2y$10$v8b/535P9vsd6sNyj2tlCuXwem9Jz3reSBwuyUOpLh8ov2NnsO1hu', 'kasir123', 'kasir', 'Malam', '15:00 - 22:00', 1, '2026-12-10 13:47:11', '2026-12-05 05:37:14');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` int(11) NOT NULL,
  `code` varchar(40) NOT NULL,
  `title` varchar(120) NOT NULL,
  `description` varchar(255) DEFAULT '',
  `discount_type` enum('percent','fixed') NOT NULL DEFAULT 'percent',
  `discount_value` int(11) NOT NULL DEFAULT 10,
  `min_order` int(11) NOT NULL DEFAULT 0,
  `valid_until` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `code`, `title`, `description`, `discount_type`, `discount_value`, `min_order`, `valid_until`, `is_active`, `created_at`) VALUES
(1, 'NGOPIPAGI', 'Diskon Kopi Pagi 15%', 'Berlaku untuk pemesanan menu kopi dan pastry minimal belanja Rp 40.000.', 'percent', 15, 40000, '2027-01-19', 1, '2026-12-05 05:37:14'),
(2, 'FIMURA10K', 'Potongan Langsung Rp 10.000', 'Hemat Rp 10.000 untuk makan di tempat maupun pre-order dengan transaksi minimal Rp 60.000.', 'fixed', 10000, 60000, '2027-02-03', 1, '2026-12-05 05:37:14'),
(3, 'LIVEMUSIC20', 'Promo Malam Akustik 20%', 'Nikmati potongan 20% saat menghadiri jadwal Live Music & Workshop, minimal belanja Rp 80.000.', 'percent', 20, 80000, '2027-01-04', 1, '2026-12-05 05:37:14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cafe_events`
--
ALTER TABLE `cafe_events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cafe_reviews`
--
ALTER TABLE `cafe_reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cafe_tables`
--
ALTER TABLE `cafe_tables`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `table_code` (`table_code`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `gallery_photos`
--
ALTER TABLE `gallery_photos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_menus_category` (`category_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_code` (`order_code`),
  ADD KEY `fk_orders_reservation` (`reservation_id`),
  ADD KEY `fk_orders_table` (`table_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_items_order` (`order_id`),
  ADD KEY `fk_order_items_menu` (`menu_id`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reservation_code` (`reservation_code`),
  ADD KEY `fk_reservations_table` (`table_id`);

--
-- Indexes for table `shift_sessions`
--
ALTER TABLE `shift_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_shift_user` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT for table `cafe_events`
--
ALTER TABLE `cafe_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `cafe_reviews`
--
ALTER TABLE `cafe_reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `cafe_tables`
--
ALTER TABLE `cafe_tables`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `gallery_photos`
--
ALTER TABLE `gallery_photos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `shift_sessions`
--
ALTER TABLE `shift_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `menus`
--
ALTER TABLE `menus`
  ADD CONSTRAINT `fk_menus_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_orders_table` FOREIGN KEY (`table_id`) REFERENCES `cafe_tables` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_menu` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `fk_reservations_table` FOREIGN KEY (`table_id`) REFERENCES `cafe_tables` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shift_sessions`
--
ALTER TABLE `shift_sessions`
  ADD CONSTRAINT `fk_shift_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
