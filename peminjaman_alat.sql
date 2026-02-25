-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 25, 2026 at 10:24 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `peminjaman_alat`
--

-- --------------------------------------------------------

--
-- Table structure for table `alats`
--

CREATE TABLE `alats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_alat` varchar(255) NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `stok` int(11) NOT NULL,
  `kondisi` enum('baik','rusak_ringan','rusak_berat') NOT NULL DEFAULT 'baik',
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `alats`
--

INSERT INTO `alats` (`id`, `nama_alat`, `kategori_id`, `stok`, `kondisi`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Laptop ASUS ROG', 1, 6, 'baik', 'Laptop gaming high performance', '2026-02-25 12:36:50', '2026-02-25 13:59:24'),
(2, 'Printer Epson L3210', 1, 3, 'baik', 'Printer multifungsi', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(3, 'Proyektor BenQ', 1, 2, 'baik', 'Proyektor presentasi', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(4, 'Meja Kerja', 2, 10, 'baik', 'Meja kerja ergonomis', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(5, 'Kursi Kantor', 2, 15, 'baik', 'Kursi kantor dengan sandaran', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(6, 'Filing Cabinet', 2, 4, 'rusak_ringan', 'Lemari arsip kantor', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(7, 'Bor Listrik', 3, 3, 'baik', 'Bor listrik dengan berbagai mata bor', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(8, 'Gerinda Tangan', 3, 2, 'baik', 'Gerinda tangan untuk cutting', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(9, 'Palu Godam', 3, 5, 'baik', 'Palu godam untuk konstruksi', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(10, 'PC Desktop Core i7', 4, 5, 'baik', 'PC desktop untuk programming', '2026-02-25 12:36:50', '2026-02-25 14:02:35'),
(11, 'Monitor LG 24\"', 4, 6, 'baik', 'Monitor LED 24 inch', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(12, 'Keyboard Mechanical', 4, 8, 'baik', 'Keyboard mechanical RGB', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(13, 'Speaker Bluetooth', 5, 4, 'baik', 'Speaker bluetooth portable', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(14, 'Microphone Wireless', 5, 2, 'baik', 'Microphone wireless untuk presentasi', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(15, 'Camera DSLR', 5, 1, 'rusak_ringan', 'Kamera DSLR untuk dokumentasi', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(16, 'Basket Ball', 6, 10, 'baik', 'Bola basket standar', '2026-02-25 12:36:51', '2026-02-25 12:36:51'),
(17, 'Sepak Bola', 6, 8, 'baik', 'Bola sepak bola', '2026-02-25 12:36:51', '2026-02-25 12:36:51'),
(18, 'Raket Badminton', 6, 6, 'baik', 'Raket badminton professional', '2026-02-25 12:36:51', '2026-02-25 12:36:51'),
(19, 'Laptop ASUS ROG', 1, 5, 'baik', 'Laptop gaming high performance', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(20, 'Printer Epson L3210', 1, 3, 'baik', 'Printer multifungsi', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(21, 'Proyektor BenQ', 1, 2, 'baik', 'Proyektor presentasi', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(22, 'Meja Kerja', 2, 10, 'baik', 'Meja kerja ergonomis', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(23, 'Kursi Kantor', 2, 15, 'baik', 'Kursi kantor dengan sandaran', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(24, 'Filing Cabinet', 2, 4, 'rusak_ringan', 'Lemari arsip kantor', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(25, 'Bor Listrik', 3, 3, 'baik', 'Bor listrik dengan berbagai mata bor', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(26, 'Gerinda Tangan', 3, 2, 'baik', 'Gerinda tangan untuk cutting', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(27, 'Palu Godam', 3, 5, 'baik', 'Palu godam untuk konstruksi', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(28, 'PC Desktop Core i7', 4, 4, 'baik', 'PC desktop untuk programming', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(29, 'Monitor LG 24\"', 4, 6, 'baik', 'Monitor LED 24 inch', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(30, 'Keyboard Mechanical', 4, 8, 'baik', 'Keyboard mechanical RGB', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(31, 'Speaker Bluetooth', 5, 4, 'baik', 'Speaker bluetooth portable', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(32, 'Microphone Wireless', 5, 2, 'baik', 'Microphone wireless untuk presentasi', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(33, 'Camera DSLR', 5, 1, 'rusak_ringan', 'Kamera DSLR untuk dokumentasi', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(34, 'Basket Ball', 6, 10, 'baik', 'Bola basket standar', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(35, 'Sepak Bola', 6, 8, 'baik', 'Bola sepak bola', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(36, 'Raket Badminton', 6, 6, 'baik', 'Raket badminton professional', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(37, 'Laptop ASUS ROG', 1, 5, 'baik', 'Laptop gaming high performance', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(38, 'Printer Epson L3210', 1, 3, 'baik', 'Printer multifungsi', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(39, 'Proyektor BenQ', 1, 2, 'baik', 'Proyektor presentasi', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(40, 'Meja Kerja', 2, 10, 'baik', 'Meja kerja ergonomis', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(41, 'Kursi Kantor', 2, 15, 'baik', 'Kursi kantor dengan sandaran', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(42, 'Filing Cabinet', 2, 4, 'rusak_ringan', 'Lemari arsip kantor', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(43, 'Bor Listrik', 3, 3, 'baik', 'Bor listrik dengan berbagai mata bor', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(44, 'Gerinda Tangan', 3, 2, 'baik', 'Gerinda tangan untuk cutting', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(45, 'Palu Godam', 3, 5, 'baik', 'Palu godam untuk konstruksi', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(46, 'PC Desktop Core i7', 4, 4, 'baik', 'PC desktop untuk programming', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(47, 'Monitor LG 24\"', 4, 6, 'baik', 'Monitor LED 24 inch', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(48, 'Keyboard Mechanical', 4, 8, 'baik', 'Keyboard mechanical RGB', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(49, 'Speaker Bluetooth', 5, 4, 'baik', 'Speaker bluetooth portable', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(50, 'Microphone Wireless', 5, 2, 'baik', 'Microphone wireless untuk presentasi', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(51, 'Camera DSLR', 5, 1, 'rusak_ringan', 'Kamera DSLR untuk dokumentasi', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(52, 'Basket Ball', 6, 10, 'baik', 'Bola basket standar', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(53, 'Sepak Bola', 6, 8, 'baik', 'Bola sepak bola', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(54, 'Raket Badminton', 6, 6, 'baik', 'Raket badminton professional', '2026-02-25 12:37:53', '2026-02-25 12:37:53');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategoris`
--

INSERT INTO `kategoris` (`id`, `nama_kategori`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Elektronik', 'Peralatan elektronik dan gadget', '2026-02-25 12:36:22', '2026-02-25 12:36:22'),
(2, 'Peralatan Kantor', 'Peralatan untuk kebutuhan kantor', '2026-02-25 12:36:22', '2026-02-25 12:36:22'),
(3, 'Alat Berat', 'Peralatan konstruksi dan alat berat', '2026-02-25 12:36:22', '2026-02-25 12:36:22'),
(4, 'Komputer & IT', 'Peralatan komputer dan teknologi informasi', '2026-02-25 12:36:22', '2026-02-25 12:36:22'),
(5, 'Audio Visual', 'Peralatan audio dan visual', '2026-02-25 12:36:22', '2026-02-25 12:36:22'),
(6, 'Olahraga', 'Peralatan olahraga dan fitness', '2026-02-25 12:36:22', '2026-02-25 12:36:22'),
(7, 'Elektronik', 'Peralatan elektronik dan gadget', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(8, 'Peralatan Kantor', 'Peralatan untuk kebutuhan kantor', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(9, 'Alat Berat', 'Peralatan konstruksi dan alat berat', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(10, 'Komputer & IT', 'Peralatan komputer dan teknologi informasi', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(11, 'Audio Visual', 'Peralatan audio dan visual', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(12, 'Olahraga', 'Peralatan olahraga dan fitness', '2026-02-25 12:36:50', '2026-02-25 12:36:50'),
(13, 'Elektronik', 'Peralatan elektronik dan gadget', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(14, 'Peralatan Kantor', 'Peralatan untuk kebutuhan kantor', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(15, 'Alat Berat', 'Peralatan konstruksi dan alat berat', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(16, 'Komputer & IT', 'Peralatan komputer dan teknologi informasi', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(17, 'Audio Visual', 'Peralatan audio dan visual', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(18, 'Olahraga', 'Peralatan olahraga dan fitness', '2026-02-25 12:37:43', '2026-02-25 12:37:43'),
(19, 'Elektronik', 'Peralatan elektronik dan gadget', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(20, 'Peralatan Kantor', 'Peralatan untuk kebutuhan kantor', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(21, 'Alat Berat', 'Peralatan konstruksi dan alat berat', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(22, 'Komputer & IT', 'Peralatan komputer dan teknologi informasi', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(23, 'Audio Visual', 'Peralatan audio dan visual', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(24, 'Olahraga', 'Peralatan olahraga dan fitness', '2026-02-25 12:37:53', '2026-02-25 12:37:53');

-- --------------------------------------------------------

--
-- Table structure for table `log_activities`
--

CREATE TABLE `log_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `aktivitas` varchar(255) NOT NULL,
  `waktu` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `log_activities`
--

INSERT INTO `log_activities` (`id`, `user_id`, `aktivitas`, `waktu`, `created_at`, `updated_at`) VALUES
(1, 3, 'Melihat daftar alat tersedia', '2026-02-25 12:39:01', '2026-02-25 12:39:01', '2026-02-25 12:39:01'),
(2, 3, 'Melihat daftar alat tersedia', '2026-02-25 12:41:17', '2026-02-25 12:41:17', '2026-02-25 12:41:17'),
(3, 3, 'Melihat daftar alat tersedia', '2026-02-25 12:53:17', '2026-02-25 12:53:17', '2026-02-25 12:53:17'),
(4, 3, 'Mengajukan peminjaman: Laptop ASUS ROG', '2026-02-25 12:53:34', '2026-02-25 12:53:34', '2026-02-25 12:53:34'),
(5, 3, 'Melihat daftar peminjaman saya', '2026-02-25 12:54:59', '2026-02-25 12:54:59', '2026-02-25 12:54:59'),
(6, 3, 'Melihat daftar peminjaman saya', '2026-02-25 12:59:26', '2026-02-25 12:59:26', '2026-02-25 12:59:26'),
(7, 3, 'Melihat daftar peminjaman saya', '2026-02-25 12:59:46', '2026-02-25 12:59:46', '2026-02-25 12:59:46'),
(8, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:00:05', '2026-02-25 13:00:05', '2026-02-25 13:00:05'),
(9, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:11:27', '2026-02-25 13:11:27', '2026-02-25 13:11:27'),
(10, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:12:09', '2026-02-25 13:12:09', '2026-02-25 13:12:09'),
(11, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:12:26', '2026-02-25 13:12:26', '2026-02-25 13:12:26'),
(12, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:12:47', '2026-02-25 13:12:47', '2026-02-25 13:12:47'),
(13, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:13:37', '2026-02-25 13:13:37', '2026-02-25 13:13:37'),
(14, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:14:09', '2026-02-25 13:14:09', '2026-02-25 13:14:09'),
(15, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:19:10', '2026-02-25 13:19:10', '2026-02-25 13:19:10'),
(16, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:21:46', '2026-02-25 13:21:46', '2026-02-25 13:21:46'),
(17, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:22:13', '2026-02-25 13:22:13', '2026-02-25 13:22:13'),
(18, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:22:24', '2026-02-25 13:22:24', '2026-02-25 13:22:24'),
(19, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:23:26', '2026-02-25 13:23:26', '2026-02-25 13:23:26'),
(20, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:24:38', '2026-02-25 13:24:38', '2026-02-25 13:24:38'),
(21, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:25:45', '2026-02-25 13:25:45', '2026-02-25 13:25:45'),
(22, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:33:23', '2026-02-25 13:33:23', '2026-02-25 13:33:23'),
(23, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:33:44', '2026-02-25 13:33:44', '2026-02-25 13:33:44'),
(24, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:33:57', '2026-02-25 13:33:57', '2026-02-25 13:33:57'),
(25, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:34:21', '2026-02-25 13:34:21', '2026-02-25 13:34:21'),
(26, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:34:54', '2026-02-25 13:34:54', '2026-02-25 13:34:54'),
(27, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:35:22', '2026-02-25 13:35:22', '2026-02-25 13:35:22'),
(28, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:36:31', '2026-02-25 13:36:31', '2026-02-25 13:36:31'),
(29, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:37:40', '2026-02-25 13:37:40', '2026-02-25 13:37:40'),
(30, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:37:54', '2026-02-25 13:37:54', '2026-02-25 13:37:54'),
(31, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:38:25', '2026-02-25 13:38:25', '2026-02-25 13:38:25'),
(32, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:38:42', '2026-02-25 13:38:42', '2026-02-25 13:38:42'),
(33, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:39:21', '2026-02-25 13:39:21', '2026-02-25 13:39:21'),
(34, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:39:44', '2026-02-25 13:39:44', '2026-02-25 13:39:44'),
(35, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:39:53', '2026-02-25 13:39:53', '2026-02-25 13:39:53'),
(36, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:40:12', '2026-02-25 13:40:12', '2026-02-25 13:40:12'),
(37, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:40:28', '2026-02-25 13:40:28', '2026-02-25 13:40:28'),
(38, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:40:51', '2026-02-25 13:40:51', '2026-02-25 13:40:51'),
(39, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:41:04', '2026-02-25 13:41:04', '2026-02-25 13:41:04'),
(40, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:41:19', '2026-02-25 13:41:19', '2026-02-25 13:41:19'),
(41, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:41:30', '2026-02-25 13:41:30', '2026-02-25 13:41:30'),
(42, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:41:43', '2026-02-25 13:41:43', '2026-02-25 13:41:43'),
(43, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:41:56', '2026-02-25 13:41:56', '2026-02-25 13:41:56'),
(44, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:42:13', '2026-02-25 13:42:13', '2026-02-25 13:42:13'),
(45, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:42:29', '2026-02-25 13:42:29', '2026-02-25 13:42:29'),
(46, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:42:45', '2026-02-25 13:42:45', '2026-02-25 13:42:45'),
(47, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:45:21', '2026-02-25 13:45:21', '2026-02-25 13:45:21'),
(48, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:46:12', '2026-02-25 13:46:12', '2026-02-25 13:46:12'),
(49, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:46:38', '2026-02-25 13:46:38', '2026-02-25 13:46:38'),
(50, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:47:06', '2026-02-25 13:47:06', '2026-02-25 13:47:06'),
(51, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:47:24', '2026-02-25 13:47:24', '2026-02-25 13:47:24'),
(52, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:50:24', '2026-02-25 13:50:24', '2026-02-25 13:50:24'),
(53, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:50:41', '2026-02-25 13:50:41', '2026-02-25 13:50:41'),
(54, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:52:22', '2026-02-25 13:52:22', '2026-02-25 13:52:22'),
(55, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:52:27', '2026-02-25 13:52:27', '2026-02-25 13:52:27'),
(56, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:52:34', '2026-02-25 13:52:34', '2026-02-25 13:52:34'),
(57, 3, 'Melihat daftar alat tersedia', '2026-02-25 13:52:47', '2026-02-25 13:52:47', '2026-02-25 13:52:47'),
(58, 3, 'Mengajukan peminjaman: Printer Epson L3210', '2026-02-25 13:54:33', '2026-02-25 13:54:33', '2026-02-25 13:54:33'),
(59, 3, 'Melihat daftar peminjaman saya', '2026-02-25 13:54:34', '2026-02-25 13:54:34', '2026-02-25 13:54:34'),
(60, 1, 'Melihat daftar pengembalian', '2026-02-25 13:55:58', '2026-02-25 13:55:58', '2026-02-25 13:55:58'),
(61, 1, 'Melihat daftar peminjaman', '2026-02-25 13:56:10', '2026-02-25 13:56:10', '2026-02-25 13:56:10'),
(62, 1, 'Menolak peminjaman: Printer Epson L3210 oleh John Doe', '2026-02-25 13:56:28', '2026-02-25 13:56:28', '2026-02-25 13:56:28'),
(63, 1, 'Melihat daftar peminjaman', '2026-02-25 13:56:29', '2026-02-25 13:56:29', '2026-02-25 13:56:29'),
(64, 1, 'Menginput pengembalian: Laptop ASUS ROG oleh User Test', '2026-02-25 13:59:24', '2026-02-25 13:59:24', '2026-02-25 13:59:24'),
(65, 1, 'Melihat daftar pengembalian', '2026-02-25 13:59:25', '2026-02-25 13:59:25', '2026-02-25 13:59:25'),
(66, 1, 'Melihat daftar pengembalian', '2026-02-25 14:00:26', '2026-02-25 14:00:26', '2026-02-25 14:00:26'),
(67, 1, 'Melihat daftar pengembalian', '2026-02-25 14:00:37', '2026-02-25 14:00:37', '2026-02-25 14:00:37'),
(68, 1, 'Melihat daftar pengembalian', '2026-02-25 14:00:48', '2026-02-25 14:00:48', '2026-02-25 14:00:48'),
(69, 1, 'Melihat daftar user', '2026-02-25 14:00:57', '2026-02-25 14:00:57', '2026-02-25 14:00:57'),
(70, 1, 'Melihat daftar peminjaman', '2026-02-25 14:01:03', '2026-02-25 14:01:03', '2026-02-25 14:01:03'),
(71, 1, 'Menginput pengembalian: PC Desktop Core i7 oleh Budi Santoso', '2026-02-25 14:02:35', '2026-02-25 14:02:35', '2026-02-25 14:02:35'),
(72, 1, 'Melihat daftar pengembalian', '2026-02-25 14:02:36', '2026-02-25 14:02:36', '2026-02-25 14:02:36'),
(73, 1, 'Melihat daftar pengembalian', '2026-02-25 14:03:23', '2026-02-25 14:03:23', '2026-02-25 14:03:23'),
(74, 1, 'Melihat daftar pengembalian', '2026-02-25 14:04:29', '2026-02-25 14:04:29', '2026-02-25 14:04:29'),
(75, 1, 'Melihat daftar pengembalian', '2026-02-25 14:06:01', '2026-02-25 14:06:01', '2026-02-25 14:06:01'),
(76, 1, 'Melihat daftar peminjaman', '2026-02-25 14:06:18', '2026-02-25 14:06:18', '2026-02-25 14:06:18'),
(77, 1, 'Melihat daftar pengembalian', '2026-02-25 14:07:08', '2026-02-25 14:07:08', '2026-02-25 14:07:08'),
(78, 1, 'Melihat daftar alat', '2026-02-25 14:07:29', '2026-02-25 14:07:29', '2026-02-25 14:07:29'),
(79, 1, 'Melihat daftar alat', '2026-02-25 14:08:37', '2026-02-25 14:08:37', '2026-02-25 14:08:37'),
(80, 1, 'Melihat daftar alat', '2026-02-25 14:09:56', '2026-02-25 14:09:56', '2026-02-25 14:09:56'),
(81, 1, 'Melihat daftar alat', '2026-02-25 14:11:12', '2026-02-25 14:11:12', '2026-02-25 14:11:12'),
(82, 1, 'Melihat daftar kategori', '2026-02-25 14:11:37', '2026-02-25 14:11:37', '2026-02-25 14:11:37'),
(83, 1, 'Melihat daftar kategori', '2026-02-25 14:13:37', '2026-02-25 14:13:37', '2026-02-25 14:13:37'),
(84, 1, 'Melihat daftar alat', '2026-02-25 14:13:47', '2026-02-25 14:13:47', '2026-02-25 14:13:47'),
(85, 1, 'Melihat daftar kategori', '2026-02-25 14:13:57', '2026-02-25 14:13:57', '2026-02-25 14:13:57'),
(86, 1, 'Melihat daftar kategori', '2026-02-25 14:16:10', '2026-02-25 14:16:10', '2026-02-25 14:16:10'),
(87, 1, 'Melihat daftar kategori', '2026-02-25 14:18:28', '2026-02-25 14:18:28', '2026-02-25 14:18:28'),
(88, 1, 'Melihat daftar kategori', '2026-02-25 14:18:29', '2026-02-25 14:18:29', '2026-02-25 14:18:29'),
(89, 1, 'Melihat daftar alat', '2026-02-25 14:18:38', '2026-02-25 14:18:38', '2026-02-25 14:18:38'),
(90, 1, 'Mengupdate alat: Laptop ASUS ROG', '2026-02-25 14:18:48', '2026-02-25 14:18:48', '2026-02-25 14:18:48'),
(91, 1, 'Melihat daftar alat', '2026-02-25 14:18:49', '2026-02-25 14:18:49', '2026-02-25 14:18:49'),
(92, 1, 'Melihat daftar kategori', '2026-02-25 14:18:52', '2026-02-25 14:18:52', '2026-02-25 14:18:52'),
(93, 1, 'Melihat daftar user', '2026-02-25 14:19:09', '2026-02-25 14:19:09', '2026-02-25 14:19:09'),
(94, 1, 'Mencetak laporan peminjaman', '2026-02-25 14:20:06', '2026-02-25 14:20:06', '2026-02-25 14:20:06'),
(95, 1, 'Mencetak laporan peminjaman', '2026-02-25 14:21:14', '2026-02-25 14:21:14', '2026-02-25 14:21:14'),
(96, 1, 'Mencetak laporan peminjaman', '2026-02-25 14:22:02', '2026-02-25 14:22:02', '2026-02-25 14:22:02');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_25_101432_create_kategoris_table', 1),
(5, '2026_02_25_101434_create_alats_table', 1),
(6, '2026_02_25_101437_create_peminjamen_table', 1),
(7, '2026_02_25_101439_create_pengembalian_table', 1),
(8, '2026_02_25_101441_create_log_activities_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `peminjamen`
--

CREATE TABLE `peminjamen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `alat_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `status` enum('pending','disetujui','ditolak','dikembalikan') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjamen`
--

INSERT INTO `peminjamen` (`id`, `user_id`, `alat_id`, `tanggal_pinjam`, `tanggal_kembali`, `status`, `created_at`, `updated_at`) VALUES
(1, 3, 1, '2026-02-20', '2026-02-27', 'dikembalikan', '2026-02-25 12:36:51', '2026-02-25 13:59:24'),
(2, 4, 2, '2026-02-22', '2026-03-01', 'ditolak', '2026-02-25 12:36:51', '2026-02-25 13:56:28'),
(3, 5, 3, '2026-02-18', '2026-02-24', 'dikembalikan', '2026-02-25 12:36:51', '2026-02-25 12:36:51'),
(4, 6, 10, '2026-02-23', '2026-03-02', 'disetujui', '2026-02-25 12:36:51', '2026-02-25 12:36:51'),
(5, 7, 13, '2026-02-24', '2026-02-28', 'ditolak', '2026-02-25 12:36:51', '2026-02-25 12:36:51'),
(6, 3, 1, '2026-02-20', '2026-02-27', 'disetujui', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(7, 4, 2, '2026-02-22', '2026-03-01', 'pending', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(8, 5, 3, '2026-02-18', '2026-02-24', 'dikembalikan', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(9, 6, 10, '2026-02-23', '2026-03-02', 'dikembalikan', '2026-02-25 12:37:53', '2026-02-25 14:02:35'),
(10, 7, 13, '2026-02-24', '2026-02-28', 'ditolak', '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(11, 3, 1, '2026-02-26', '2026-02-28', 'pending', '2026-02-25 12:53:34', '2026-02-25 12:53:34'),
(12, 3, 2, '2026-02-26', '2026-03-05', 'pending', '2026-02-25 13:54:33', '2026-02-25 13:54:33');

-- --------------------------------------------------------

--
-- Table structure for table `pengembalian`
--

CREATE TABLE `pengembalian` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `peminjaman_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_dikembalikan` date NOT NULL,
  `kondisi_setelah` enum('baik','rusak_ringan','rusak_berat') NOT NULL,
  `denda` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengembalian`
--

INSERT INTO `pengembalian` (`id`, `peminjaman_id`, `tanggal_dikembalikan`, `kondisi_setelah`, `denda`, `created_at`, `updated_at`) VALUES
(1, 3, '2026-02-24', 'baik', 0.00, '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(2, 8, '2026-02-24', 'baik', 0.00, '2026-02-25 12:37:53', '2026-02-25 12:37:53'),
(3, 1, '2026-02-25', 'rusak_ringan', 20000.00, '2026-02-25 13:59:24', '2026-02-25 13:59:24'),
(4, 9, '2026-02-25', 'rusak_berat', 80000.00, '2026-02-25 14:02:35', '2026-02-25 14:02:35');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('9mPgS5ZDPWis6HgX1jvGdbYh95ISNJwV3nLyOy2s', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibzlZQ2gwZWx2ekptVXdFQ1lZT3lTWGN2a0ZsOTc2Z0t3SWVteHVZUSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozOToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2thdGVnb3Jpcy8xIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9rYXRlZ29yaXMvMSI7czo1OiJyb3V0ZSI7czoyMDoiYWRtaW4ua2F0ZWdvcmlzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772054275),
('9VdXST1ugWe9w26MqmjzPdQ9Wt706A9Nd6767Gud', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiYjVWSDVRUnVJVGdKT2FpbkpSYTVXOURUanRUcWEwc0dZaE1MSUs1MCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2FsYXRzLzEiO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czozNToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2FsYXRzLzEiO3M6NToicm91dGUiO3M6MTY6ImFkbWluLmFsYXRzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772053760),
('aw6gYsAhaJc3udqi0hV9X3kpTMrvZTxKHzxKTKnr', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTFJjclhNUmV4aGZFZHJ4RmhUdTdITDFId0JIOFJTZEptZEROMUU0NiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3VzZXIvcGVtaW5qYW1hbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdXNlci9wZW1pbmphbWFuIjtzOjU6InJvdXRlIjtzOjIxOiJ1c2VyLnBlbWluamFtYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772051253),
('B11zddu6uoDU3lvjTPDZPwVEftgPlNvDSly3dTGd', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoickRWNmtWejJqbE5CUGV2YU1Qa0FXckdWOTlkb3lMQlFsakc1bDJ2TSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozOToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2thdGVnb3Jpcy8xIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9rYXRlZ29yaXMvMSI7czo1OiJyb3V0ZSI7czoyMDoiYWRtaW4ua2F0ZWdvcmlzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772054086),
('bmgyrnfY2DKC9o5dCXjTGPUyYzTMdwmhGZ4buVol', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMGRXTlZHUGljbHJyWVBBRmdkejg3RkZvWm9TeEZQRFZNQTRZMGlNcSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MDoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2FsYXRzLzEvZWRpdCI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQwOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vYWxhdHMvMS9lZGl0IjtzOjU6InJvdXRlIjtzOjE2OiJhZG1pbi5hbGF0cy5lZGl0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1772053838),
('bvqzPfWHLm1Fu5jAyPmokC33eoQijsIu1w4aIuXQ', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZWw2OFZKTXNERnBXUkxQNHphaEM1OEJIV1Q1Q3REVUxaRnVsTmp6bSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozOToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2thdGVnb3Jpcy8xIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9rYXRlZ29yaXMvMSI7czo1OiJyb3V0ZSI7czoyMDoiYWRtaW4ua2F0ZWdvcmlzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772054209),
('dQSIajnSDMjEmcNGrUM8kmVuc322wfSR7InrforI', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNG1Bb1NCV2V4RTMzM2N3Mm5KblNycnZVeGtzeFNaeVV0a2NQODVZbSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNDoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3VzZXIvYWxhdHMvMSI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM0OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdXNlci9hbGF0cy8xIjtzOjU6InJvdXRlIjtzOjE1OiJ1c2VyLmFsYXRzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772051563),
('DtFeGR1MJqNSiKpvcKkSCWOd3R28DcO3ckIHdYZF', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSlZQZlBxZGJqZ1NpWVpEZHpEMmFLSUw0TllIRHJnNVQxNkdMS0Z2TSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3VzZXIvcGVtaW5qYW1hbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdXNlci9wZW1pbmphbWFuIjtzOjU6InJvdXRlIjtzOjIxOiJ1c2VyLnBlbWluamFtYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772051785),
('FIP4iAedZTBYmGyLjYkhuUE2o9RKztVMToDn4DNc', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoieHp5SEhFcjFWclVRN1NLSHBWem5TY1hrc3JKaHExNFN2bXhtVmQ0VCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MDoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL3BlbmdlbWJhbGlhbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQwOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vcGVuZ2VtYmFsaWFuIjtzOjU6InJvdXRlIjtzOjI0OiJhZG1pbi5wZW5nZW1iYWxpYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772053208),
('i7B62uNoNm59opweeUw9Alnj2mDMGN1EDRNIAdxe', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVUp3UW9sc3I3TnJlNmZZaDVNRzhIQWF1UFdaSnNUTno4cU10czFEdCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0NjoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2xhcG9yYW4vcGVtaW5qYW1hbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQ2OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vbGFwb3Jhbi9wZW1pbmphbWFuIjtzOjU6InJvdXRlIjtzOjI0OiJhZG1pbi5sYXBvcmFuLnBlbWluamFtYW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772054507),
('IIj0HoKk0wOyKkq29ilRaLwJ2zCXXUPSinNHSF1N', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQWsyVFR5d0dibTFNeFNoM3NGdjMxRm9jUk1hb0dsT3JQZkZ6THpuTyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2thdGVnb3JpcyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4va2F0ZWdvcmlzIjtzOjU6InJvdXRlIjtzOjIxOiJhZG1pbi5rYXRlZ29yaXMuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772053933),
('jjWpUe3KIrnnPq7C7JkICvbxxtA8Vcz6D84YeCx8', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRllIemREVW9xMTlYWkh1bkhQaUdVVVpwQ0ZpZW1uZ1J0M2VPUXg0byI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3VzZXIvcGVtaW5qYW1hbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdXNlci9wZW1pbmphbWFuIjtzOjU6InJvdXRlIjtzOjIxOiJ1c2VyLnBlbWluamFtYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772051439),
('K7SFirkWqqqjzLV7EINbaM0HEeT78e5hNtpJTeuU', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWUlkWjFHdmhBcWVjekNrQlkyQnhvT29lRmlSSW95eGlDdXM0OXQwaSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MDoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL3BlbmdlbWJhbGlhbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQwOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vcGVuZ2VtYmFsaWFuIjtzOjU6InJvdXRlIjtzOjI0OiJhZG1pbi5wZW5nZW1iYWxpYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772053382),
('orX7janDeryY9AHkq6YpFc7kl5tV0vVsQh6mJP50', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWE5qVmw4eGZsVlJWY3BuaFJhaUtmZ1dSbGczeVlrZVZvQnE1c1Z0bCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3VzZXIvcGVtaW5qYW1hbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdXNlci9wZW1pbmphbWFuIjtzOjU6InJvdXRlIjtzOjIxOiJ1c2VyLnBlbWluamFtYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772049554),
('oUGziJE3lcqykeTIhTEGlrRvVwQZs9o0nE6dVh6S', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZzRyZG5PTTdJUzBscGdnWFVlUURXN2xWclN4bWN2eTcwUGZmcXFsMyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MjoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL3BlbmdlbWJhbGlhbi80Ijt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9wZW5nZW1iYWxpYW4vNCI7czo1OiJyb3V0ZSI7czoyMzoiYWRtaW4ucGVuZ2VtYmFsaWFuLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772053539),
('P5voktclxbIFKvNu56hb9qwxisQn4QxOdrMvblOo', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiV1BFVjh4MzlodHRQRG1NZWJVUk5MT3daOGwwbE9qM3EyWGVTMWZpciI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo1NDoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2FsYXRzL2NyZWF0ZT9rYXRlZ29yaV9pZD0xIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9hbGF0cy9jcmVhdGU/a2F0ZWdvcmlfaWQ9MSI7czo1OiJyb3V0ZSI7czoxODoiYWRtaW4uYWxhdHMuY3JlYXRlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1772054136),
('PxclGnJ1KpyWEVHg6zaFiWUK7LTnJj4GNRYX78gG', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidERJRURTMFRXUDM0Q01zYjhvRERZOXNkcmEwbmhXSzNQV3dmamRpNCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6MTU6ImFkbWluLmRhc2hib2FyZCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1772054545),
('qLeVgOcTDQ1aZ508eAlztM8Chbp9tWrkQbhpJCPA', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNVNPYklLcHA5a0N4cE93ZmR5Z2FMNHdBT2RkMjlWRmJyTGVUYjR1ViI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3VzZXIvcGVtaW5qYW1hbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdXNlci9wZW1pbmphbWFuIjtzOjU6InJvdXRlIjtzOjIxOiJ1c2VyLnBlbWluamFtYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772049275),
('sH4HJg6af6tThXueF3xRafLqIKQM9PpVrcLM7uPp', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMHllSzhuZTZ3NFlRdzk5QlQ2cXdlRGE1SW9OVnpQZWs5UjZPeGl2dSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3VzZXIvcGVtaW5qYW1hbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdXNlci9wZW1pbmphbWFuIjtzOjU6InJvdXRlIjtzOjIxOiJ1c2VyLnBlbWluamFtYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772052231),
('u4cXiSGohKUv4NvFay4NRN78PNtbdMIqkrT27IqO', NULL, '127.0.0.1', 'curl/8.16.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFpJNE9FRFNrSzhaenFCTnlDVXEzUG14aWpKWnRZbng5OHVXd1p5VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1772049285),
('urQ78Eo7LzWWYnHwxkaf0QSWMkIgeECY7WQZHd3Y', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoianFrMmJEbVo5TENaUTNRWGw4YUlvWXNTemV6UUVud280a21QUlJuaSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0OToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL3BlbmdlbWJhbGlhbi9jcmVhdGUvMSI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQ5OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vcGVuZ2VtYmFsaWFuL2NyZWF0ZS8xIjtzOjU6InJvdXRlIjtzOjI1OiJhZG1pbi5wZW5nZW1iYWxpYW4uY3JlYXRlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1772053130),
('x0jzZX6M6LkuUoB6aE0q2UvJtOAe47ctn6UVFyIE', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQmpQRGNyYXIyeXgwWVlOMXJncDFTTUlBVzVqbnRza1VicENoRTd0TCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3VzZXIvcGVtaW5qYW1hbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdXNlci9wZW1pbmphbWFuIjtzOjU6InJvdXRlIjtzOjIxOiJ1c2VyLnBlbWluamFtYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772051062),
('xnl7yFLnutAVAXIJ7vPF4pzZOZ6IKsKVcShG31XY', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVVlSeEtxR0ZtOWNld0cwT0Z4WkZLWlBUd0JzZnBZOE82Y0lsQ0lzUCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozMzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2FsYXRzIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9hbGF0cyI7czo1OiJyb3V0ZSI7czoxNzoiYWRtaW4uYWxhdHMuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772053710),
('xSnlJFM7JEPnRXW2QkljN5lQtAjeXyOPgebYBHaH', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiM1FVTHZJUDBLS1dVWU5PRjZybVF5b0tmM3o5ODFYVzBSeVpXWUo3RiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2xhcG9yYW4iO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czozNToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2xhcG9yYW4iO3M6NToicm91dGUiO3M6MTk6ImFkbWluLmxhcG9yYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772054384),
('XTKyMvSn7KSuKGcs6qLvlSZSq5CoLQaSbnr56qwa', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoicnRvOGtYSzJJS05DRzZ2TUE1YXpycHAwc3dWMjJxRWlhaU5waTN6NSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0NjoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2xhcG9yYW4vcGVtaW5qYW1hbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQ2OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vbGFwb3Jhbi9wZW1pbmphbWFuIjtzOjU6InJvdXRlIjtzOjI0OiJhZG1pbi5sYXBvcmFuLnBlbWluamFtYW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772054449),
('YdX5rb4NDIq7Ea2mcjqHHVQPin0b57Lk7ztciacZ', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWVBpRlB3R0ZuTklvTFVqQXkxN3NweU9oOWVnQ1JLeEpwNHNTSnYybSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MDoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL3BlbmdlbWJhbGlhbiI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQwOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vcGVuZ2VtYmFsaWFuIjtzOjU6InJvdXRlIjtzOjI0OiJhZG1pbi5wZW5nZW1iYWxpYW4uaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772053458),
('ZxdwC7yC7gQ5TovoQoQl9fbJf1t7wB0pT5q7LYA5', NULL, '127.0.0.1', 'curl/8.16.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNTlKaDd5RVd1aWdybEM5NE9PR3ZuWk5zcnBIWEVMQmQwQzQ2bE55ZSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0OToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL3BlbmdlbWJhbGlhbi9jcmVhdGUvMSI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQ5OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vcGVuZ2VtYmFsaWFuL2NyZWF0ZS8xIjtzOjU6InJvdXRlIjtzOjI1OiJhZG1pbi5wZW5nZW1iYWxpYW4uY3JlYXRlIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1772053037);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@admin.com', NULL, '$2y$12$tx4Sd0o5Jqm70pxQxGLTO.FWrB/95o5FT8t56qkvgVjbVfN8JEFRu', 'admin', 'jyh9JZA2ltvbvKLj0wRacrfCJ3rgR2k3mngDVUoxNWTlw65SloxmRBXtkoin', '2026-02-25 12:34:23', '2026-02-25 12:34:23'),
(2, 'Super Admin', 'super@admin.com', NULL, '$2y$12$a28U/836lNKyXQnd5sJLhuThW3adZhPP33ufQTHwYv3cd4QoyhbJu', 'admin', NULL, '2026-02-25 12:34:23', '2026-02-25 12:34:23'),
(3, 'User Test', 'user@user.com', NULL, '$2y$12$uz0dEkEsQ4TaGkaBqLK2A.y5Cu2CXLaNVRFvgnMBFBvyd1uWnhti.', 'user', NULL, '2026-02-25 12:34:24', '2026-02-25 12:34:24'),
(4, 'John Doe', 'john@user.com', NULL, '$2y$12$2f5sLfPZ03eYXeuwFxB77u4bwa.BgV6on9U3sHGN4mqYy301/ireC', 'user', NULL, '2026-02-25 12:34:25', '2026-02-25 12:34:25'),
(5, 'Jane Smith', 'jane@user.com', NULL, '$2y$12$m5YOtU7qkkP.eRGbRIxyau0iuEVhbRH8aMmwChVJdIi.B3Iva0L3e', 'user', NULL, '2026-02-25 12:34:25', '2026-02-25 12:34:25'),
(6, 'Budi Santoso', 'budi@user.com', NULL, '$2y$12$A1M3xJ.Q4pYODXDaba.nvuYWA3/bRY66KGePHuEtmwh0jDeuhNmSm', 'user', NULL, '2026-02-25 12:34:26', '2026-02-25 12:34:26'),
(7, 'Siti Nurhaliza', 'siti@user.com', NULL, '$2y$12$GzJhNs7tSb4kjeFyYxVJLu5jI9qMijJA76fhgr5lijrudbsAU0LUq', 'user', NULL, '2026-02-25 12:34:26', '2026-02-25 12:34:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alats`
--
ALTER TABLE `alats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `alats_kategori_id_foreign` (`kategori_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_activities`
--
ALTER TABLE `log_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `log_activities_user_id_foreign` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `peminjamen`
--
ALTER TABLE `peminjamen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `peminjamen_user_id_foreign` (`user_id`),
  ADD KEY `peminjamen_alat_id_foreign` (`alat_id`);

--
-- Indexes for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengembalian_peminjaman_id_foreign` (`peminjaman_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `alats`
--
ALTER TABLE `alats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `log_activities`
--
ALTER TABLE `log_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=97;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `peminjamen`
--
ALTER TABLE `peminjamen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pengembalian`
--
ALTER TABLE `pengembalian`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `alats`
--
ALTER TABLE `alats`
  ADD CONSTRAINT `alats_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategoris` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `log_activities`
--
ALTER TABLE `log_activities`
  ADD CONSTRAINT `log_activities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `peminjamen`
--
ALTER TABLE `peminjamen`
  ADD CONSTRAINT `peminjamen_alat_id_foreign` FOREIGN KEY (`alat_id`) REFERENCES `alats` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `peminjamen_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD CONSTRAINT `pengembalian_peminjaman_id_foreign` FOREIGN KEY (`peminjaman_id`) REFERENCES `peminjamen` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
