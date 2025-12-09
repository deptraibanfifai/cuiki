-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 23, 2025 at 05:42 PM
-- Server version: 10.11.10-MariaDB-log
-- PHP Version: 8.3.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shoplaravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_small` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `image`, `url`, `sort_order`, `is_active`, `is_small`, `created_at`, `updated_at`) VALUES
(1, 'Khuyến mãi mùa hè - Giảm giá lên đến 50%', 'banners/VLf9Gu0I8Dfrf0suE47e3M7pWziKk7KU8iaMW9gW.jpg', 'https://hotrolaptrinh.github.io/', 1, 1, 0, '2025-11-22 16:13:32', '2025-11-23 05:43:50'),
(2, 'Sản phẩm mới - Bộ sưu tập văn phòng phẩm 2024', 'banners/2WnDsKpQK63xylm7LR3j0SRLw9tFH9Bpz0HhfRkI.png', 'https://hotrolaptrinh.github.io/', 2, 1, 0, '2025-11-22 16:13:32', '2025-11-23 05:45:34'),
(3, 'Mua 1 tặng 1 - Ưu đãi đặc biệt cho khách hàng thân thiết', 'banners/C2sWa3D2zWJZNfxWzJva5UpV8xYMAxKBhKyGTZDc.jpg', 'https://hotrolaptrinh.github.io/', 3, 1, 0, '2025-11-22 16:13:32', '2025-11-23 05:47:09'),
(4, 'BLOOMING IN THE RAIN', 'banners/pWMJDl346yxXGsNVWpHf1y48HMzYtoGLtMElXxZ8.jpg', NULL, 0, 1, 1, '2025-11-23 05:48:21', '2025-11-23 05:48:21'),
(5, 'Shopping Phụ Kiện Mùa Lạnh Siêu Hot Trend', 'banners/zR9CiFD8n9SuMcLTVWKrydjEHCke5Kvs2887VCFW.png', NULL, 5, 1, 1, '2025-11-23 05:51:33', '2025-11-23 05:51:33');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `website` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `website`, `description`, `logo`, `created_at`, `updated_at`) VALUES
(1, 'CÉCI', 'ceci', 'https://ceci.vn/', 'CÉCI là một thương hiệu thời trang và phụ kiện phổ biến tại Việt Nam, được biết đến với các sản phẩm như đầm, trang sức và túi xách.', 'brands/j61774vuNA3dlBb0nP9v59XYnt3GQBPgx1vxqBGE.webp', '2025-11-22 16:13:32', '2025-11-23 09:32:58'),
(2, 'Moji', 'moji', 'https://moji.vn/', 'chuỗi cửa hàng chuyên cung cấp các loại phụ kiện và quà tặng theo xu hướng, với nhiều mặt hàng như gấu bông, văn phòng phẩm, phụ kiện thời trang và điện thoại, đồ trang sức, đồ gia dụng tiện ích', 'brands/E9mwAQcIi7t6CMGvdUSZecpvMtJidd2wcrFTdrrk.png', '2025-11-22 16:13:32', '2025-11-23 09:30:58'),
(3, 'MLB', 'mlb', 'https://vn.mlb-korea.com/', 'Thương hiệu thời trang MLB (MLB Korea) có nguồn gốc từ Hàn Quốc, được thành lập vào năm 1997 bởi tập đoàn F&F Co., Ltd.', 'brands/3h57GrOZtDpZRtUUl8U0T77G5gNr81PLYxVN9YPh.png', '2025-11-22 16:13:32', '2025-11-23 09:35:39'),
(4, 'COTTON ON RUBI', 'cotton-on-rubi', 'https://cottonon.com/', 'thương hiệu thuộc tập đoàn thời trang Cotton:On của Úc, chuyên cung cấp các sản phẩm phụ kiện và giày dép với phong cách trẻ trung, năng động', 'brands/eT0l1QgXRRgKsGCOF6dilbp0TXJjeAnPrjbb3XO3.png', '2025-11-22 16:13:32', '2025-11-23 09:31:41'),
(5, 'Pandora', 'pandora', '#', '', 'brands/200.png', '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(6, 'The Little Owl', 'the-little-owl', '#', '', 'brands/200.png', '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(7, 'OEM', 'oem', 'https://www.youtube.com/watch?v=rKzDxkKDumw', 'Original Equipment Manufacturer', 'brands/wVijW7jS9mwITvtgiWpLSS4jsHQOVGXNvpeFaaR8.jpg', '2025-11-22 16:13:32', '2025-11-23 09:26:59');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `commentable_type` varchar(255) NOT NULL,
  `commentable_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `content` text NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `user_id`, `commentable_type`, `commentable_id`, `parent_id`, `content`, `status`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'App\\Models\\Product', 8, NULL, 'Đèn đẹp lắm, 10 điểm', 'pending', NULL, '2025-11-23 08:32:59', '2025-11-23 08:32:59'),
(2, 8, 'App\\Models\\Product', 1, NULL, 'siêu xinh luôn mình rất thích', 'pending', NULL, '2025-11-23 09:20:58', '2025-11-23 09:20:58'),
(3, 8, 'App\\Models\\Product', 7, NULL, 'hoa đẹp lắm', 'pending', NULL, '2025-11-23 09:21:14', '2025-11-23 09:21:14'),
(4, 8, 'App\\Models\\Product', 8, NULL, 'đẹp lắm nha', 'approved', '2025-11-23 09:22:48', '2025-11-23 09:21:27', '2025-11-23 09:22:48'),
(5, 8, 'App\\Models\\Product', 4, NULL, 'tưởng túi nhỏ nhưng không ngờ to vậy luôn', 'approved', '2025-11-23 09:25:33', '2025-11-23 09:22:25', '2025-11-23 09:25:33');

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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(4, '2024_01_01_000000_create_products_table', 1),
(5, '2024_01_01_000050_create_product_categories_table', 1),
(6, '2024_01_01_000060_create_brands_table', 1),
(7, '2024_01_01_000070_create_post_categories_table', 1),
(8, '2024_01_01_000080_create_comments_table', 1),
(9, '2024_01_01_000090_add_category_and_brand_to_products_table', 1),
(10, '2024_01_01_000100_create_posts_table', 1),
(11, '2024_01_01_000110_add_post_category_id_to_posts_table', 1),
(12, '2024_01_01_000120_add_sale_and_gallery_to_products_table', 1),
(13, '2024_01_01_000200_create_banners_table', 1),
(14, '2024_01_01_000300_create_orders_table', 1),
(15, '2024_01_01_000400_create_order_items_table', 1),
(16, '2024_01_01_000500_create_failed_jobs_table', 1),
(17, '2024_01_01_000600_create_jobs_table', 1),
(18, '2024_01_01_000700_create_product_reviews_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `full_name` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(255) NOT NULL,
  `note` text DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','paid','processing','completed','cancelled') NOT NULL DEFAULT 'pending',
  `payment_method` varchar(255) NOT NULL DEFAULT 'qr_code',
  `payment_reference` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `full_name`, `phone`, `address`, `note`, `total_amount`, `status`, `payment_method`, `payment_reference`, `created_at`, `updated_at`) VALUES
