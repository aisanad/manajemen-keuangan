-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 12 Jul 2025 pada 01.04
-- Versi server: 8.0.30
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `candycraft`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `category_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `category_name`, `created_at`, `updated_at`) VALUES
(1, 'Bunga Segar', NULL, NULL),
(2, 'Bunga Kering', NULL, NULL),
(3, 'Tanaman Hias', NULL, NULL),
(4, 'Aksesori Bunga', NULL, NULL),
(5, 'Pupuk dan Nutrisi', NULL, NULL),
(6, 'Bunga Kertas', '2024-10-21 16:50:45', '2024-10-21 16:50:45');

-- --------------------------------------------------------

--
-- Struktur dari tabel `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint UNSIGNED NOT NULL,
  `expense_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `date` timestamp NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_type_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `expenses`
--

INSERT INTO `expenses` (`id`, `expense_name`, `amount`, `note`, `date`, `user_id`, `created_at`, `updated_at`, `payment_type_id`) VALUES
(1, 'Pembelian Bunga', 50000.00, NULL, '2024-12-09 23:26:00', 1, NULL, '2024-12-09 16:26:17', 2),
(2, 'Biaya Transportasi', 30000.00, NULL, '2024-10-18 23:08:43', 2, NULL, NULL, 1),
(3, 'Pembayaran Sewa Toko', 100000.00, NULL, '2024-10-17 23:08:43', 1, NULL, NULL, 1),
(4, 'Pembelian Peralatan', 75000.00, NULL, '2024-10-25 15:26:00', 1, NULL, '2024-12-05 08:26:33', 2),
(5, 'Pemasaran', 45000.00, NULL, '2024-10-15 23:08:43', 2, NULL, NULL, 2),
(6, 'Pembelian Banner Ukuran Sedang', 120000.00, NULL, '2024-10-20 22:29:00', 1, '2024-10-20 15:29:49', '2024-10-20 15:29:49', 2),
(8, 'Pembelian Ex Banner', 120000.00, NULL, '2024-12-05 15:13:00', 1, '2024-12-05 08:13:04', '2024-12-05 08:13:04', 1),
(10, 'Kertas Nota', 50000.00, 'jika di perlukan , akan melakukan pembelian lagi dalam waktu dekat', '2025-02-25 04:43:00', 1, '2025-02-24 21:44:26', '2025-02-24 21:44:26', 1),
(11, 'Pembelian Peralatan', 12000.00, 'opsi tambahan', '2025-07-09 03:03:00', 1, '2025-07-08 20:02:41', '2025-07-08 20:03:18', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `guest_orders`
--

CREATE TABLE `guest_orders` (
  `id` bigint UNSIGNED NOT NULL,
  `order_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_payment_complete` tinyint(1) NOT NULL DEFAULT '0',
  `is_processing_complete` tinyint(1) NOT NULL DEFAULT '0',
  `partner_id` bigint UNSIGNED DEFAULT NULL,
  `payment_methods_id` bigint UNSIGNED DEFAULT NULL,
  `sale_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `guest_orders`
--

INSERT INTO `guest_orders` (`id`, `order_number`, `status`, `created_at`, `updated_at`, `is_payment_complete`, `is_processing_complete`, `partner_id`, `payment_methods_id`, `sale_id`) VALUES
(2, 'ORD674FC8AB59F27', 'pending', '2024-12-03 20:12:43', '2024-12-22 17:19:20', 1, 0, 1, 10, NULL),
(9, 'ORD674FCB2FD5A1C', 'pending', '2024-12-03 20:23:27', '2024-12-22 17:19:25', 0, 0, 3, 11, NULL),
(11, 'ORD67505ED3927AB', 'completed', '2024-12-04 06:53:23', '2024-12-22 17:19:32', 1, 1, 1, 11, NULL),
(12, 'ORD6750640AB146D', 'completed', '2024-12-04 07:15:38', '2024-12-22 17:19:37', 1, 1, 3, 10, NULL),
(13, 'ORD675072F5C7636', 'completed', '2024-12-04 08:19:17', '2024-12-22 17:19:45', 1, 1, 1, 11, NULL),
(14, 'ORD67510DA8D367E', 'pending', '2024-12-04 19:19:20', '2024-12-22 17:19:07', 0, 0, 1, 12, NULL),
(15, 'ORD67511CD927D42', 'completed', '2024-12-04 20:24:09', '2024-12-22 17:17:55', 1, 1, 3, 10, NULL),
(16, 'ORD675A1AB43CC47', 'completed', '2024-12-11 16:05:24', '2024-12-22 17:17:51', 1, 1, 1, 10, NULL),
(17, 'ORD676750F1BE86F', 'pending', '2024-12-21 16:36:17', '2024-12-22 17:17:41', 0, 0, 1, 10, NULL),
(18, 'ORD676751539FC4D', 'pending', '2024-12-21 16:37:55', '2024-12-22 17:17:29', 0, 0, 3, 9, NULL),
(19, 'ORD6768C85373D52', 'completed', '2024-12-22 19:17:55', '2024-12-22 23:05:35', 1, 1, 4, 13, NULL),
(20, 'ORD6769003A2D2D6', 'pending', '2024-12-22 23:16:26', '2025-02-25 15:56:43', 1, 0, 5, 10, 13),
(29, 'ORD67AC938D66833', 'pending', '2025-02-12 05:26:53', '2025-02-24 18:08:25', 0, 0, NULL, NULL, 12),
(30, 'ORD67BD4FC2BEA8A', 'pending', '2025-02-24 22:06:10', '2025-02-24 22:06:10', 0, 0, NULL, NULL, NULL),
(31, 'ORD67C01D3E47C3D', 'pending', '2025-02-27 01:07:26', '2025-02-27 01:08:33', 0, 0, 9, NULL, NULL),
(32, 'ORD67C01ECFB580A', 'pending', '2025-02-27 01:14:07', '2025-02-27 01:16:07', 1, 0, 10, 9, 14),
(33, 'ORD686DDCF86BA6C', 'completed', '2025-07-08 20:07:36', '2025-07-08 20:11:42', 1, 1, 5, NULL, 15);