(1, 1, 'Nguyễn Hoàng Kha', '0939643264', '123 Tân Lập, Tân Phước, Đồng Tháp', NULL, 1611000.00, 'completed', 'qr_code', NULL, '2025-11-23 08:31:41', '2025-11-23 09:25:51'),
(2, 7, 'Trần Thị Ngọc Huyền', '0939643264', 'Tiền giang', NULL, 314000.00, 'completed', 'qr_code', NULL, '2025-11-23 08:59:59', '2025-11-23 09:07:33'),
(3, 8, 'Minh Quang', '0358993264', '123 Tân Lập, Tân Phước, Đồng Tháp', NULL, 675000.00, 'pending', 'qr_code', NULL, '2025-11-23 09:21:49', '2025-11-23 09:21:49'),
(4, 9, 'ngọc huyền', '0939643264', '123, vĩnh long', 'giao nhanh nha shop', 296400.00, 'pending', 'qr_code', NULL, '2025-11-23 09:22:38', '2025-11-23 09:22:38');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 8, 5, 225000.00, '2025-11-23 08:31:41', '2025-11-23 08:31:41'),
(2, 1, 7, 9, 54000.00, '2025-11-23 08:31:41', '2025-11-23 08:31:41'),
(3, 2, 7, 5, 54000.00, '2025-11-23 08:59:59', '2025-11-23 08:59:59'),
(4, 2, 4, 4, 11000.00, '2025-11-23 08:59:59', '2025-11-23 08:59:59'),
(5, 3, 8, 3, 225000.00, '2025-11-23 09:21:49', '2025-11-23 09:21:49'),
(6, 4, 1, 6, 41800.00, '2025-11-23 09:22:38', '2025-11-23 09:22:38'),
(7, 4, 9, 4, 11400.00, '2025-11-23 09:22:38', '2025-11-23 09:22:38');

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
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `author` varchar(255) NOT NULL,
  `excerpt` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `post_category_id`, `title`, `content`, `author`, `excerpt`, `image`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Bộ sưu tập Pinky flower hạnh phúc nhẹ nhàng', '<div class=\"content full clearfix\">\r\n                        <figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20251021_hQLKhY9w.png\" width=\"801\" height=\"1001\" alt=\"20251021_hQLKhY9w.png\"></figure><p style=\"text-align:center;\"><strong>Pinky flower&nbsp;</strong></p><p style=\"text-align:center;\"><span style=\"color:rgb(0,0,0);\"><span style=\"display:inline;float:none;font-size:medium;font-style:normal;font-weight:400;letter-spacing:normal;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\">Team hoa hồng mang đến những sắc độ khác nhau của “hạnh phúc nhẹ nhàng” với &nbsp;ánh hồng pastel dịu như nắng sớm. Là vibe dành cho những ngày bạn muốn sống chậm lại, chọn một chiếc khăn, một nụ cười, và một tấm hình thật xinh. Rủ ngay bạn iu đến Moji để đắm chìm trong sắc hồng này nhé!! 💕</span></span></p><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20251021_1QvdQIpb.png\" width=\"801\" height=\"1001\" alt=\"20251021_1QvdQIpb.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20251021_3S3m5OIp.png\" width=\"801\" height=\"1001\" alt=\"20251021_3S3m5OIp.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20251021_KuVJoD6h.png\" width=\"801\" height=\"1000\" alt=\"20251021_KuVJoD6h.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20251021_dHM1NRnH.png\" width=\"801\" height=\"1001\" alt=\"20251021_dHM1NRnH.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20251021_IdcRhfyD.png\" width=\"775\" height=\"969\" alt=\"20251021_IdcRhfyD.png\"></figure><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"background-color:transparent;color:rgb(28,30,33);font-family:Arial, Helvetica, sans-serif;\"><span>Để đặt mua các món đồ cực cute trong BST, các cậu hay nhanh tay inbox fanpage facebook</span></span><a style=\"background-color:transparent;color:rgb(0,123,255);text-decoration:none;\" href=\"https://www.facebook.com/mojivn.phukien\"><span style=\"background-color:transparent;color:rgb(28,30,33);font-family:Arial, Helvetica, sans-serif;\"><span>&nbsp;</span></span></a><span style=\"background-color:transparent;color:rgb(28,30,33);font-family:Arial, Helvetica, sans-serif;\"><span>nhé</span></span></p><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"background-color:transparent;color:rgb(28,30,33);font-family:Arial, Helvetica, sans-serif;\"><span>Ngoài ra, đừng quên like fanpage của Moji để cập nhật hàng mới nhanh nhất nha ♥♥♥</span></span></p><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"font-family:Arial, Helvetica, sans-serif;\"><span>Follow khẩn cấp Instagram Mojivn để cùng chiêm ngưỡng những hình ảnh đẹp nhất</span></span></p><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"font-family:Arial, Helvetica, sans-serif;\"><span>Chưa subscribe kênh Youtube của chúng mình thì phải click ngay:</span></span></p><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"font-family:Arial, Helvetica, sans-serif;\"><span>Nhớ follow Moji trên Tiktok nữa để thấy nhiều điều thú vị nha</span></span></p>                    </div>', 'Quản trị viên', 'Team hoa hồng mang đến những sắc độ khác nhau của “hạnh phúc nhẹ nhàng” với  ánh hồng pastel dịu như nắng sớm.', 'posts/Ve5tZ6TkeVAJgnzwgq3AJAg48TtX23vJfDNbiuGR.png', '2025-11-22 17:00:00', '2025-11-23 06:36:56', '2025-11-23 08:03:20'),
(2, 1, 'Team Sanrio đã có mặt đầy đủ rồi các bạn ơi', '<div class=\"content full clearfix\">\r\n                        <figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20250918_vEDyKrBw.png\" width=\"801\" height=\"1001\" alt=\"20250918_vEDyKrBw.png\"></figure><p style=\"text-align:center;\"><strong>Team Sanrio đây - Fan Sanrio đâu!</strong></p><p style=\"text-align:center;\">✨ Cả team Sanrio đã có mặt đầy đủ tại Moji rồi các bạn ơi với các sản phẩm từ gấu bông, móc khoá, sổ vở… dễ thương hết nấc! 🧸💖&nbsp;</p><p style=\"text-align:center;\">🌸🎀Ai fan Sanrio thì xỉu up xỉu down, tụi nhỏ nay tụ hợp đủ cả rồi nha~ 🎀🌸</p><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20250918_KWAwSRB0.png\" width=\"801\" height=\"1001\" alt=\"20250918_KWAwSRB0.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20250918_8fxQIHnY.png\" width=\"801\" height=\"1001\" alt=\"20250918_8fxQIHnY.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20250918_PWcl4RCH.png\" width=\"801\" height=\"1001\" alt=\"20250918_PWcl4RCH.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20250918_rWFJ0rja.png\" width=\"801\" height=\"1001\" alt=\"20250918_rWFJ0rja.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20250918_iAOghDbQ.png\" width=\"801\" height=\"1001\" alt=\"20250918_iAOghDbQ.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20250918_o7CdRshK.png\" width=\"801\" height=\"1001\" alt=\"20250918_o7CdRshK.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20250918_e7YCVGSc.png\" width=\"801\" height=\"1001\" alt=\"20250918_e7YCVGSc.png\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/album/20250918_8VmFccov.png\" width=\"801\" height=\"1000\" alt=\"20250918_8VmFccov.png\"></figure><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"background-color:transparent;color:rgb(28,30,33);font-family:Arial, Helvetica, sans-serif;\"><span>Để đặt mua các món đồ cực cute trong BST, các cậu hay nhanh tay inbox fanpage facebook&nbsp;</span></span><span style=\"background-color:transparent;color:rgb(28,30,33);font-family:Arial, Helvetica, sans-serif;\"><span>nhé</span></span></p><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"background-color:transparent;color:rgb(28,30,33);font-family:Arial, Helvetica, sans-serif;\"><span>Ngoài ra, đừng quên like fanpage của Moji để cập nhật hàng mới nhanh nhất nha ♥♥♥</span></span></p><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"font-family:Arial, Helvetica, sans-serif;\"><span>Follow khẩn cấp Instagram Mojivn để cùng chiêm ngưỡng những hình ảnh đẹp nhất</span></span></p><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"font-family:Arial, Helvetica, sans-serif;\"><span>Chưa subscribe kênh Youtube của chúng mình thì phải click ngay</span></span></p><p style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-family:\'Nunito-Regular\';font-size:15px;font-style:normal;font-weight:400;letter-spacing:normal;margin-bottom:1rem;margin-top:0px;max-width:100%;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-decoration:none;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\"><span style=\"font-family:Arial, Helvetica, sans-serif;\"><span>Nhớ follow Moji trên Tiktok nữa để thấy nhiều điều thú vị nha</span></span></p>                    </div>', 'Quản trị viên', '✨ Cả team Sanrio đã có mặt đầy đủ tại Moji rồi các bạn ơi với các sản phẩm từ gấu bông, móc khoá, sổ vở… dễ thương hết nấc! 🧸💖', 'posts/4LYU60nmiizPrvjqDfoLYIgTx2EYPYODTMpcb6VQ.png', '2025-11-23 17:00:00', '2025-11-23 06:39:29', '2025-11-23 08:03:43'),
(3, 2, 'TOP Phụ Kiện Mùa Đông Bạn Không Nên Bỏ Lỡ', '<div class=\"article-pages article-body bigpen-body-content article-detail-content\" id=\"bodycontent\">\r\n								<p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size: 2rem;\">Những phụ kiện mùa đông mà nàng nhất định phải có</span></p><h3 style=\"text-align:justify; margin-top:3px\" id=\"toctoc-1\">Vớ</h3><p style=\"text-align: center\"><img src=\"//file.hstatic.net/1000197303/file/phu-kien-mua-dong_6c995e74775944ed88366e97768a2b45_grande.jpg\"></p><p style=\"text-align:center; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><em><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Vớ là trong những phụ kiện mùa đông nhất định phải có để kết hợp thành bộ trang phục đẹp</span></span></span></em></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Trong danh sách những phụ kiện mùa đông thì không thể thiếu những đôi vớ, vớ đóng vai trò quan trọng để giữ ấm cho đôi chân. Đôi vớ ấm áp không chỉ là sự chăm sóc cho sức khỏe mà còn giúp cho bạn thoải mái, phong cách. Với nhiều mẫu mã đa dạng từ vớ len mỏng, cho tới vớ ren, vớ dày ấm, bạn có thể dễ dàng lựa chọn phong cách phù hợp với bất kỳ trang phục nào.</span></span></span></span></span></span></p><h3 style=\"text-align:justify; margin-top:3px\" id=\"toctoc-2\">Khăn </h3><p style=\"text-align: center\"><img src=\"//file.hstatic.net/1000197303/file/phu-kien-mua-dong1_7db6a5f0ecaf468b9ad2c61e4d3d81b2_grande.jpg\"></p><p style=\"text-align:center; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><em><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Ngoài việc sử dụng khăn để quàng cổ, nàng có thể sử dụng khăn biến tấu sao cho tạo thành điểm nhấn của bộ trang phục</span></span></span></em></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Khăn không chỉ là một vật dụng bảo vệ cơ bắp khỏi gió lạnh mà còn là phụ kiện thời trang không thể thiếu trong tủ đồ mùa đông. Với sự đa dạng về chất liệu và màu sắc, khăn quàng cổ có thể biến hóa phong cách của bạn từ nữ tính tới cá tính, từ cổ điển đến hiện đại. Item này không chỉ giữ ấm cho vùng cổ mà còn tạo điểm nhấn cho trang phục của bạn.</span></span></span></span></span></span></p><h3 style=\"text-align:justify; margin-top:3px\" id=\"toctoc-3\">Mũ</h3><p style=\"text-align: center\"><img src=\"//file.hstatic.net/1000197303/file/phu-kien-mua-dong2_ca20b6a0c3c94bee8e4a93a9dba39959_grande.jpg\"></p><p style=\"text-align:center; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><em><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Mũ là item kết hợp mang lại outfit chuẩn trend cho nàng</span></span></span></em></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Mũ len hoặc mũ nồi từ lâu đã trở thành những món đồ không thể thiếu với phái đẹp. Đặc biệt vào mùa đông, các items thời trang này được cập nhật thêm nhiều mẫu mã mới, đứng đầu trong danh sách chắc chắn là mũ len hoặc mũ nồi, thách thức tiết trời những ngày gió lạnh, mũ chính thức được xem là item cần phải có trong mọi khoảnh khắc xuống phố sành điệu của mọi tín đồ. </span></span></span></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size: 1.75rem;\">Bao tay</span></p><div style=\"text-align: center;\"><p style=\"text-align: center\"><img src=\"//file.hstatic.net/1000197303/file/phu-kien-mua-dong3_06835d4767d842aa829cbb20d05c4cb6_grande.jpg\"></p></div><p style=\"text-align:center; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><em><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Bao tay là phụ kiện giữ ấm hiệu quả trong mùa đông với chất liệu mềm mại và bảo vệ tốt khỏi gió lạnh</span></span></span></em></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Bao tay không chỉ là phụ kiện giữ ấm cho đôi bàn tay mà còn là một phần không thể thiếu cho bộ trang phục mùa đông. Nàng có thể chọn nhiều loại bao tay khác nhau, từ bao tay len mềm mại đến bao tay chống nước dành cho những ngày lạnh giá. Bao tay không chỉ làm nàng ấm áp mà còn tăng thêm vẻ phong cách cho outfit của bạn.</span></span></span></span></span></span></p><h2 style=\"text-align:justify; margin-top:3px\" id=\"toctoc-5\">Gợi ý cách những items cực kỳ cá tính khi phối cùng phụ kiện mùa đông</h2><h3 style=\"text-align:justify; margin-top:3px\" id=\"toctoc-6\">Áo kiểu vải sheer tay phồng phối gile</h3><p style=\"text-align: center\"><img src=\"//file.hstatic.net/1000197303/file/phu-kien-mua-dong4_df7d923c43324c8c807e58635eee56fe_grande.jpg\"></p><p style=\"text-align:center; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><em><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Với item này kết hợp với chân váy dáng chữ A năng động sẽ đem đến cho nàng một diện mạo thời thượng và quyến rũ</span></span></span></em></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Dành cho những nàng thơ yêu thích vẻ đẹp trầm tĩnh, sâu sắc và tinh tế, MARC mang đến cho nàng những trải nghiệm đầy mới lạ khi diện mẫu áo kiểu vải sheer tay phồng phối gile với phần cổ sơ mi được cách điệu độc đáo.</span></span></span></span></span></span></p><h3 style=\"text-align:justify; margin-top:3px\" id=\"toctoc-7\">Đầm mini form suông tay dài cổ đính hoa lai phối bèo</h3><p style=\"text-align: center\"><img src=\"//file.hstatic.net/1000197303/file/phu-kien-mua-dong5_80746aba69ac416ab28e400bdb8c10de_grande.jpg\"></p><p style=\"text-align:center; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><em><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Một outfit lý tưởng vừa đi làm, vừa đi chơi và những cuộc hẹn hò cuối ngày</span></span></span></em></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Mẫu đầm điệu đà cho cô nàng thời thượng nhưng không kém phần ngọt ngào, cùng thiết kế cổ đức tinh tế phối chân váy đuôi cá bồng bềnh, form đầm rộng giúp che đi khuyết điểm vòng hai và thoải mái trong mọi hoạt động.</span></span></span></span></span></span></p><h3 style=\"text-align:justify; margin-top:3px\" id=\"toctoc-8\">Đầm midi vải bố cổ tròn đính nơ thân trước</h3><p style=\"text-align: center\"><img src=\"//file.hstatic.net/1000197303/file/phu-kien-mua-dong6_9a8f2594156447b893db0b7bbeaf4411_grande.jpg\"></p><p style=\"text-align:center; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><em><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Đầm midi vải bố cổ tròn đính nơ thân trước bề mặt mềm mịn, an toàn với da</span></span></span></em></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Những quý cô nhà MARC không còn xa lạ với chiếc đầm midi vải bố cổ tròn đính nơ thân trước này, một item cực kỳ dễ mặc có thể kết hợp với bất kỳ phụ kiện nào. Đây là outfit phù hợp với xu hướng thời trang hiện đại, mặc đẹp, mặc đơn giản nhưng vẫn ấm áp.</span></span></span></span></span></span></p><h3 style=\"text-align:justify; margin-top:3px\" id=\"toctoc-9\">Áo khoác cổ tròn tay dài phối ren</h3><p style=\"text-align: center\"><img src=\"//file.hstatic.net/1000197303/file/phu-kien-mua-dong7_88b39e29d34a42bcbabb0dfb2dfa0e8d_grande.jpg\"></p><p style=\"text-align:center; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><em><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Mẫu áo khoác cổ tròn tay dài phối ren đang được tín đồ săn đón trong mùa lạnh năm nay</span></span></span></em></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Áo khoác cổ tròn tay dài phối ren là món đồ kinh điển, không thể thiếu trong tủ đồ của mọi tín đồ thời trang vào mùa lạnh, vào mùa lạnh năm nay item này có phom dáng ôm gọn cơ thể được các quý cô đánh giá cao mang tới diện mạo cá tính, chơi trội song vẫn ứng dụng được cho nhiều dịp.</span></span></span></span></span></span></p><h3 style=\"text-align:justify; margin-top:3px\" id=\"toctoc-10\">Quần tây ống rộng 2 túi thắt nơ hông</h3><p style=\"text-align: center\"><img src=\"//file.hstatic.net/1000197303/file/phu-kien-mua-dong8_7fd91ec613354bd9a9df534dfb20ffed_grande.jpg\"></p><p style=\"text-align:center; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><em><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Quần tây ống rộng 2 túi thắt nơ hông dễ dàng kết hợp với các phụ kiện mùa đông để làm nổi bật outfit của nàng</span></span></span></em></span></span></span></p><p style=\"text-align:justify; margin-bottom:11px\"><span style=\"font-size:11pt\"><span style=\"line-height:107%\"><span style=\"font-family:Calibri,sans-serif\"><span style=\"font-size:12.0pt\"><span style=\"line-height:107%\"><span style=\"font-family:&quot;Times&quot;,serif\">Những chiếc quần tây lấy cảm hứng từ phong cách cổ điển được ưa chuộng trong năm nay, từ kiểu quần cạp cao với thiết kế suông rộng rãi cho đến mẫu cạp trễ được cắt xẻ độc đáo, lạ mắt. Item này được nhiều tín đồ thời trang yêu thích nhờ kiểu dáng thời thượng, khoe được vòng eo và hông quyến rũ.</span></span></span></span></span></span></p>\r\n\r\n								\r\n							</div>', 'Nguyễn Hoàng Kha', 'Cuối năm là khoảng thời gian thời tiết chuyển mình mạnh mẽ nhất, nàng sẽ thấy những cơn gió lạnh xuất lạnh xuất hiện với tần suất dày đặc. Lúc này điều quan trọng hãy trang bị cho mình những món phụ kiện ấm áp và hợp xu hướng.', 'posts/lbjX5eSEk2eDIBhlR1XxUGHwRB2aIrEe6zEZZU3Y.jpg', '2025-11-16 17:00:00', '2025-11-23 07:59:24', '2025-11-23 07:59:24'),
(4, 2, '15 Món Quà Tặng 20/10 Cho Vợ Làm Ai Cũng Phải Mê', '<div class=\"article-pages\"><p style=\"text-align: justify;\"><em>Ngày Phụ nữ Việt Nam 20/10 là dịp để các đấng mày râu thể hiện tình yêu, sự quan tâm đến người phụ nữ đặc biệt của mình. <span style=\"color:#2c3e50\">Không chỉ đơn thuần là món quà vật chất</span>, mà đằng sau mỗi món quà còn là <strong>những cảm xúc chân thành</strong>, <strong>sự quan tâm tận tụy và tình yêu sâu sắc </strong>bạn dành cho vợ – người đã luôn bên cạnh, đồng hành cùng bạn qua bao tháng năm. Dưới đây là những gợi ý tinh tế về 15 món quà 20/10 ý nghĩa mà bạn có thể dành tặng người phụ nữ của mình.</em></p><p style=\"text-align: justify;\">&nbsp;</p><p style=\"text-align: center;\"><img alt=\"quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/1_3fdd3d6d8251446599f41a9de0e4f3c6_grande.jpg\"></p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>1. Nước hoa</strong></span></h2><p style=\"text-align: justify;\">Hương thơm là một cách tinh tế để lưu giữ những kỷ niệm và cảm xúc. Một chai nước hoa mang hương thơm dịu dàng, sang trọng không chỉ giúp vợ bạn thêm tự tin mà còn là cách để bạn nhắc nhở cô ấy về sự quan tâm và yêu thương hàng ngày.</p><p style=\"text-align: justify;\">&nbsp;</p><p style=\"text-align: center;\"><img alt=\"nước hoa quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/2_694c9ff514564a5180ef1e3b8e40679c_grande.jpg\"></p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>2. Trang sức</strong></span></h2><p style=\"text-align: justify;\">Một món trang sức lấp lánh như chiếc vòng tay, dây chuyền hay nhẫn sẽ là biểu tượng cho sự quý giá của vợ trong cuộc đời bạn. Không chỉ là món quà xa hoa, trang sức còn gửi gắm thông điệp về tình yêu vĩnh cửu và sự trân trọng mà bạn dành cho cô ấy. Một món quà tinh tế, ý nghĩa và vô cùng quý giá cho người phụ nữ đặc biệt của bạn.</p><p style=\"text-align: justify;\">&nbsp;</p><p style=\"text-align: center\"><img src=\"//file.hstatic.net/200000364967/file/sd031_7bd075cc46ab4e729260902cce7cce99_2048x2048.jpg\"></p><p style=\"text-align: center;\"><em>Trang sức sang trọng - món quà người phụ nữ nào cũng phải gật đầu</em></p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>3. Đầm thời trang</strong></span></h2><p style=\"text-align: justify;\">Một chiếc đầm thanh lịch, tôn lên vẻ đẹp của người phụ nữ sẽ là lựa chọn lý tưởng cho món quà 20/10. Hãy dành thời gian để chọn lựa một chiếc đầm phù hợp với gu thẩm mỹ và phong cách của vợ, để cô ấy luôn tỏa sáng trong những dịp quan trọng. Món quà này sẽ là lời khen ngợi nhẹ nhàng dành cho sự xinh đẹp, duyên dáng của cô ấy.</p><p style=\"text-align: justify;\">&nbsp;</p><p style=\"text-align: center;\"><img alt=\"đầm thời trang quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/3_6f7baffea9ea45f98c4e1ec410a358da_grande.jpg\"></p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>4. Trâm cài áo</strong></span></h2><p style=\"text-align: justify;\">Trâm cài áo – một phụ kiện nhỏ bé nhưng lại mang vẻ đẹp thanh lịch, độc đáo. Với sự tinh xảo trong từng thiết kế, trâm cài không chỉ tôn lên nét đẹp sang trọng, mà còn là biểu hiện của sự chăm chút, tỉ mỉ từ người chồng. Đặc biệt, món quà này rất phù hợp với những cô nàng công sở yêu thích phong cách tối giản nhưng vẫn muốn tạo điểm nhấn tinh tế cho trang phục hàng ngày. Dù là trong môi trường làm việc chuyên nghiệp hay tại những buổi tiệc sang trọng, trâm cài áo luôn là lựa chọn hoàn hảo giúp vợ bạn thêm phần duyên dáng và cuốn hút.</p><p style=\"text-align: center\"><img src=\"//file.hstatic.net/200000364967/file/sd081_5b72019d41a246d8b9ae39cb8abed41a_2048x2048.jpg\"></p><p style=\"text-align: center\"><img src=\"//file.hstatic.net/200000364967/file/ss099_bc55b859505147a6a54ca46dfa711216_2048x2048.jpg\"></p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>5. Túi xách</strong></span></h2><p style=\"text-align: justify;\">Một chiếc túi xách thời trang, tiện dụng sẽ là người bạn đồng hành tuyệt vời của vợ bạn trong cuộc sống hàng ngày. Bạn có thể chọn những thương hiệu nổi tiếng hoặc một mẫu túi phù hợp với phong cách và sở thích của cô ấy.</p><p style=\"text-align: center;\"><img alt=\"túi xách quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/4_bc0a2ee16c7443c9ad02960144188d22_grande.jpg\"></p><p style=\"text-align: justify;\">&nbsp;</p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>6. Kẹp tóc</strong></span></h2><p style=\"text-align: justify;\">Kẹp tóc – một món phụ kiện nhỏ nhắn, nhưng đủ để làm nổi bật vẻ đẹp dịu dàng, nữ tính của người phụ nữ. Những chiếc kẹp tóc xinh xắn với thiết kế tinh tế sẽ làm tôn lên vẻ đẹp dịu dàng và nữ tính của vợ bạn. Đây là món quà đơn giản nhưng lại thể hiện sự quan tâm đến từng chi tiết nhỏ nhặt trong cuộc sống của cô ấy.</p><p style=\"text-align: center;\"><img alt=\"son môi quà tặng 20/10 cho vợ\" src=\"//product.hstatic.net/200000364967/product/kt064_e6112ad4a1774cb89245fefdb71808ed_grande.jpg\"></p><p style=\"text-align: justify;\">&nbsp;</p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>7. Máy massage</strong></span></h2><p style=\"text-align: justify;\">Đôi khi, điều tuyệt vời nhất mà bạn có thể dành cho người vợ yêu thương của mình là sự thư giãn. Một chiếc máy massage sẽ là món quà giúp cô ấy giải tỏa căng thẳng sau những ngày dài làm việc, giúp phục hồi sức khỏe và mang lại cảm giác thoải mái.</p><p style=\"text-align: center;\"><img alt=\"máy massage quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/5_014f1e71291f484aba89472020116fcc_grande.jpg\"></p><p style=\"text-align: justify;\">&nbsp;</p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>8. Bộ mỹ phẩm chăm sóc da</strong></span></h2><p style=\"text-align: justify;\">Làn da là điều mà phụ nữ luôn quan tâm chăm sóc. Một bộ mỹ phẩm cao cấp sẽ là món quà lý tưởng giúp cô ấy duy trì vẻ đẹp tươi trẻ, rạng rỡ. Hãy chọn lựa những sản phẩm phù hợp với làn da của vợ, để cô ấy luôn tươi trẻ và tự tin.</p><p style=\"text-align: center;\"><img alt=\"bộ mỹ phẩm quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/6_0b4c6194458f478981d25e84dadeb40f_grande.jpg\"></p><p style=\"text-align: justify;\">&nbsp;</p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>9. Quà tặng handmade</strong></span></h2><p style=\"text-align: justify;\">Không có gì ý nghĩa hơn một món quà handmade – chứa đựng sự tận tâm và công sức từ người tặng. Dù là một chiếc thiệp do chính tay bạn làm, một chiếc vòng tay đan hay một cuốn album ảnh kỷ niệm, món quà này chắc chắn sẽ khiến vợ bạn cảm động. Quà tặng handmade không chỉ đơn thuần là món quà mà còn là cách bạn truyền tải tình yêu và sự trân trọng.</p><p style=\"text-align: center;\"><img alt=\"quà handmade tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/7_6b213b81d2df44a0aa2732b58bb0774e_grande.jpg\"></p><p style=\"text-align: justify;\">&nbsp;</p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>10. Bữa tối lãng mạn</strong></span></h2><p style=\"text-align: justify;\">Không gì tuyệt vời hơn khi bạn dành tặng vợ một buổi tối lãng mạn bên ánh nến, trong không gian ấm cúng. Dù là một bữa ăn tại nhà hàng sang trọng hay do chính tay bạn chuẩn bị, đó sẽ là khoảnh khắc ngọt ngào giúp hâm nóng tình yêu và tạo ra những kỷ niệm khó quên.</p><p style=\"text-align: center;\"><img alt=\"quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/8_ba32adad5b274cd0bd45e22585094b3d_grande.jpg\"></p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>11. Khóa học yoga hoặc thiền</strong></span></h2><div style=\"text-align: justify;\">Giúp vợ bạn tìm lại sự cân bằng và thư giãn trong cuộc sống với một khóa học yoga hoặc thiền. Đây không chỉ là món quà thể hiện sự quan tâm đến sức khỏe mà còn giúp cô ấy giải tỏa căng thẳng, tìm được sự bình yên giữa bộn bề lo toan.</div><div><p style=\"text-align: center;\"><img alt=\"quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/9_edc717354ec949369d67e7008e3c8643_grande.jpg\"></p></div><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>12. Giày cao gót</strong></span></h2><div style=\"text-align: justify;\">Đôi giày cao gót không chỉ giúp tôn dáng mà còn thể hiện phong cách và sự tự tin của người phụ nữ. Bạn có thể chọn một đôi giày có thiết kế thanh lịch, phù hợp với phong cách của cô ấy, để mỗi bước đi đều thể hiện sự tự tin và quyến rũ.</div><div style=\"text-align: justify;\">&nbsp;</div><div><p style=\"text-align: center;\"><img alt=\"quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/10_ab77ccfd38ad4e69b87ca3e9e787c276_grande.jpg\"></p><p style=\"text-align: justify;\">&nbsp;</p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>13. Sách</strong></span></h2><p style=\"text-align: justify;\">Nếu vợ bạn là người yêu sách, hãy tặng cô ấy những cuốn sách mà cô ấy yêu thích hoặc những cuốn sách về chủ đề truyền cảm hứng, giúp cô ấy thêm lạc quan và tự tin trong cuộc sống.</p><p style=\"text-align: justify;\">&nbsp;</p><p style=\"text-align: center;\"><img alt=\"tặng sách 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/11_ee61ff0610124fc1a681695fe57244a9_grande.jpg\"></p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>14. Đồ trang trí nhà cửa</strong></span></h2><p style=\"text-align: justify;\">Những món đồ trang trí nhỏ nhắn, tinh tế sẽ mang đến không gian ấm áp và tình yêu cho tổ ấm của bạn. Đó là cách bạn thể hiện sự quan tâm đến tổ ấm, và mong muốn cùng nhau xây dựng một không gian hạnh phúc, viên mãn.</p><p style=\"text-align: center;\"><img alt=\"tặng quà 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/12_4ae517c164bd43359d92d910d85aaff9_grande.jpg\"></p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>15. Đồ ngủ lụa cao cấp</strong></span></h2><p style=\"text-align: justify;\">Một bộ đồ ngủ lụa mềm mại sẽ là món quà tinh tế, mang lại cảm giác thoải mái và dễ chịu cho vợ sau một ngày dài làm việc. Chất liệu lụa cao cấp không chỉ giúp giấc ngủ của cô ấy ngon hơn mà còn là cách để bạn thể hiện sự quan tâm đến sức khỏe và sự thoải mái của vợ</p><p style=\"text-align: center;\"><img alt=\"tặng quà 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/13_88f6496516f447e6b80804a3d08d45f8_grande.jpg\"></p><h2 style=\"text-align: justify;\"><span style=\"font-size:16px\"><strong>16. Quà 20/10 Cho Người Yêu - Món Quà Dành Riêng Cho Người Phụ Nữ Đặc Biệt</strong></span></h2><p style=\"text-align: justify;\">Ngoài những món quà 20/10 dành cho vợ, bạn cũng có thể chọn những món quà đầy ý nghĩa để tặng cho người yêu – người phụ nữ đặc biệt luôn đồng hành cùng bạn trong cuộc sống. Những món quà này sẽ thay lời bạn muốn nói, về sự yêu thương và trân trọng mà bạn dành cho cô ấy.</p><ul><li style=\"text-align: justify;\"><strong>Bông tai thời trang: </strong>Một đôi bông tai nhẹ nhàng, thanh lịch sẽ làm tôn lên nét đẹp của cô ấy<strong>.</strong></li></ul><p style=\"text-align: center;\"><img alt=\"bông tai quà tặng 20/10 cho vợ\" src=\"//product.hstatic.net/200000364967/product/ea003__1__44ff8decb47045bc9054a9b9c6709480_grande.jpg\"></p><p style=\"text-align: center;\"><em>Bông tai - như lời yêu thương nói nhỏ vào tai vợ</em></p><ul><li style=\"text-align: justify;\"><strong>Áo đôi: </strong>Những món quà này sẽ thay lời bạn muốn nói, về sự yêu thương và trân trọng mà bạn dành cho cô ấy.</li></ul><div style=\"text-align: center;\"><img alt=\"áo đôi quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/14_70ea3048bc284412abc133ae26283fc9_grande.jpg\"></div><div style=\"text-align: center;\">&nbsp;</div><ul><li style=\"text-align: justify;\"><strong>Son môi: </strong>Một thỏi son với màu sắc cô ấy yêu thích sẽ là món quà nhỏ nhưng đầy ý nghĩa, giúp cô ấy thêm phần tự tin.</li></ul><p style=\"text-align: center;\"><img alt=\"son môi quà tặng 20/10 cho vợ\" src=\"//file.hstatic.net/200000364967/file/15_864158e31a2e4e748cd509463963c14b_grande.jpg\"></p><p style=\"text-align: justify;\">Dù là món quà nào, điều quan trọng nhất vẫn là tình cảm và sự chân thành mà bạn đặt vào đó. Hãy dành thời gian để hiểu người phụ nữ đặc biệt của bạn và lựa chọn món quà phù hợp nhất cho ngày 20/10 này.</p><h2 style=\"text-align: justify;\"><strong>Lời Kết</strong></h2><p style=\"text-align: justify;\">Quà 20/10 không chỉ là một vật phẩm, mà còn là cách bạn thể hiện tình yêu, sự quan tâm đến người phụ nữ đặc biệt trong cuộc sống. Hãy lựa chọn món quà phù hợp để gửi gắm những tình cảm chân thành và sự trân trọng.</p><p style=\"text-align: justify;\">Với nhiều năm kinh nghiệm trong việc tư vấn quà tặng cho những người thân yêu, Jollita tự hào mang đến những gợi ý đầy tinh tế và ý nghĩa cho quà tặng 20/10. <em>Hãy khám phá những set quà trâm cài áo cao cấp của Jollita<strong>&nbsp;</strong>tại Album&nbsp;nơi mỗi món quà đều chứa đựng sự trân trọng và yêu thương.</em></p><p style=\"text-align: justify;\">&nbsp;</p></div></div>', 'Quản trị viên', 'Ngày Phụ nữ Việt Nam 20/10 là dịp để các đấng mày râu thể hiện tình yêu, sự quan tâm đến người phụ nữ đặc biệt của mình. Dưới đây là những gợi ý tinh tế về 15 món quà 20/10 ý nghĩa mà bạn có thể dành tặng người phụ nữ của mình.', 'posts/TWWtYWQu2hCjLMfuNuy0xGiMNG1wJel078WsKecu.jpg', '2025-11-03 17:00:00', '2025-11-23 08:01:41', '2025-11-23 08:05:10');