-- --------------------------------------------------------

--
-- Struktur dari tabel `guest_order_partner`
--

CREATE TABLE `guest_order_partner` (
  `id` bigint UNSIGNED NOT NULL,
  `guest_order_id` bigint UNSIGNED NOT NULL,
  `partner_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_methods_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `guest_order_partner`
--

INSERT INTO `guest_order_partner` (`id`, `guest_order_id`, `partner_id`, `created_at`, `updated_at`, `payment_methods_id`) VALUES
(1, 2, 1, NULL, NULL, 10);

-- --------------------------------------------------------

--
-- Struktur dari tabel `guest_order_product`
--

CREATE TABLE `guest_order_product` (
  `id` bigint UNSIGNED NOT NULL,
  `guest_order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `guest_order_product`
--

INSERT INTO `guest_order_product` (`id`, `guest_order_id`, `product_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(19, 9, 1, 1, 50000.00, '2024-12-03 20:23:27', '2024-12-03 20:55:33'),
(25, 2, 1, 1, 50000.00, '2024-12-03 20:54:18', '2024-12-03 20:55:03'),
(27, 2, 3, 1, 60000.00, '2024-12-03 20:54:38', '2024-12-03 20:55:03'),
(31, 9, 2, 1, 45000.00, '2024-12-03 20:55:33', '2024-12-03 20:55:33'),
(32, 9, 3, 1, 60000.00, '2024-12-03 20:55:33', '2024-12-03 20:55:33'),
(33, 9, 4, 1, 30000.00, '2024-12-03 20:55:33', '2024-12-03 20:55:33'),
(34, 9, 6, 1, 100000.00, '2024-12-03 20:55:33', '2024-12-03 20:55:33'),
(35, 9, 5, 1, 25000.00, '2024-12-03 20:55:33', '2024-12-03 20:55:33'),
(37, 11, 1, 1, 50000.00, '2024-12-04 06:53:23', '2024-12-04 06:53:23'),
(39, 12, 2, 1, 45000.00, '2024-12-04 07:15:38', '2024-12-04 08:18:05'),
(40, 12, 3, 1, 60000.00, '2024-12-04 07:15:38', '2024-12-04 08:18:05'),
(41, 13, 1, 2, 50000.00, '2024-12-04 08:19:17', '2024-12-04 08:19:17'),
(42, 14, 1, 1, 50000.00, '2024-12-04 19:19:20', '2024-12-04 19:19:20'),
(43, 14, 2, 1, 45000.00, '2024-12-04 19:19:20', '2024-12-04 19:19:20'),
(44, 15, 1, 1, 50000.00, '2024-12-04 20:24:09', '2024-12-04 20:24:09'),
(45, 15, 2, 2, 45000.00, '2024-12-04 20:24:09', '2024-12-04 20:24:09'),
(46, 16, 1, 2, 50000.00, '2024-12-11 16:05:24', '2024-12-11 16:05:24'),
(47, 16, 2, 2, 45000.00, '2024-12-11 16:05:24', '2024-12-11 16:05:24'),
(48, 16, 3, 2, 60000.00, '2024-12-11 16:05:24', '2024-12-11 16:05:24'),
(49, 17, 1, 2, 50000.00, '2024-12-21 16:36:17', '2024-12-21 16:36:17'),
(50, 17, 2, 2, 45000.00, '2024-12-21 16:36:17', '2024-12-21 16:36:17'),
(51, 18, 1, 2, 50000.00, '2024-12-21 16:37:55', '2024-12-21 16:37:55'),
(52, 18, 2, 2, 45000.00, '2024-12-21 16:37:55', '2024-12-21 16:37:55'),
(53, 18, 3, 2, 60000.00, '2024-12-21 16:37:55', '2024-12-21 16:37:55'),
(54, 18, 4, 2, 30000.00, '2024-12-21 16:37:55', '2024-12-21 16:37:55'),
(55, 18, 6, 2, 100000.00, '2024-12-21 16:37:55', '2024-12-21 16:37:55'),
(56, 19, 1, 2, 50000.00, '2024-12-22 19:17:55', '2024-12-22 19:17:55'),
(57, 19, 2, 2, 45000.00, '2024-12-22 19:17:55', '2024-12-22 19:17:55'),
(58, 19, 3, 2, 60000.00, '2024-12-22 19:17:55', '2024-12-22 19:17:55'),
(59, 19, 4, 2, 30000.00, '2024-12-22 19:17:55', '2024-12-22 19:17:55'),
(60, 19, 6, 1, 100000.00, '2024-12-22 19:17:55', '2024-12-22 19:17:55'),
(61, 20, 1, 2, 50000.00, '2024-12-22 23:16:26', '2024-12-22 23:16:26'),
(62, 20, 3, 1, 60000.00, '2024-12-22 23:16:26', '2024-12-22 23:16:26'),
(69, 29, 3, 1, 60000.00, '2025-02-12 05:26:53', '2025-02-12 05:26:53'),
(70, 30, 1, 1, 50000.00, '2025-02-24 22:06:10', '2025-02-24 22:06:10'),
(71, 31, 1, 1, 50000.00, '2025-02-27 01:07:26', '2025-02-27 01:07:26'),
(72, 31, 2, 1, 45000.00, '2025-02-27 01:07:26', '2025-02-27 01:07:26'),
(73, 32, 9, 2, 85000.00, '2025-02-27 01:14:07', '2025-02-27 01:14:07'),
(74, 33, 1, 1, 50000.00, '2025-07-08 20:07:36', '2025-07-08 20:07:36'),
(75, 33, 2, 1, 45000.00, '2025-07-08 20:07:36', '2025-07-08 20:07:36'),
(76, 33, 3, 1, 60000.00, '2025-07-08 20:07:36', '2025-07-08 20:07:36');

-- --------------------------------------------------------

--
-- Struktur dari tabel `inventories`
--

CREATE TABLE `inventories` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity_change` int NOT NULL,
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('operasional','non-operasional') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'operasional',
  `date` timestamp NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `inventories`
--

INSERT INTO `inventories` (`id`, `product_id`, `quantity_change`, `reason`, `type`, `date`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, 5, 'Stok baru', 'operasional', '2024-10-19 23:07:00', 2, NULL, '2024-12-04 19:21:00'),
(2, 2, -10, 'Penjualan', 'operasional', '2024-10-19 23:07:00', 2, NULL, '2024-12-03 15:35:49'),
(3, 3, 15, 'Stok baru', 'operasional', '2024-10-19 23:07:52', 2, NULL, NULL),
(4, 4, -3, 'Penjualan', 'operasional', '2024-10-19 23:07:00', 1, NULL, '2024-10-20 17:58:30'),
(5, 5, 20, 'Restock', 'operasional', '2024-10-19 23:07:00', 1, NULL, '2024-12-09 19:04:33'),
(6, 1, 20, 'stok baru', 'operasional', '2024-12-05 02:22:00', 2, '2024-12-04 19:22:11', '2024-12-04 19:22:11'),
(7, 1, 10, 'Stok baru', 'operasional', '2024-12-05 03:22:00', 2, '2024-12-04 20:22:08', '2024-12-04 20:22:08'),
(8, 1, 2, 'Stok baru', 'operasional', '2024-12-16 00:49:00', 1, '2024-12-15 17:50:05', '2024-12-15 17:50:05'),
(9, 8, 20, 'Stok baru', 'operasional', '2024-12-23 02:37:00', 1, '2024-12-22 19:37:57', '2024-12-22 19:37:57'),
(10, 1, 10, 'Stok baru', 'operasional', '2024-12-23 06:19:00', 1, '2024-12-22 23:20:00', '2024-12-22 23:20:00'),
(11, 9, 10, 'Stok baru', 'operasional', '2025-02-27 08:12:00', 1, '2025-02-27 01:12:35', '2025-02-27 01:12:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_10_19_222141_create_sales_table', 1),
(6, '2024_10_19_222621_create_categories_table', 1),
(7, '2024_10_19_222643_create_expenses_table', 1),
(8, '2024_10_19_222659_create_reports_table', 1),
(9, '2024_10_19_222713_create_report_details_table', 1),
(10, '2024_10_19_223557_create_products_table', 1),
(11, '2024_10_19_223732_create_sales_details_table', 1),
(12, '2024_10_19_223850_create_inventories_table', 1),
(13, '2024_10_22_011258_add_fields_to_reports_table', 2),
(14, '2024_11_04_224543_add_report_type_to_reports_table', 3),
(15, '2024_11_04_230527_create_weekly_reports_table', 4),
(16, '2024_11_06_224945_remove_payment_method_from_sales_table', 5),
(17, '2024_11_06_225210_create_payment_methods_table', 6),
(18, '2024_11_06_230943_add_payment_method_id_to_sales_table', 7),
(19, '2024_12_03_230257_create_guest_orders_table', 8),
(20, '2024_12_05_074740_create_partners_table', 9),
(21, '2024_12_05_101939_create_payment_types_table', 10),
(22, '2024_12_05_104547_remove_payment_type_id_from_expenses', 11),
(23, '2024_12_05_105442_remove_payment_type_id_from_expenses', 12),
(24, '2024_12_05_154337_add_type_to_payment_methods_table', 13),
(25, '2024_12_10_014743_add_type_to_inventories_table', 14),
(26, '2024_12_11_222333_add_payment_and_processing_columns_to_guest_orders_table', 15),
(27, '2024_12_11_233218_add_purchase_price_and_unit_and_image_to_products_table', 16),
(28, '2024_12_20_010804_add_partner_id_to_guest_orders_table', 17),
(29, '2024_12_20_011121_create_guest_order_partner_table', 18),
(30, '2024_12_20_081040_add_payment_method_to_guest_order_partner_table', 19),
(31, '2024_12_20_084725_add_payment_method_to_guest_order_partner_table', 20),
(32, '2024_12_20_093330_remove_payment_methods_id_from_guest_order_partner', 21),
(33, '2024_12_20_094348_add_payment_methods_id_to_guest_order_partner', 22),
(34, '2024_12_23_001429_add_payment_methods_id_to_guest_orders_table', 23),
(35, '2025_02_24_232458_add_sale_id_to_guest_orders', 24),
(36, '2025_02_25_042939_add_note_to_expenses', 25);

-- --------------------------------------------------------

--
-- Struktur dari tabel `partners`
--

CREATE TABLE `partners` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('customer','supplier') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `partners`
--

INSERT INTO `partners` (`id`, `name`, `phone`, `type`, `created_at`, `updated_at`) VALUES
(1, 'Tomi A', '081234567890', 'customer', '2024-12-05 00:52:24', '2024-12-05 00:52:24'),
(2, 'Supplier X', '081234567891', 'supplier', '2024-12-05 00:52:24', '2024-12-05 00:52:24'),
(3, 'Agus setiawan', '085163038258', 'customer', '2024-12-05 01:22:10', '2024-12-05 01:25:50'),
(4, 'Adi', '081234567810', 'customer', '2024-12-22 19:18:26', '2024-12-22 19:18:26'),
(5, 'Shofita', '0887575858', 'customer', '2024-12-22 23:08:08', '2024-12-22 23:08:08'),
(6, 'Zhidan Fahrus', '6282240449898', 'customer', '2024-12-28 16:17:36', '2024-12-28 16:19:42'),
(8, 'Sega', '085163038456', 'customer', '2024-12-28 16:21:13', '2024-12-28 16:22:29'),
(9, 'Agus', '6282240449894', 'customer', '2025-02-27 01:07:55', '2025-02-27 01:07:55'),
(10, 'salim', '081234567810', 'customer', '2025-02-27 01:09:28', '2025-02-27 01:09:28');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` bigint UNSIGNED NOT NULL,
  `method_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `method_name`, `type`, `created_at`, `updated_at`) VALUES
(9, 'Tunai', 'DP 50%', '2024-12-05 08:52:52', '2024-12-08 17:42:50'),
(10, 'Non-Tunai', 'Transfer', '2024-12-05 08:52:52', '2024-12-05 08:52:52'),
(11, 'Tunai 1', 'Full', '2024-12-20 00:45:02', '2024-12-20 00:45:02'),
(12, 'Non-Tunai 2', 'QRIS', '2024-12-20 00:45:29', '2024-12-20 00:45:29'),
(13, 'Tunai 3', 'Qris 50%', '2024-12-05 06:03:35', '2024-12-05 06:03:51'),
(14, 'qris', 'QRIS', '2025-07-08 20:03:37', '2025-07-08 20:03:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `payment_types`
--

CREATE TABLE `payment_types` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `payment_types`
--

INSERT INTO `payment_types` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Tunai', NULL, NULL),
(2, 'Non Tunai', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `purchase_price` decimal(10,2) NOT NULL,
  `stock` int NOT NULL,
  `unit` enum('pcs','set','box','tangkai') COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `product_name`, `category_id`, `price`, `purchase_price`, `stock`, `unit`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Mawar Merah', 1, 50000.00, 30000.00, 111, 'tangkai', 'Bunga mawar merah segar', 'products/h872zXADza8nOWfSBPvjpKyupnxmAmNOANRYBPEF.jpg', NULL, '2025-07-08 20:07:36'),
(2, 'Mawar Putih', 1, 45000.00, 35000.00, 149, 'tangkai', 'Bunga mawar putih segar', 'products/ul70EMRuu8f1JMDSgaansrHXuCYtY8OP1QXTG2KU.jpg', NULL, '2025-07-08 20:07:36'),
(3, 'Bunga Matahari', 1, 60000.00, 50000.00, 49, 'set', 'Bunga matahari cerah', 'products/UuIqovzElTIsZkQmOks3vZDzQ03s7tVdiYFguVA6.jpg', NULL, '2025-07-08 20:07:36'),
(4, 'Tanaman Lidah Mertua', 3, 30000.00, 0.00, 46, 'pcs', 'Tanaman hias lidah mertua', 'products/HxTcX7UL9VQbwTl086YIx0GmqkpmySaEYeaDwbzk.jpg', NULL, '2024-12-22 19:34:56'),
(5, 'Pupuk Organik', 5, 25000.00, 0.00, 118, 'pcs', 'Pupuk organik untuk semua jenis tanaman', 'products/pCLvM1QNOBzrOlAXey8BjvjnYBmqI7X5oHiyNq96.jpg', NULL, '2025-07-08 20:01:06'),
(6, 'Lidah Buaya', 3, 100000.00, 0.00, 17, 'pcs', 'tanaman yang memiliki nama lain , yaitu aloevera', NULL, '2024-10-21 16:00:34', '2024-12-22 19:17:55'),
(7, 'Mawar Merah Berduri', 6, 20000.00, 15000.00, 48, 'tangkai', 'ini cocok untuk acara hantaran , pernikahan ataupun event formal apapun', 'products/HYae2yHniGmfsl2Rik9aP4NCGyzrp9e7Zmkax26n.jpg', '2024-12-15 17:14:36', '2025-02-05 06:48:43'),
(8, 'Mawar', 6, 35000.00, 25000.00, 40, 'tangkai', 'ini bunga mawar', 'products/ubbHFeiGwoIaGGiynpEbwEviAGBjY9VMV2YxTY3Z.jpg', '2024-12-22 19:36:55', '2024-12-22 19:37:57'),
(9, 'Bunga lily', 1, 85000.00, 50000.00, 18, 'tangkai', 'bunga lily warna putih', 'products/T87A1j18M8lSog68gc4IOmKIOCUY3tbckuJnZslU.jpg', '2025-02-27 01:11:44', '2025-02-27 01:14:07');

-- --------------------------------------------------------

--
-- Struktur dari tabel `reports`
--

CREATE TABLE `reports` (
  `id` bigint UNSIGNED NOT NULL,
  `report_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `report_date` timestamp NOT NULL,
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('draft','diterbitkan','arsip') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `user_id` bigint UNSIGNED NOT NULL,
  `report_type` enum('weekly','monthly') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `reports`
--

INSERT INTO `reports` (`id`, `report_name`, `report_date`, `note`, `status`, `user_id`, `report_type`, `created_at`, `updated_at`) VALUES
(6, 'Laporan Bulan Januari', '2024-10-19 23:09:39', 'bagus', 'draft', 1, 'weekly', NULL, NULL),
(7, 'Laporan Bulan Februari', '2024-09-19 23:09:39', 'keren', 'draft', 2, 'weekly', NULL, NULL),
(8, 'Laporan Bulan Maret', '2024-08-20 23:09:39', 'idola', 'draft', 1, 'weekly', NULL, NULL),
(9, 'Laporan Bulan April', '2024-07-21 23:09:39', 'melonjak', 'draft', 1, 'weekly', NULL, NULL),
(10, 'Laporan Bulan Mei', '2024-05-22 01:33:00', '\"Laporan ini mencakup total penjualan dan pengeluaran untuk bulan Mei 2024. Penjualan mengalami kenaikan 15% dibandingkan bulan April, terutama pada produk baru yang diluncurkan.\"', 'arsip', 2, 'weekly', '2024-12-28 22:08:45', '2024-10-21 18:33:45'),
(11, 'Laporan Bulan Juni', '2024-10-20 23:01:00', 'ini juga', 'draft', 1, 'weekly', '2024-10-20 16:01:43', '2024-10-20 16:01:43'),
(13, 'Laporan Bulan Oktober', '2024-10-22 01:35:00', 'aman', 'diterbitkan', 1, 'weekly', '2024-10-21 18:34:54', '2024-10-21 18:35:16'),
(15, 'Laporan Bulan Oktober', '2024-10-23 22:22:00', '\"Laporan ini mencakup total penjualan dan pengeluaran untuk bulan Mei 2024. Penjualan mengalami kenaikan 15% dibandingkan bulan April, terutama pada produk baru yang diluncurkan.\"', 'arsip', 2, 'weekly', '2024-11-04 15:22:23', '2024-11-04 20:15:16'),
(16, 'Laporan Bulan November', '2024-11-04 22:54:00', '\"Laporan ini mencakup total penjualan dan pengeluaran untuk bulan November 2024. Penjualan mengalami kenaikan 10% dibandingkan bulan Oktober, terutama pada produk baru yang diluncurkan.\"', 'diterbitkan', 2, 'weekly', '2024-11-04 15:54:15', '2024-11-04 15:54:38'),
(25, 'Laporan Bulan November', '2024-11-09 23:46:00', '\"Laporan ini mencakup total penjualan dan pengeluaran untuk bulan Mei 2024. Penjualan mengalami kenaikan 15% dibandingkan bulan April, terutama pada produk baru yang diluncurkan.\"', 'diterbitkan', 2, 'weekly', '2024-11-04 16:54:53', '2024-11-04 16:54:53'),
(27, 'Laporan Bulan November', '2024-11-17 23:58:00', '\"Laporan ini mencakup total penjualan dan pengeluaran untuk bulan Mei 2024. Penjualan mengalami kenaikan 15% dibandingkan bulan April, terutama pada produk baru yang diluncurkan.\"', 'diterbitkan', 2, 'weekly', '2024-11-04 16:58:55', '2024-11-04 16:58:55'),
(28, 'Laporan Bulan November', '2024-11-24 00:54:00', '\"Laporan ini mencakup total penjualan dan pengeluaran untuk bulan Mei 2024. Penjualan mengalami kenaikan 15% dibandingkan bulan April, terutama pada produk baru yang diluncurkan.\"', 'diterbitkan', 2, 'weekly', '2024-11-04 17:54:47', '2024-11-04 18:39:16'),
(34, 'Laporan Bulan Desember', '2024-12-01 02:28:00', 'minggu ke 1 sampai minggu ke 4', 'diterbitkan', 2, 'weekly', '2024-11-04 19:28:46', '2024-11-04 20:08:55'),
(35, 'Laporan Bulan Januari 2025', '2025-01-01 00:53:00', 'baru dong', 'draft', 2, 'weekly', '2024-11-05 17:54:22', '2024-12-29 05:41:46'),
(36, 'Laporan Bulan Januari 2025', '2024-12-31 22:26:00', '\"Laporan ini mencakup total penjualan dan pengeluaran untuk bulan Mei 2024. Penjualan mengalami kenaikan 15% dibandingkan bulan April, terutama pada produk baru yang diluncurkan.\"', 'draft', 2, 'weekly', '2024-11-06 15:27:09', '2024-11-06 15:27:09'),
(37, 'Laporan Bulan Februari 2025', '2025-02-27 08:20:00', 'laporan februari 2025', 'diterbitkan', 1, 'weekly', '2025-02-27 01:22:16', '2025-02-27 01:22:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `report_details`
--

CREATE TABLE `report_details` (
  `id` bigint UNSIGNED NOT NULL,
  `report_id` bigint UNSIGNED NOT NULL,
  `total_sales` decimal(10,2) NOT NULL,
  `total_expenses` decimal(10,2) NOT NULL,
  `period_start` timestamp NOT NULL,
  `period_end` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `report_details`
--

INSERT INTO `report_details` (`id`, `report_id`, `total_sales`, `total_expenses`, `period_start`, `period_end`, `created_at`, `updated_at`) VALUES
(31, 6, 1000000.00, 350000.00, '2024-09-19 23:22:00', '2024-10-19 23:22:00', NULL, '2024-10-22 05:12:14'),
(32, 7, 800000.00, 250000.00, '2024-08-20 23:22:46', '2024-09-19 23:22:46', NULL, NULL),
(33, 8, 900000.00, 400000.00, '2024-07-21 23:22:46', '2024-08-20 23:22:46', NULL, NULL),
(34, 9, 1100000.00, 350000.00, '2024-06-21 23:22:46', '2024-07-21 23:22:46', NULL, NULL),
(35, 10, 950000.00, 300000.00, '2024-05-22 23:22:46', '2024-06-21 23:22:46', NULL, NULL),
(36, 13, 11000000.00, 2000000.00, '2024-10-01 07:35:00', '2024-10-31 07:35:00', '2024-10-22 00:35:21', '2024-10-22 00:35:21'),
(37, 15, 12000000.00, 200000.00, '2024-10-23 22:23:00', '2024-10-30 22:23:00', '2024-11-04 15:24:05', '2024-11-04 15:24:05');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sales`
--

CREATE TABLE `sales` (
  `id` bigint UNSIGNED NOT NULL,
  `date` timestamp NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_method_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sales`
--

INSERT INTO `sales` (`id`, `date`, `total_amount`, `user_id`, `created_at`, `updated_at`, `payment_method_id`) VALUES
(1, '2024-10-19 23:05:15', 200000.00, 1, NULL, '2024-12-20 01:00:51', 10),
(2, '2024-10-18 23:05:15', 150000.00, 2, NULL, '2024-12-09 18:29:47', 9),
(3, '2024-10-17 23:05:15', 300000.00, 1, NULL, '2024-12-09 18:29:56', 9),
(4, '2024-10-16 23:05:15', 400000.00, 2, NULL, '2024-12-09 18:30:26', 10),
(5, '2024-10-15 23:05:15', 250000.00, 1, NULL, '2024-12-09 18:30:35', 9),
(9, '2024-10-20 07:42:00', 130000.00, 1, '2024-10-20 00:42:20', '2024-12-09 18:30:45', 10),
(10, '2024-11-20 03:51:00', 235000.00, 2, '2024-11-19 20:52:19', '2025-02-24 21:14:11', 12),
(11, '2024-11-20 04:15:00', 130000.00, 2, '2024-11-19 21:16:05', '2024-12-29 04:45:50', 11),
(12, '2025-02-25 01:08:00', 60000.00, 2, '2025-02-24 18:08:25', '2025-02-24 18:08:25', 11),
(13, '2025-02-25 04:16:00', 160000.00, 1, '2025-02-24 21:16:38', '2025-02-24 21:16:38', 10),
(14, '2025-02-27 08:15:00', 170000.00, 1, '2025-02-27 01:16:07', '2025-02-27 01:16:07', 9),
(15, '2025-07-09 03:10:00', 155000.00, 2, '2025-07-08 20:11:16', '2025-07-08 20:11:16', 14);

-- --------------------------------------------------------

--
-- Struktur dari tabel `sales_details`
--

CREATE TABLE `sales_details` (
  `id` bigint UNSIGNED NOT NULL,
  `sale_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sales_details`
--

INSERT INTO `sales_details` (`id`, `sale_id`, `product_id`, `quantity`, `subtotal`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 2, 100000.00, NULL, NULL),
(2, 1, 3, 1, 60000.00, NULL, NULL),
(3, 2, 2, 3, 135000.00, NULL, NULL),
(4, 3, 4, 5, 150000.00, NULL, NULL),
(5, 4, 5, 10, 250000.00, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('kasir','owner') COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `nama`, `email`, `created_at`, `updated_at`) VALUES
(1, 'owner', '$2y$12$5xd3DYsbXoknRYkN3y3SK.pgyWShZAhUh5y9sMjmn2Pz5kBTsIPwK', 'owner', 'Owner Utama', 'owner@example.com', '2024-10-19 21:04:53', '2024-10-19 21:04:53'),
(2, 'kasir_utama', '$2y$12$I82tnSRV3hCeW1Oy9CeyrO39K/egRHQ7eXuJFqwsrKC2kkRymPGye', 'kasir', 'Kasir Utama', 'kasir@example.com', '2024-10-19 21:04:53', '2024-10-19 21:04:53');

-- --------------------------------------------------------

--
-- Struktur dari tabel `weekly_reports`
--

CREATE TABLE `weekly_reports` (
  `id` bigint UNSIGNED NOT NULL,
  `report_id` bigint UNSIGNED NOT NULL,
  `week_number` tinyint UNSIGNED NOT NULL COMMENT 'Week number from 1 to 4',
  `total_sales` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total_expenses` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `weekly_reports`
--

INSERT INTO `weekly_reports` (`id`, `report_id`, `week_number`, `total_sales`, `total_expenses`, `created_at`, `updated_at`) VALUES
(1, 6, 1, 1531.00, 1042.00, '2024-11-04 16:13:57', '2024-11-04 16:13:57'),
(5, 7, 1, 1383.00, 1865.00, '2024-11-04 16:13:57', '2024-11-04 16:13:57'),
(9, 8, 1, 4132.00, 691.00, '2024-11-04 16:13:57', '2024-11-04 16:13:57'),
(13, 9, 1, 3569.00, 1165.00, '2024-11-04 16:13:57', '2024-11-04 16:13:57'),
(17, 10, 1, 3977.00, 1094.00, '2024-11-04 16:13:57', '2024-11-04 16:13:57'),
(21, 11, 1, 3546.00, 1649.00, '2024-11-04 16:13:57', '2024-11-04 16:13:57'),
(25, 13, 1, 4839.00, 914.00, '2024-11-04 16:13:57', '2024-11-04 16:13:57'),
(29, 13, 2, 3949.00, 870.00, '2024-11-04 16:13:57', '2024-11-04 19:56:20'),
(33, 16, 1, 3436.00, 1245.00, '2024-11-04 16:13:57', '2024-11-04 16:13:57'),
(37, 16, 2, 12000000.00, 1200000.00, '2024-11-04 16:54:53', '2024-11-04 16:54:53'),
(38, 16, 3, 1000000.00, 200000.00, '2024-11-04 16:58:55', '2024-11-04 16:58:55'),
(39, 16, 4, 2000000.00, 210000.00, '2024-11-04 17:54:47', '2024-11-04 17:54:47'),
(43, 13, 3, 650000.00, 150000.00, '2024-11-04 19:44:45', '2024-11-04 19:55:31'),
(44, 13, 4, 2000000.00, 245000.00, '2024-11-04 19:57:08', '2024-11-04 20:01:13'),
(45, 34, 1, 250000.00, 170000.00, '2024-11-04 20:08:21', '2024-11-04 20:08:21'),
(46, 34, 2, 1700000.00, 250000.00, '2024-11-04 20:14:20', '2024-11-04 20:14:20'),
(47, 34, 3, 500000.00, 200000.00, '2024-11-04 20:16:58', '2024-11-04 20:16:58'),
(48, 6, 2, 1400000.00, 400000.00, '2024-11-04 22:02:36', '2024-11-04 22:02:51'),
(49, 35, 1, 1200000.00, 250000.00, '2024-11-06 15:28:25', '2024-11-06 15:28:25'),
(50, 34, 4, 1000000.00, 150000.00, '2024-11-12 19:57:22', '2024-11-12 19:57:22'),
(51, 10, 2, 8000000.00, 3000000.00, '2024-12-22 23:24:37', '2024-12-22 23:24:37');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `guest_orders`
--
ALTER TABLE `guest_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `guest_orders_order_number_unique` (`order_number`),
  ADD KEY `guest_orders_partner_id_foreign` (`partner_id`),
  ADD KEY `guest_orders_payment_methods_id_foreign` (`payment_methods_id`),
  ADD KEY `guest_orders_sale_id_foreign` (`sale_id`);

--
-- Indeks untuk tabel `guest_order_partner`
--
ALTER TABLE `guest_order_partner`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guest_order_partner_guest_order_id_foreign` (`guest_order_id`),
  ADD KEY `guest_order_partner_partner_id_foreign` (`partner_id`),
  ADD KEY `guest_order_partner_payment_methods_id_foreign` (`payment_methods_id`);

--
-- Indeks untuk tabel `guest_order_product`
--
ALTER TABLE `guest_order_product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guest_order_product_guest_order_id_foreign` (`guest_order_id`),
  ADD KEY `guest_order_product_product_id_foreign` (`product_id`);

--
-- Indeks untuk tabel `inventories`
--
ALTER TABLE `inventories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `inventories_product_id_foreign` (`product_id`),
  ADD KEY `inventories_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `partners`
--
ALTER TABLE `partners`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_methods_method_name_unique` (`method_name`);

--
-- Indeks untuk tabel `payment_types`
--
ALTER TABLE `payment_types`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indeks untuk tabel `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reports_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `report_details`
--
ALTER TABLE `report_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `report_details_report_id_foreign` (`report_id`);

--
-- Indeks untuk tabel `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sales_user_id_foreign` (`user_id`),
  ADD KEY `sales_payment_method_id_foreign` (`payment_method_id`);

--
-- Indeks untuk tabel `sales_details`
--
ALTER TABLE `sales_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sales_details_sale_id_foreign` (`sale_id`),
  ADD KEY `sales_details_product_id_foreign` (`product_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- Indeks untuk tabel `weekly_reports`
--
ALTER TABLE `weekly_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `weekly_reports_report_id_foreign` (`report_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `guest_orders`
--
ALTER TABLE `guest_orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT untuk tabel `guest_order_partner`
--
ALTER TABLE `guest_order_partner`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `guest_order_product`
--
ALTER TABLE `guest_order_product`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT untuk tabel `inventories`
--
ALTER TABLE `inventories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT untuk tabel `partners`
--
ALTER TABLE `partners`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `payment_types`
--
ALTER TABLE `payment_types`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `reports`
--
ALTER TABLE `reports`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT untuk tabel `report_details`
--
ALTER TABLE `report_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT untuk tabel `sales`
--
ALTER TABLE `sales`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `sales_details`
--
ALTER TABLE `sales_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `weekly_reports`
--
ALTER TABLE `weekly_reports`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `guest_orders`
--
ALTER TABLE `guest_orders`
  ADD CONSTRAINT `guest_orders_partner_id_foreign` FOREIGN KEY (`partner_id`) REFERENCES `partners` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `guest_orders_payment_methods_id_foreign` FOREIGN KEY (`payment_methods_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `guest_orders_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `guest_order_partner`
--
ALTER TABLE `guest_order_partner`
  ADD CONSTRAINT `guest_order_partner_guest_order_id_foreign` FOREIGN KEY (`guest_order_id`) REFERENCES `guest_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `guest_order_partner_partner_id_foreign` FOREIGN KEY (`partner_id`) REFERENCES `partners` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `guest_order_partner_payment_methods_id_foreign` FOREIGN KEY (`payment_methods_id`) REFERENCES `payment_methods` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `guest_order_product`
--
ALTER TABLE `guest_order_product`
  ADD CONSTRAINT `guest_order_product_guest_order_id_foreign` FOREIGN KEY (`guest_order_id`) REFERENCES `guest_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `guest_order_product_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `inventories`
--
ALTER TABLE `inventories`
  ADD CONSTRAINT `inventories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `inventories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Ketidakleluasaan untuk tabel `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `report_details`
--
ALTER TABLE `report_details`
  ADD CONSTRAINT `report_details_report_id_foreign` FOREIGN KEY (`report_id`) REFERENCES `reports` (`id`);

--
-- Ketidakleluasaan untuk tabel `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`),
  ADD CONSTRAINT `sales_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `sales_details`
--
ALTER TABLE `sales_details`
  ADD CONSTRAINT `sales_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `sales_details_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`);

--
-- Ketidakleluasaan untuk tabel `weekly_reports`
--
ALTER TABLE `weekly_reports`
  ADD CONSTRAINT `weekly_reports_report_id_foreign` FOREIGN KEY (`report_id`) REFERENCES `reports` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