-- --------------------------------------------------------

--
-- Table structure for table `post_categories`
--

CREATE TABLE `post_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `post_categories`
--

INSERT INTO `post_categories` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Bộ sưu tập', 'bo-suu-tap', 'Bộ sưu tập', '2025-11-22 16:13:32', '2025-11-23 06:35:44'),
(2, 'Chia sẻ', 'chia-se', NULL, '2025-11-22 16:13:32', '2025-11-23 07:57:04');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `sale_percentage` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `image_1` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `image_2` varchar(255) DEFAULT NULL,
  `image_3` varchar(255) DEFAULT NULL,
  `image_4` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_category_id`, `brand_id`, `name`, `description`, `price`, `sale_percentage`, `stock`, `image`, `image_1`, `is_featured`, `created_at`, `updated_at`, `image_2`, `image_3`, `image_4`) VALUES
(1, 9, 2, 'A.901 Băng đô ANM-25118102', '<p><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/20251117_Kd01jjurIa.jpeg?v=1763347750\" style=\"width: 1571px;\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/20251117_ufmGKaAFti.jpeg?v=1763347774\" style=\"width: 1571px;\"><br></p>', 44000.00, 10, 194, NULL, 'products/7ODlnrduRRMevEOHjih1ATQjxGfvAqmgm8DKUWP6.jpg', 1, '2025-11-23 06:10:55', '2025-11-23 09:23:47', 'products/dB1f8YnfcvHzwF7aNkWuqJl47KL8cCadFKQpXjfZ.jpg', 'products/xULngewZ1EalPeMSp0UWT9Q5K39rGoVCWWVnfiWQ.jpg', NULL),
(2, 10, 2, 'A.893 Mũ ANM-25118049 - RD', '<img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20251113_rg1iuzgF.jpeg\" alt=\"20251113_rg1iuzgF.jpeg\">\r\n<img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20251113_X26kBhHG.jpeg\" alt=\"20251113_X26kBhHG.jpeg\">', 12000.00, 5, 150, NULL, 'products/Borqv5loUH6tOXlc7W3M2TxTwpgXil2cZtAfMKGp.jpg', 1, '2025-11-23 06:16:42', '2025-11-23 06:16:42', 'products/tuwT5JCRV1GXdORa5Q2Oxfk0EY9LiFqXP8CANZUD.jpg', NULL, NULL),
(3, 5, 2, 'Set quà Scent & Sent', '<p><span style=\"background-color:rgb(255,255,255);color:rgb(29,33,41);font-size:15px;\"><span style=\"display:inline;float:none;font-family:\'Nunito-Regular\';font-style:normal;font-weight:400;letter-spacing:normal;text-align:justify;text-decoration-style:initial;text-decoration-thickness:initial;text-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;\">Set quà tặng bao gồm:</span></span></p><ul><li>1 Nến thơm hũ</li><li>1 Vòng tay set2</li><li>1 Thiệp</li><li>1 Bao túi quà</li></ul><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/Set-qua-Scent-amp-Sent_26B52F5A-220C-41C3-8FC3-B06600CB7A1F.jpg\" width=\"1200\" height=\"1200\" alt=\"Set-qua-Scent-amp-Sent_26B52F5A-220C-41C3-8FC3-B06600CB7A1F.jpg\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/Set-qua-Scent-amp-Sent_20250925_g9RuuttKz4.jpg\" width=\"1200\" height=\"1200\" alt=\"Set-qua-Scent-amp-Sent_20250925_g9RuuttKz4.jpg\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/Set-qua-Scent-amp-Sent_20250917_kTdJlXleak.jpg\" width=\"1200\" height=\"1200\" alt=\"Set-qua-Scent-amp-Sent_20250917_kTdJlXleak.jpg\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/Set-qua-Scent-amp-Sent_IMG_7565.JPG\" width=\"1200\" height=\"1200\" alt=\"Set-qua-Scent-amp-Sent_IMG_7565.JPG\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/Set-qua-Scent-amp-Sent_20250917_dj7WdNogpJ.jpg\" width=\"1200\" height=\"1200\" alt=\"Set-qua-Scent-amp-Sent_20250917_dj7WdNogpJ.jpg\"></figure>', 155000.00, 10, 100, NULL, 'products/dSSnnde1MuLMmnrWf3fT1Q3Lc0EueeR4Tjn9CB5R.jpg', 1, '2025-11-23 06:19:20', '2025-11-23 06:19:20', 'products/E0vsrnxSJcGP4oUgl36xQZUJr26E8P20O7DXjQOL.jpg', 'products/jzoZwfztxam3Na5Eh1QxZ6uWJQipCdbK1TNPCxYy.jpg', 'products/zit1NqQ1XOdTJZef7QIjEYoQfqvyI9bmdoXhtgeE.jpg'),
(4, 13, 2, 'B.040 Túi quà HLK heart cake 8x15x21 - Mix', '<p><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20251108_0NhrXYkX.jpeg\"><br></p>\r\n<p><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/20251108_Yc2Dde1NZZ.jpeg?v=1762570606\"><br></p>\r\n<p><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/20251108_Z42Xdmx2ub.jpeg?v=1762570595\"><br></p>', 11000.00, 0, 517, NULL, 'products/Y75iOiEWYN9drvr4hkO8DU1HwKkY38Rp6K6A0D80.jpg', 1, '2025-11-23 06:23:22', '2025-11-23 08:59:59', 'products/DcHKh2KEDwtoLljZJXturdZoxfVsJQTRQSs9Fvfm.jpg', 'products/xth8buzlhpewlR25QUcfWPOBs0ltXRaPi2gvmtnG.jpg', NULL),
(5, 8, 1, 'Vòng tay set2 Animals ocean star chuỗi hạt phối màu - Mix', '<p><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/20250917_zT7oYssvoN.jpeg?v=1758095949\" style=\"width: 1782.47px;\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/20250917_GEmXWX3Q5v.jpeg?v=1758095956\" style=\"width: 1782.47px;\"><br></p>', 65000.00, 5, 125, NULL, 'products/y8lYRhogH6D2d5cyw4Zo9Yjfu30Isoma9nBrpluh.jpg', 0, '2025-11-23 06:25:55', '2025-11-23 06:28:24', 'products/ntkGUldrwQ30kU4V0ZcpMdjB5qHVngDKuIW96TZi.jpg', NULL, NULL),
(6, 8, 4, 'A.806 Bộ móng tay giả đính chi tiết nổi Bow fruit heart kèm keo S156 set10 - Mix', '<p><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20250907_IvpMhgTi.jpg\" style=\"width: 1782.47px;\"><br></p>', 55000.00, 5, 120, NULL, 'products/Ca79cpi6SEENHCSiuTLZcXIE4o2DVmbnkOFHKOQb.jpg', 0, '2025-11-23 06:29:37', '2025-11-23 06:29:37', NULL, NULL, NULL),
(7, 6, 5, 'Hoa vải lẻ lông xù Basic flower 19cm', '<div class=\"content full clearfix\">\r\n                        <figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20251013_j51u7UPo.jpg\" width=\"1200\" height=\"1200\" alt=\"20251013_j51u7UPo.jpg\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20251013_jbTv3fqV.jpg\" width=\"1200\" height=\"1200\" alt=\"20251013_jbTv3fqV.jpg\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20251013_9pYCnmO2.jpg\" width=\"1200\" height=\"1200\" alt=\"20251013_9pYCnmO2.jpg\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20251013_3eXNlWL2.jpg\" width=\"1200\" height=\"1200\" alt=\"20251013_3eXNlWL2.jpg\"></figure>                    </div>', 60000.00, 10, 198, NULL, 'products/YxFNjoxeP7WYpxma4v7dcXrCAdndv25yS4cUZJuE.jpg', 1, '2025-11-23 06:31:35', '2025-11-23 08:59:59', 'products/mqTdSlKp7KM25aA5s5oYxxBn41q5gduDCScCbl4y.jpg', 'products/fm5e7AgcoA3PntZ3RHevyiuoZuJsK0bhhkAZG57M.jpg', 'products/WsWYT0H5bs1ciXLtWnBaC7ckzjcofQkhVKbLF5RY.jpg'),
(8, 11, 7, 'Đèn ngủ led Cute cat má hồng cao cấp cảm ứng sạc tích điện 10x11x12 - Mix', '<div class=\"content full clearfix\"><figure class=\"image\"><strong>Đèn ngủ LED Cute Cat má hồng cao cấp</strong> – thiết kế nhỏ gọn (10x11x12 cm), đáng yêu với hình mèo má hồng dễ thương. Đèn sử dụng <strong>cảm ứng thông minh</strong>, dễ dàng bật/tắt chỉ với một chạm. Tích hợp <strong>pin sạc tích điện tiện lợi</strong>, ánh sáng dịu nhẹ giúp tạo không gian ấm áp, thư giãn cho giấc ngủ và trang trí phòng thêm xinh xắn.</figure></div><div class=\"content full clearfix\"><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20250819_SHPaGBYG.JPG\" width=\"1200\" height=\"1200\" alt=\"20250819_SHPaGBYG.JPG\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20250819_IvrnPWBC.jpg\" width=\"1200\" height=\"1200\" alt=\"20250819_IvrnPWBC.jpg\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20250819_xkUXHSJU.JPG\" width=\"1200\" height=\"1200\" alt=\"20250819_xkUXHSJU.JPG\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20250819_wELvw2ka.JPG\" width=\"1200\" height=\"1200\" alt=\"20250819_wELvw2ka.JPG\"></figure>                    </div>', 250000.00, 10, 144, NULL, 'products/1SFnUg0KXrf5sd10WThQF6JuyXsSUYKRSEtEv2t8.jpg', 1, '2025-11-23 06:33:11', '2025-11-23 09:21:49', 'products/3MmOyzobW6ShFObvQYcffSXDiyXgzrP2xwsDvUQu.jpg', 'products/36mCJqwTa61O3zuYEZWZKikyRBlrCZ18eIbbo4pX.jpg', NULL),
(9, 5, 7, 'B.05C Móc khóa XM-25118646 - XX', '<div class=\"content full clearfix\">\r\n                        <figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20251122_nGZBSVEO.jpeg\" width=\"1200\" height=\"1200\" alt=\"20251122_nGZBSVEO.jpeg\"></figure><figure class=\"image\"><img src=\"https://pos.nvncdn.com/cba2a3-7534/ps/content/20251122_rYzr02b6.jpeg\" width=\"1200\" height=\"1200\" alt=\"20251122_rYzr02b6.jpeg\"></figure>                    </div>', 12000.00, 5, 116, NULL, 'products/A0aihJ3nWjFbxO1odfQ8UjyVerqIqpOTANXigisb.jpg', 0, '2025-11-23 08:57:22', '2025-11-23 09:22:38', 'products/0GW1FsANlkcPYbJWqhfw7gcgdYpfRDK9YUnEPdOq.jpg', NULL, NULL),
(10, 2, 2, 'A.805 Dán móng nail APP ANM-25118323 - XX', '<p><span style=\"color: rgb(29, 33, 41); font-family: Nunito-Bold;\">Hỗ trợ ship 20k cho đơn hàng từ 300k nội thành HN, HCM</span><br style=\"color: rgb(29, 33, 41); font-family: Nunito-Bold;\"><span style=\"color: rgb(29, 33, 41); font-family: Nunito-Bold;\">Hỗ trợ ship 30k cho đơn hàng từ 500k các khu vực khác</span></p>', 250000.00, 5, 100, NULL, 'products/QR1lU1EHFcYyvj1yFW5aud90NAG18I8sGjpT7XNZ.jpg', 1, '2025-11-23 09:28:09', '2025-11-23 09:28:09', 'products/vOPskm5tE7fx9smu5uFDZzDef1ozwGoYNYLicD0q.jpg', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `depth` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`id`, `name`, `slug`, `description`, `parent_id`, `depth`, `created_at`, `updated_at`) VALUES
(1, 'Quà tặng', 'qua-tang', '...', NULL, 1, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(2, 'Trang điểm', 'trang-diem', '...', NULL, 1, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(3, 'Phụ kiện', 'phu-kien', '...', NULL, 1, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(4, 'Trang trí', 'trang-tri', '...', NULL, 1, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(5, 'Quà yêu thương', 'qua-yeu-thuong', 'Animi quis asperiores tempore odit voluptates possimus.', 1, 2, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(6, 'Hoa', 'hoa', 'Tempore impedit pariatur qui natus aut.', 1, 2, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(7, 'Phụ kiện gói quà', 'phu-kien-goi-qua', 'Ut ex recusandae illum est sed dicta sunt.', 1, 2, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(8, 'Trang sức', 'trang-suc', 'Occaecati ea quibusdam maxime adipisci dolorem nisi.', 3, 2, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(9, 'Phụ kiện tóc', 'phu-kien-toc', 'Nihil aut ut quasi quia.', 3, 2, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(10, 'Mũ nón', 'mu-non', 'Et atque autem est a temporibus laudantium in.', 3, 2, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(11, 'Đèn led/đèn ngủ', 'den-led', 'Deserunt dolores ea consectetur quia illum.', 4, 2, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(12, 'Chuông gió', 'chuong-gio', 'Tempore vero voluptate numquam earum.', 4, 2, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(13, 'Hộp quà', 'hop-qua', 'Voluptatibus laudantium sit consectetur.', 7, 3, '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(14, 'Thiệp xinh', 'thiep', 'Qui culpa iure harum at nulla.', 7, 3, '2025-11-22 16:13:32', '2025-11-22 16:13:32');

-- --------------------------------------------------------

--
-- Table structure for table `product_reviews`
--

CREATE TABLE `product_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `order_item_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_reviews`
--

INSERT INTO `product_reviews` (`id`, `order_id`, `order_item_id`, `product_id`, `user_id`, `rating`, `comment`, `created_at`, `updated_at`) VALUES
(1, 2, 4, 4, 7, 5, 'đẹp', '2025-11-23 09:08:46', '2025-11-23 09:08:46');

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
(1, 'Quản trị viên', 'admin@gmail.com', NULL, '$2y$10$C0uByj5P9LQKu5KZvBqEoeTsHsoSgxJsQovOoeTQ5Y.u2LgTo8ErK', 'admin', 'EI9FIJQZOwgeYu5CgT5zeYXsaGhA8uEBHs73Pn3DSxC26VgaoZoaqClER279', '2025-11-22 16:13:30', '2025-11-22 16:13:30'),
(2, 'Bác. Mẫn Huyền Vũ', 'ha.dien@example.org', '2025-11-22 16:13:30', '$2y$10$c9uO/chXuJoyfa/jxcaCGO50X/UQ4pdx3cp1pA3BrRmdwrPMq8n0a', 'user', 'n9svINvhJM', '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(3, 'Vương Hồ Thọ', 'giang41@example.com', '2025-11-22 16:13:31', '$2y$10$dv0uoEK8M2aRbpo3x/1Xa.7bjrjvosgd7bprrGer6lx58PlDpTZFS', 'user', '3NRVQLeAY2', '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(4, 'Em. Kiều Lệ', 'nhi.thao@example.com', '2025-11-22 16:13:31', '$2y$10$i1NWTz9FMbnBopFLJ735y.F6ZOwkybcNw4shwbKIy0SvkHZdlH17u', 'user', 'e44xHISCnr', '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(5, 'Bình Thảo', 'bien.triet@example.com', '2025-11-22 16:13:31', '$2y$10$UR3nqRLT33wg1DeAOBQuRuXcZI8JpGK21itnNefRt.Rntah6s3kl2', 'user', 'GVWXQtXUQG', '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(6, 'Tôn An', 'thuan.dau@example.net', '2025-11-22 16:13:31', '$2y$10$EdA5S5fKL11.zYjEgD81K.D5fEAv8MTzX6iGX7ADyPTbEvTunE7CW', 'user', 'FrIPEliB7R', '2025-11-22 16:13:32', '2025-11-22 16:13:32'),
(7, 'Trần Thị Ngọc Huyền', 'huyenit200x@gmail.com', NULL, '$2y$10$FTnh65n0KaKbuls.8QwD5eYWYDRzeX3fGR4uJwf.0Jqbjy80T3kw6', 'user', NULL, '2025-11-23 08:58:48', '2025-11-23 08:58:48'),
(8, 'Minh Quang', 'hanh.dien@example.org', NULL, '$2y$10$Rrd1xxsBCw7n4avWZT9OGumjLuEWTNBH84x6cGtBA5whfCy3wxW3O', 'user', NULL, '2025-11-23 09:20:22', '2025-11-23 09:20:22'),
(9, 'ngọc huyền', 'ngochuyen@gmail.com', NULL, '$2y$10$Zj5qYdJHKBxDW8VaxMzOWOknySPDHLWqoxAalofB0MiJeFgzsHbTq', 'user', NULL, '2025-11-23 09:21:20', '2025-11-23 09:21:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_slug_unique` (`slug`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_user_id_foreign` (`user_id`),
  ADD KEY `comments_commentable_type_commentable_id_index` (`commentable_type`,`commentable_id`),
  ADD KEY `comments_parent_id_foreign` (`parent_id`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `posts_post_category_id_foreign` (`post_category_id`);

--
-- Indexes for table `post_categories`
--
ALTER TABLE `post_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `post_categories_slug_unique` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_product_category_id_foreign` (`product_category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_categories_slug_unique` (`slug`),
  ADD KEY `product_categories_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_reviews_order_item_id_unique` (`order_item_id`),
  ADD KEY `product_reviews_order_id_foreign` (`order_id`),
  ADD KEY `product_reviews_product_id_foreign` (`product_id`),
  ADD KEY `product_reviews_user_id_foreign` (`user_id`),
  ADD KEY `product_reviews_rating_index` (`rating`);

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
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `post_categories`
--
ALTER TABLE `post_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `product_reviews`
--
ALTER TABLE `product_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_post_category_id_foreign` FOREIGN KEY (`post_category_id`) REFERENCES `post_categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_product_category_id_foreign` FOREIGN KEY (`product_category_id`) REFERENCES `product_categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD CONSTRAINT `product_categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `product_categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD CONSTRAINT `product_reviews_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_reviews_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
