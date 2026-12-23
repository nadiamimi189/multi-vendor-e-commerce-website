-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2026 at 11:58 AM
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
-- Database: `multiecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `role` varchar(20) DEFAULT NULL,
  `action` varchar(80) NOT NULL,
  `details` varchar(500) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`id`, `user_id`, `role`, `action`, `details`, `ip`, `created_at`) VALUES
(1, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-16 10:53:04'),
(2, 13, 'customer', 'password_reset', 'Required password change completed', '::1', '2026-12-19 20:22:30'),
(3, 14, 'customer', 'login', 'Customer signed in', '::1', '2026-12-19 20:24:07'),
(4, 15, 'customer', 'login', 'Customer signed in', '::1', '2026-12-19 20:59:28'),
(5, 17, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-19 20:59:30'),
(6, 16, 'admin', 'login', 'Admin signed in', '::1', '2026-12-19 20:59:34'),
(7, 1, 'admin', 'password_set', 'reset', '::1', '2026-12-19 21:00:47'),
(8, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-19 21:00:53'),
(9, 18, 'customer', 'login', 'Customer signed in', '::1', '2026-12-19 21:27:55'),
(10, 19, 'customer', 'login', 'Customer signed in', '::1', '2026-12-19 21:33:14'),
(11, 20, 'admin', 'login', 'Admin signed in', '::1', '2026-12-19 21:47:56'),
(12, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-19 21:48:26'),
(13, 20, 'admin', 'login', 'Admin signed in', '::1', '2026-12-19 21:49:11'),
(14, 20, 'admin', 'login', 'Admin signed in', '::1', '2026-12-19 21:50:50'),
(15, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 01:19:16'),
(16, 1, 'admin', 'vendor_deleted', 'Beauty Mart', '::1', '2026-12-20 01:28:46'),
(17, 1, 'admin', 'vendor_deleted', 'TechWorld Store', '::1', '2026-12-20 01:29:01'),
(18, 1, 'admin', 'password_set', 'reset', '::1', '2026-12-20 01:37:45'),
(19, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 01:50:59'),
(20, 1, 'admin', 'vendor_deleted', 'Fashion Hub', '::1', '2026-12-20 01:51:23'),
(21, 5, 'vendor', 'password_reset', 'Required password change completed', '::1', '2026-12-20 01:53:22'),
(22, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 02:16:07'),
(23, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-20 02:35:26'),
(24, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 02:36:04'),
(25, 7, 'customer', 'password_reset', 'Required password change completed', '::1', '2026-12-20 02:40:44'),
(26, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 02:46:06'),
(27, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 10:30:42'),
(28, 4, 'vendor', 'password_reset', 'Required password change completed', '::1', '2026-12-20 10:55:09'),
(29, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-20 11:07:20'),
(30, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 11:14:03'),
(31, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-20 12:41:14'),
(32, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 12:45:47'),
(33, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-20 13:04:41'),
(34, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 13:07:59'),
(35, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-20 13:09:23'),
(36, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-20 13:09:48'),
(37, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-21 13:48:29'),
(38, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-21 14:04:59'),
(39, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-21 14:05:21'),
(40, 7, 'customer', 'login', 'Customer signed in', '::1', '2026-12-21 14:29:57'),
(41, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-21 14:30:36'),
(42, 1, 'admin', 'application_approved', 'Fabisu', '::1', '2026-12-21 14:34:09'),
(43, 7, 'customer', 'login', 'Customer signed in', '::1', '2026-12-21 14:44:18'),
(44, 7, 'customer', 'login', 'Customer signed in', '::1', '2026-12-21 16:35:43'),
(45, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-21 16:43:33'),
(46, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-22 11:50:03'),
(47, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-22 13:16:55'),
(48, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-22 13:25:55'),
(49, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-22 13:32:43'),
(50, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-22 13:34:06'),
(51, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-22 13:41:43'),
(52, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-22 13:42:17'),
(53, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-22 13:50:44'),
(54, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-22 13:51:22'),
(55, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-22 14:03:11'),
(56, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-23 10:24:10'),
(57, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-23 10:29:46'),
(58, 5, 'vendor', 'login', 'Vendor signed in', '::1', '2026-12-23 10:43:50'),
(59, 1, 'admin', 'login', 'Admin signed in', '::1', '2026-12-23 13:15:00'),
(60, 7, 'customer', 'login', 'Customer signed in', '::1', '2026-12-23 13:18:46');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(10) UNSIGNED NOT NULL,
  `position` enum('hero','promo') NOT NULL DEFAULT 'hero',
  `title` varchar(150) NOT NULL,
  `highlight` varchar(150) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `chips` varchar(255) DEFAULT NULL,
  `button_text` varchar(40) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `art` varchar(120) DEFAULT NULL,
  `bg_from` varchar(9) NOT NULL DEFAULT '#5b21b6',
  `bg_to` varchar(9) NOT NULL DEFAULT '#7c3aed',
  `dark_text` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `position`, `title`, `highlight`, `subtitle`, `chips`, `button_text`, `link`, `image`, `art`, `bg_from`, `bg_to`, `dark_text`, `sort_order`, `active`) VALUES
(1, 'hero', 'Shop from', 'Multiple Trusted Sellers at One Place!', '', 'Wide Seller Network,Secure Payment,Fast Delivery', 'Shop Now', 'shop.php', 'cac5ef49ada93bf72f0d0052.png', 'bi-headphones,bi-camera,bi-smartwatch', '#2563eb', '#1d4ed8', 0, 1, 1),
(2, 'hero', 'Flash Sale is live', 'Up to 40% off top gadgets', 'Limited stock from verified sellers.', 'Genuine Products,Easy Returns', 'See Flash Deals', 'shop.php?view=flash', '44028e6ce46c3137ae6841bd.png', 'bi-lightning-charge-fill,bi-phone,bi-battery-charging', '#2563eb', '#1d4ed8', 0, 2, 1),
(3, 'hero', 'Sell on Multi Shop', 'Open your own store today', 'Reach thousands of buyers. Simple tools, clear profit reports.', '', 'Request to Join', 'become-seller.php', '94ac9acfa3715c6dc616c84c.png', 'bi-shop,bi-graph-up-arrow,bi-wallet2', '#2563eb', '#1d4ed8', 1, 3, 1),
(6, 'hero', 'shop', '', '', '', 'Shop Now', 'shop.php', '26ee8ade52d91bc3b0c860f3.png', '', '#2563eb', '#1d4ed8', 0, 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `logo`, `active`) VALUES
(1, 'Sony', 'sony', 'b3bc28d161e5105dbb61aaf3.png', 1),
(2, 'Apple', 'apple', 'c30469d481f8b02e91b63c42.png', 1),
(3, 'Samsung', 'samsung', 'fff52f74b7b2c75e466d82c8.png', 1),
(4, 'ASUS', 'asus', NULL, 1),
(5, 'Casio', 'casio', NULL, 1),
(6, 'Xiaomi', 'xiaomi', NULL, 1),
(7, 'Nike', 'nike', '57e9427acafa2c79fce1fda8.png', 1),
(8, 'Adidas', 'adidas', NULL, 1),
(9, 'Logitech', 'logitech', NULL, 1),
(10, 'Anker', 'anker', NULL, 1),
(11, 'Philips', 'philips', NULL, 1),
(12, 'Dior', 'dior', '867dcb1dc4f083336fe9957d.png', 1),
(13, 'Local Brand', 'local-brand', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `parent_id` int(10) UNSIGNED DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `icon` varchar(40) NOT NULL DEFAULT 'bi-tag',
  `color` varchar(9) NOT NULL DEFAULT '#7c3aed',
  `image` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `is_trending` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `icon`, `color`, `image`, `sort_order`, `active`, `is_trending`) VALUES
(1, NULL, 'Electronics', 'electronics', 'bi-laptop', '#2563eb', NULL, 1, 1, 0),
(2, NULL, 'Fashion', 'fashion', 'bi-handbag', '#e11d48', NULL, 2, 1, 1),
(3, NULL, 'Mobiles & Accessories', 'mobiles', 'bi-phone', '#0891b2', NULL, 3, 1, 0),
(4, NULL, 'Home & Living', 'home-living', 'bi-house-heart', '#d97706', NULL, 4, 1, 0),
(5, NULL, 'Beauty & Personal Care', 'beauty', 'bi-flower1', '#c026d3', NULL, 5, 1, 0),
(6, NULL, 'Health & Wellness', 'health', 'bi-heart-pulse', '#dc2626', NULL, 6, 1, 0),
(7, NULL, 'Sports & Outdoors', 'sports', 'bi-dribbble', '#16a34a', NULL, 7, 1, 0),
(8, NULL, 'Books & Stationery', 'books', 'bi-book', '#b45309', NULL, 8, 1, 0),
(9, NULL, 'Toys & Baby', 'toys-baby', 'bi-balloon-heart', '#ea580c', NULL, 9, 1, 0),
(10, NULL, 'Automotive', 'automotive', 'bi-car-front', '#4f46e5', NULL, 10, 1, 0),
(11, 3, 'Smartphones', 'smartphones', 'bi-phone-fill', '#7c3aed', NULL, 11, 1, 0),
(12, 1, 'Laptops', 'laptops', 'bi-laptop-fill', '#2563eb', NULL, 12, 1, 0),
(13, 1, 'Headphones', 'headphones', 'bi-headphones', '#6d28d9', NULL, 13, 1, 0),
(14, 1, 'Smart Watches', 'smart-watches', 'bi-smartwatch', '#0f766e', NULL, 14, 1, 0),
(15, 1, 'Computer Accessories', 'computer-accessories', 'bi-keyboard', '#475569', NULL, 15, 1, 0),
(16, 2, 'Men\'s Fashion', 'mens-fashion', 'bi-person-standing', '#1d4ed8', NULL, 16, 1, 0),
(17, 2, 'Women\'s Fashion', 'womens-fashion', 'bi-person-standing-dress', '#db2777', NULL, 17, 1, 0),
(18, 4, 'Home Appliances', 'home-appliances', 'bi-cup-hot', '#64748b', NULL, 18, 1, 0),
(19, 4, 'Furniture', 'furniture', 'bi-lamp', '#b45309', NULL, 19, 1, 1),
(20, 5, 'Beauty Care', 'beauty-care', 'bi-stars', '#c026d3', NULL, 20, 1, 0),
(21, 7, 'Sports Gear', 'sports-gear', 'bi-trophy', '#16a34a', NULL, 21, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `type` enum('percent','fixed') NOT NULL DEFAULT 'percent',
  `value` decimal(10,2) NOT NULL,
  `min_order` decimal(12,2) NOT NULL DEFAULT 0.00,
  `max_discount` decimal(12,2) DEFAULT NULL,
  `usage_limit` int(10) UNSIGNED DEFAULT NULL,
  `used_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `starts_at` date DEFAULT NULL,
  `expires_at` date DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `type`, `value`, `min_order`, `max_discount`, `usage_limit`, `used_count`, `starts_at`, `expires_at`, `active`) VALUES
(1, 'WELCOME10', 'percent', 10.00, 1000.00, 500.00, 500, 0, NULL, '2027-03-15', 1),
(2, 'SAVE200', 'fixed', 200.00, 2500.00, NULL, NULL, 0, NULL, '2027-02-13', 1);

-- --------------------------------------------------------

--
-- Table structure for table `email_log`
--

CREATE TABLE `email_log` (
  `id` int(10) UNSIGNED NOT NULL,
  `to_email` varchar(190) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `body` mediumtext DEFAULT NULL,
  `status` enum('sent','failed') NOT NULL,
  `error` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `email_log`
--

INSERT INTO `email_log` (`id`, `to_email`, `subject`, `body`, `status`, `error`, `created_at`) VALUES
(1, 'mdjhk19@gmail.com', 'Reset your password', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Reset your password</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Jahid, we received a request to reset your password. This link works for 2 hours. If you did not ask for this, you can ignore this email.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/reset-password.php?token=927ee9c716579030f8d1327a6496ab37904c610a94e23ce9\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Choose a new password</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/reset-password.php?token=927ee9c716579030f8d1327a6496ab37904c610a94e23ce9</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'failed', 'Could not instantiate mail function.', '2026-12-19 20:25:55'),
(2, 'mdjhk19@gmail.com', 'Reset your password', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Reset your password</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Jahid, we received a request to reset your password. This link works for 2 hours. If you did not ask for this, you can ignore this email.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/reset-password.php?token=cd97ccf536522e377bbfeddc1be75de1032c24060b516858\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Choose a new password</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/reset-password.php?token=cd97ccf536522e377bbfeddc1be75de1032c24060b516858</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-19 21:00:08'),
(3, 'mdjhk19@gmail.com', 'Reset your password', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Reset your password</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Jahid, we received a request to reset your password. This link works for 2 hours. If you did not ask for this, you can ignore this email.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/reset-password.php?token=696414c9fc4d8ab93755a5edd0a3d68223259a88fb8497cf\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Choose a new password</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/reset-password.php?token=696414c9fc4d8ab93755a5edd0a3d68223259a88fb8497cf</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 01:32:07'),
(4, 'mdjhk19@gmail.com', 'Reset your password', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Reset your password</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Jahid, we received a request to reset your password. This link works for 2 hours. If you did not ask for this, you can ignore this email.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/reset-password.php?token=7082ffd26fec1ae35875db46ce9637e6fc896f092a1dd2e8\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Choose a new password</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/reset-password.php?token=7082ffd26fec1ae35875db46ce9637e6fc896f092a1dd2e8</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 01:32:16'),
(5, 'mdjhk19@gmail.com', 'Reset your password', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Reset your password</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Jahid, we received a request to reset your password. This link works for 2 hours. If you did not ask for this, you can ignore this email.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/reset-password.php?token=c6e9169c69c3f28cd5d59f74951dc61c472a2f38aa11e6d6\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Choose a new password</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/reset-password.php?token=c6e9169c69c3f28cd5d59f74951dc61c472a2f38aa11e6d6</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 01:33:29'),
(6, 'mdjhk19@gmail.com', 'Your password reset verification code', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Password reset verification</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Jahid, use this verification code to reset your password:</p><p style=\"font-size:28px;font-weight:700;letter-spacing:6px;color:#2563eb\">922476</p><p>This code expires in 15 minutes. If you did not request it, ignore this email.</p></div></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 01:36:55'),
(7, 'mdjhk19@gmail.com', 'Payout request: Gadget Point', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">New payout request</h2><div style=\"font-size:15px;line-height:1.65\"><p><b>Gadget Point</b> requested <b>৳98,697.00</b> via bkash (01711-000000).</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/admin/payouts.php\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Review request</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/admin/payouts.php</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 02:35:53'),
(8, 'jahidkhanboss2712@gmail.com', 'Order MS2612208741A received', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order MS2612208741A confirmed</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, thanks for your order! We have sent it to the sellers.</p><table width=\"100%\" style=\"font-size:14px\"><tr><td style=\"padding:6px 0\">Power Bank 20000mAh &times; 1</td><td align=\"right\">৳2,390.00</td></tr><tr><td style=\"padding:6px 0\">Bluetooth Speaker (Waterproof) &times; 1</td><td align=\"right\">৳4,990.00</td></tr><tr><td style=\"padding-top:10px;border-top:1px solid #eee\">Shipping</td><td align=\"right\" style=\"border-top:1px solid #eee\">৳0.00</td></tr><tr><td><b>Total</b></td><td align=\"right\"><b>৳7,380.00</b></td></tr></table><p>Payment: Cash on Delivery</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS2612208741A\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS2612208741A</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 12:39:08'),
(9, 'gadgetpoint@demo.test', 'New order MS2612208741A', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">You have a new order</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Sabbir Ahmed, order <b>MS2612208741A</b> contains items from your store. Open your vendor panel to confirm and ship it.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/vendor/orders.php\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Open vendor panel</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/vendor/orders.php</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 12:39:16'),
(10, 'jahidkhanboss2712@gmail.com', 'Order MS2612208741A is processing', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order update</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, your order <b>MS2612208741A</b> is now <b>processing</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS2612208741A\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS2612208741A</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 12:44:02'),
(11, 'jahidkhanboss2712@gmail.com', 'Order MS2612208741A is shipped', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order update</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, your order <b>MS2612208741A</b> is now <b>shipped</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS2612208741A\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS2612208741A</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 12:44:42'),
(12, 'jahidkhanboss2712@gmail.com', 'Order MS2612208741A is completed', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order update</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, your order <b>MS2612208741A</b> is now <b>completed</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS2612208741A\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS2612208741A</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 12:45:04'),
(13, 'jahidkhanboss2712@gmail.com', 'Order MS261220D8913 received', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order MS261220D8913 confirmed</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, thanks for your order! We have sent it to the sellers.</p><table width=\"100%\" style=\"font-size:14px\"><tr><td style=\"padding:6px 0\">Casio Analog Watch &times; 1</td><td align=\"right\">৳2,190.00</td></tr><tr><td style=\"padding-top:10px;border-top:1px solid #eee\">Shipping</td><td align=\"right\" style=\"border-top:1px solid #eee\">৳60.00</td></tr><tr><td><b>Total</b></td><td align=\"right\"><b>৳2,250.00</b></td></tr></table><p>Payment: Cash on Delivery</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS261220D8913\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS261220D8913</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 13:03:54'),
(14, 'gadgetpoint@demo.test', 'New order MS261220D8913', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">You have a new order</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Sabbir Ahmed, order <b>MS261220D8913</b> contains items from your store. Open your vendor panel to confirm and ship it.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/vendor/orders.php\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Open vendor panel</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/vendor/orders.php</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 13:03:59'),
(15, 'jahidkhanboss2712@gmail.com', 'Order MS261220D8913 is processing', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order update</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, your order <b>MS261220D8913</b> is now <b>processing</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS261220D8913\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS261220D8913</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 13:05:33'),
(16, 'jahidkhanboss2712@gmail.com', 'Order MS261220D8913 is shipped', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order update</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, your order <b>MS261220D8913</b> is now <b>shipped</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS261220D8913\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS261220D8913</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 13:07:20'),
(17, 'jahidkhanboss2712@gmail.com', 'Order MS261220D8913 is completed', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order update</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, your order <b>MS261220D8913</b> is now <b>completed</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS261220D8913\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS261220D8913</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-20 13:09:36'),
(18, 'faabishu@gmail.com', 'We received your seller application (APP-8676C8)', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Application received</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi susmi, thanks for applying to sell on Mim Shop. Your reference number is <b>APP-8676C8</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/application-status.php?ref=APP-8676C8\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Check application status</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/application-status.php?ref=APP-8676C8</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-21 14:32:55'),
(19, 'mdjhk19@gmail.com', 'New seller application: Fabisu', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">New seller application</h2><div style=\"font-size:15px;line-height:1.65\"><p><b>Fabisu</b> (susmi) has asked to join the marketplace.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/admin/application.php?id=2\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Review application</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/admin/application.php?id=2</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-21 14:33:12'),
(20, 'faabishu@gmail.com', 'Confirmed: your seller account on Mim Shop', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Your seller account is confirmed</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi susmi,</p><p>Great news — your request to sell on <b>Mim Shop</b> has been <b>approved</b> by the super admin. Your store <b>Fabisu</b> is ready.</p><p>Your sign-in email is <b>faabishu@gmail.com</b>. Click the button below to set your password (the link is valid for 72 hours), then sign in to your vendor panel to add products.</p><p style=\"font-size:13px;color:#6b7280\">Marketplace commission on your sales: <b>5%</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/reset-password.php?token=df53ca4741714f3988a8b7a9a414f58075368239be483d27\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Set my password</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/reset-password.php?token=df53ca4741714f3988a8b7a9a414f58075368239be483d27</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-21 14:34:09'),
(21, 'jahidkhanboss2712@gmail.com', 'Order MS2612220730B received', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order MS2612220730B confirmed</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, thanks for your order! We have sent it to the sellers.</p><table width=\"100%\" style=\"font-size:14px\"><tr><td style=\"padding:6px 0\">Asus laptop &times; 1</td><td align=\"right\">৳25,000.00</td></tr><tr><td style=\"padding-top:10px;border-top:1px solid #eee\">Shipping</td><td align=\"right\" style=\"border-top:1px solid #eee\">৳0.00</td></tr><tr><td><b>Total</b></td><td align=\"right\"><b>৳25,000.00</b></td></tr></table><p>Payment: Cash on Delivery</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS2612220730B\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS2612220730B</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-22 13:13:30'),
(22, 'gadgetpoint@demo.test', 'New order MS2612220730B', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">You have a new order</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Sabbir Ahmed, order <b>MS2612220730B</b> contains items from your store. Open your vendor panel to confirm and ship it.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/vendor/orders.php\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Open vendor panel</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/vendor/orders.php</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-22 13:13:36'),
(23, 'jahidkhanboss2712@gmail.com', 'Order MS2612227BDE1 received', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order MS2612227BDE1 confirmed</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, thanks for your order! We have sent it to the sellers.</p><table width=\"100%\" style=\"font-size:14px\"><tr><td style=\"padding:6px 0\">Casio Analog Watch &times; 1</td><td align=\"right\">৳2,190.00</td></tr><tr><td style=\"padding-top:10px;border-top:1px solid #eee\">Shipping</td><td align=\"right\" style=\"border-top:1px solid #eee\">৳60.00</td></tr><tr><td><b>Total</b></td><td align=\"right\"><b>৳2,250.00</b></td></tr></table><p>Payment: Cash on Delivery</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS2612227BDE1\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS2612227BDE1</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-22 13:14:25'),
(24, 'gadgetpoint@demo.test', 'New order MS2612227BDE1', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">You have a new order</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Sabbir Ahmed, order <b>MS2612227BDE1</b> contains items from your store. Open your vendor panel to confirm and ship it.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/vendor/orders.php\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Open vendor panel</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/vendor/orders.php</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-22 13:14:31'),
(25, 'jahidkhanboss2712@gmail.com', 'Order MS261222C0970 received', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order MS261222C0970 confirmed</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, thanks for your order! We have sent it to the sellers.</p><table width=\"100%\" style=\"font-size:14px\"><tr><td style=\"padding:6px 0\">Bluetooth Speaker (Waterproof) &times; 37</td><td align=\"right\">৳184,630.00</td></tr><tr><td style=\"padding-top:10px;border-top:1px solid #eee\">Shipping</td><td align=\"right\" style=\"border-top:1px solid #eee\">৳60.00</td></tr><tr><td><b>Total</b></td><td align=\"right\"><b>৳184,690.00</b></td></tr></table><p>Payment: Cash on Delivery</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS261222C0970\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS261222C0970</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-22 13:32:11');
INSERT INTO `email_log` (`id`, `to_email`, `subject`, `body`, `status`, `error`, `created_at`) VALUES
(26, 'gadgetpoint@demo.test', 'New order MS261222C0970', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">You have a new order</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Sabbir Ahmed, order <b>MS261222C0970</b> contains items from your store. Open your vendor panel to confirm and ship it.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/vendor/orders.php\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Open vendor panel</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/vendor/orders.php</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-22 13:32:16'),
(27, 'jahidkhanboss2712@gmail.com', 'Order MS261222C0970 is processing', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order update</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, your order <b>MS261222C0970</b> is now <b>processing</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS261222C0970\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS261222C0970</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-22 13:33:06'),
(28, 'jahidkhanboss2712@gmail.com', 'Order MS261222C0970 is shipped', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order update</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, your order <b>MS261222C0970</b> is now <b>shipped</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS261222C0970\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS261222C0970</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-22 13:33:20'),
(29, 'jahidkhanboss2712@gmail.com', 'Order MS261222C0970 is completed', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order update</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi TALENT BANGLA LTD, your order <b>MS261222C0970</b> is now <b>completed</b>.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS261222C0970\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS261222C0970</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-22 13:33:27'),
(30, 'jahidkhanboss2@gmail.com', 'Order MS261223A366F received', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order MS261223A366F confirmed</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi jahid, thanks for your order! We have sent it to the sellers.</p><table width=\"100%\" style=\"font-size:14px\"><tr><td style=\"padding:6px 0\">USB-C Fast Charger 65W &times; 50</td><td align=\"right\">৳99,500.00</td></tr><tr><td style=\"padding-top:10px;border-top:1px solid #eee\">Shipping</td><td align=\"right\" style=\"border-top:1px solid #eee\">৳60.00</td></tr><tr><td><b>Total</b></td><td align=\"right\"><b>৳99,560.00</b></td></tr></table><p>Payment: Cash on Delivery</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS261223A366F\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS261223A366F</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-23 10:23:50'),
(31, 'gadgetpoint@demo.test', 'New order MS261223A366F', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">You have a new order</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Sabbir Ahmed, order <b>MS261223A366F</b> contains items from your store. Open your vendor panel to confirm and ship it.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/vendor/orders.php\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Open vendor panel</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/vendor/orders.php</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-23 10:23:56'),
(32, 'customer1@demo.test', 'Order MS26122390291 received', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">Order MS26122390291 confirmed</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Ayesha Siddika, thanks for your order! We have sent it to the sellers.</p><table width=\"100%\" style=\"font-size:14px\"><tr><td style=\"padding:6px 0\">USB-C Fast Charger 65W &times; 10</td><td align=\"right\">৳19,900.00</td></tr><tr><td style=\"padding-top:10px;border-top:1px solid #eee\">Shipping</td><td align=\"right\" style=\"border-top:1px solid #eee\">৳60.00</td></tr><tr><td><b>Total</b></td><td align=\"right\"><b>৳19,960.00</b></td></tr></table><p>Payment: Cash on Delivery</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/track-order.php?no=MS26122390291\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Track your order</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/track-order.php?no=MS26122390291</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-23 13:45:30'),
(33, 'gadgetpoint@demo.test', 'New order MS26122390291', '<!doctype html><html><body style=\"margin:0;background:#fff;font-family:Segoe UI,Arial,sans-serif;color:#252525\"><table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\"><tr><td align=\"center\" style=\"padding:28px 12px\"><table width=\"580\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:580px;background:#fff;border:1px solid #dbeafe;border-radius:14px;overflow:hidden\"><tr><td style=\"background:#071c3e;padding:22px 30px\"><table cellpadding=\"0\" cellspacing=\"0\"><tr><td style=\"width:72px\"><img src=\"http://localhost/e-commerce/uploads/mimshop-logo.png\" alt=\"Mim Shop\" style=\"display:block;width:72px;height:72px;object-fit:contain;border-radius:8px\"></td><td style=\"padding-left:12px;color:#fff;font-size:24px;font-weight:700\">Mim Shop</td></tr></table></td></tr><tr><td style=\"padding:30px\"><h2 style=\"margin:0 0 14px;font-size:20px\">You have a new order</h2><div style=\"font-size:15px;line-height:1.65\"><p>Hi Sabbir Ahmed, order <b>MS26122390291</b> contains items from your store. Open your vendor panel to confirm and ship it.</p></div><p style=\"margin:26px 0\"><a href=\"http://localhost/e-commerce/vendor/orders.php\" style=\"background:#2563eb;color:#fff;text-decoration:none;padding:13px 26px;border-radius:8px;font-weight:600;display:inline-block\">Open vendor panel</a></p><p style=\"font-size:12px;color:#6b7280\">If the button does not work, copy this link into your browser:<br><span style=\"word-break:break-all\">http://localhost/e-commerce/vendor/orders.php</span></p></td></tr><tr><td style=\"padding:16px 30px;background:#eff6ff;font-size:12px;color:#6b7280\">&copy; 2026 Mim Shop. This is an automated message.</td></tr></table></td></tr></table></body></html>', 'sent', '', '2026-12-23 13:45:37');

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(10) UNSIGNED NOT NULL,
  `ip` varchar(45) NOT NULL,
  `ident` varchar(190) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_attempts`
--

INSERT INTO `login_attempts` (`id`, `ip`, `ident`, `created_at`) VALUES
(14, '::1', 'admin@drynutri.com', '2026-12-19 20:41:47'),
(16, '::1', 'artsbd.com@gmail.com', '2026-12-19 20:44:14'),
(17, '::1', 'artsbd.com@gmail.com', '2026-12-19 20:45:25'),
(18, '::1', 'artsbd.com@gmail.com', '2026-12-19 20:45:33'),
(19, '::1', 'artsbd.com@gmail.com', '2026-12-19 20:46:04'),
(20, '::1', 'artsbd.com@gmail.com', '2026-12-19 20:46:15'),
(21, '::1', 'artsbd.com@gmail.com', '2026-12-19 20:54:39'),
(22, '::1', 'artsbd.com@gmail.com', '2026-12-19 20:59:56');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter`
--

CREATE TABLE `newsletter` (
  `id` int(10) UNSIGNED NOT NULL,
  `email` varchar(190) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `newsletter`
--

INSERT INTO `newsletter` (`id`, `email`, `created_at`) VALUES
(1, 'newsfan@demo.test', '2026-12-15 18:12:32'),
(2, 'shopper@demo.test', '2026-12-15 18:12:32');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_no` varchar(20) NOT NULL,
  `customer_id` int(10) UNSIGNED DEFAULT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(80) DEFAULT NULL,
  `zone` enum('inside','outside') NOT NULL DEFAULT 'inside',
  `subtotal` decimal(12,2) NOT NULL,
  `shipping` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total` decimal(12,2) NOT NULL,
  `coupon_code` varchar(40) DEFAULT NULL,
  `payment_method` varchar(20) NOT NULL DEFAULT 'cod',
  `payment_status` enum('unpaid','paid','refunded') NOT NULL DEFAULT 'unpaid',
  `payment_ref` varchar(80) DEFAULT NULL,
  `status` enum('pending','processing','shipped','completed','cancelled') NOT NULL DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_no`, `customer_id`, `name`, `email`, `phone`, `address`, `city`, `zone`, `subtotal`, `shipping`, `discount`, `total`, `coupon_code`, `payment_method`, `payment_status`, `payment_ref`, `status`, `notes`, `created_at`) VALUES
(1, 'MS261215DF402', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 3990.00, 60.00, 0.00, 4050.00, NULL, 'bkash', 'paid', NULL, 'cancelled', NULL, '2026-10-27 12:31:18'),
(2, 'MS261215C0532', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 6160.00, 60.00, 0.00, 6220.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-11-25 08:30:19'),
(3, 'MS261215E1F85', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 51270.00, 60.00, 0.00, 51330.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-12-01 21:12:30'),
(4, 'MS2612153A8CD', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 3570.00, 60.00, 0.00, 3630.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-18 01:43:59'),
(5, 'MS261215FCF91', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 2390.00, 120.00, 0.00, 2510.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-23 21:05:41'),
(6, 'MS2612152EDF6', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 490.00, 60.00, 0.00, 550.00, NULL, 'cod', 'unpaid', NULL, 'processing', NULL, '2026-12-14 16:16:41'),
(7, 'MS261215ED4FC', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 7360.00, 60.00, 0.00, 7420.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-26 12:27:19'),
(8, 'MS261215F5243', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 6080.00, 60.00, 0.00, 6140.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-10-19 02:33:50'),
(9, 'MS2612153D222', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 20550.00, 60.00, 0.00, 20610.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-13 16:11:48'),
(10, 'MS2612151706D', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 490.00, 60.00, 0.00, 550.00, NULL, 'cod', 'unpaid', NULL, 'shipped', NULL, '2026-12-07 03:56:42'),
(11, 'MS26121511553', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 6380.00, 60.00, 0.00, 6440.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-12-07 19:59:12'),
(12, 'MS261215D1096', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 10450.00, 60.00, 0.00, 10510.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-15 02:28:52'),
(13, 'MS2612152F96E', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 1180.00, 120.00, 0.00, 1300.00, NULL, 'cod', 'unpaid', NULL, 'cancelled', NULL, '2026-10-21 20:59:19'),
(14, 'MS261215A0910', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 6490.00, 60.00, 0.00, 6550.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-12-03 22:10:29'),
(15, 'MS261215A7836', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 5160.00, 60.00, 0.00, 5220.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-10-27 17:28:24'),
(16, 'MS26121541308', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 51990.00, 120.00, 0.00, 52110.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-15 17:36:22'),
(17, 'MS2612150CF60', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 53270.00, 60.00, 0.00, 53330.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-26 09:39:22'),
(18, 'MS2612150CED8', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 231970.00, 60.00, 0.00, 232030.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-11-08 13:32:51'),
(19, 'MS261215AABB3', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 59860.00, 120.00, 0.00, 59980.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-16 23:23:51'),
(20, 'MS26121546B46', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 980.00, 120.00, 0.00, 1100.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-18 11:33:20'),
(21, 'MS261215C17F4', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 12980.00, 60.00, 0.00, 13040.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-12-03 12:10:00'),
(22, 'MS261215AE759', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 990.00, 60.00, 0.00, 1050.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-11-26 09:11:29'),
(23, 'MS261215C138E', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 2670.00, 120.00, 0.00, 2790.00, NULL, 'cod', 'unpaid', NULL, 'cancelled', NULL, '2026-11-23 16:28:36'),
(24, 'MS261215E4E44', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 18970.00, 60.00, 0.00, 19030.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-08 02:13:55'),
(25, 'MS26121589CC0', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 8370.00, 60.00, 0.00, 8430.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-10-23 17:05:00'),
(26, 'MS261215D0240', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 6970.00, 60.00, 0.00, 7030.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-10-21 11:38:03'),
(27, 'MS261215775FC', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 5380.00, 60.00, 0.00, 5440.00, NULL, 'cod', 'unpaid', NULL, 'shipped', NULL, '2026-12-06 12:12:04'),
(28, 'MS2612156AB26', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 3980.00, 60.00, 0.00, 4040.00, NULL, 'nagad', 'unpaid', NULL, 'cancelled', NULL, '2026-11-21 05:52:34'),
(29, 'MS261215C0C63', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 8170.00, 60.00, 0.00, 8230.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-20 21:40:48'),
(30, 'MS261215FBDBE', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 5280.00, 60.00, 0.00, 5340.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-03 05:56:20'),
(31, 'MS26121506489', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 10560.00, 60.00, 0.00, 10620.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-17 20:29:40'),
(32, 'MS2612157C8CA', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 2390.00, 60.00, 0.00, 2450.00, NULL, 'cod', 'unpaid', NULL, 'shipped', NULL, '2026-12-08 13:44:27'),
(33, 'MS261215A4F06', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 114990.00, 60.00, 0.00, 115050.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-19 08:12:36'),
(34, 'MS261215489F0', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 5260.00, 60.00, 0.00, 5320.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-12-04 01:12:09'),
(35, 'MS2612151AF8F', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 7950.00, 120.00, 0.00, 8070.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-07 14:37:01'),
(36, 'MS261215116D1', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 11860.00, 120.00, 0.00, 11980.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-10-27 07:05:44'),
(37, 'MS261215FFD38', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 33250.00, 60.00, 0.00, 33310.00, NULL, 'nagad', 'unpaid', NULL, 'processing', NULL, '2026-12-13 21:02:04'),
(38, 'MS26121561FE4', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 15170.00, 120.00, 0.00, 15290.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-17 05:11:14'),
(39, 'MS261215D9EA8', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 2980.00, 60.00, 0.00, 3040.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-21 05:48:33'),
(40, 'MS261215D3C6A', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 4470.00, 60.00, 0.00, 4530.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-22 21:17:22'),
(41, 'MS26121599582', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 1490.00, 60.00, 0.00, 1550.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-23 21:05:27'),
(42, 'MS2612158884E', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 12990.00, 60.00, 0.00, 13050.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-02 22:33:35'),
(43, 'MS2612150D459', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 1490.00, 120.00, 0.00, 1610.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-05 15:07:05'),
(44, 'MS26121502DAD', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 980.00, 60.00, 0.00, 1040.00, NULL, 'nagad', 'unpaid', NULL, 'processing', NULL, '2026-12-08 08:39:10'),
(45, 'MS261215D4357', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 2980.00, 60.00, 0.00, 3040.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-11-30 07:51:38'),
(46, 'MS2612157802F', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 15150.00, 120.00, 0.00, 15270.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-28 22:58:08'),
(47, 'MS2612159BFC8', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 8160.00, 60.00, 0.00, 8220.00, NULL, 'cod', 'unpaid', NULL, 'shipped', NULL, '2026-12-09 01:59:09'),
(48, 'MS2612153C59D', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 12550.00, 60.00, 0.00, 12610.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-12-04 22:46:37'),
(49, 'MS2612151A860', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 7550.00, 120.00, 0.00, 7670.00, NULL, 'bkash', 'unpaid', NULL, 'shipped', NULL, '2026-12-09 20:30:34'),
(50, 'MS2612153FDB4', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 21350.00, 60.00, 0.00, 21410.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-19 01:58:13'),
(51, 'MS2612152151C', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 4260.00, 120.00, 0.00, 4380.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-12-10 08:11:54'),
(52, 'MS2612152325C', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 4870.00, 60.00, 0.00, 4930.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-20 09:30:01'),
(53, 'MS261215215A8', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 4170.00, 120.00, 0.00, 4290.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-31 17:40:16'),
(54, 'MS261215B5AC1', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 6060.00, 60.00, 0.00, 6120.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-11-09 07:01:25'),
(55, 'MS261215F9B05', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 232950.00, 60.00, 0.00, 233010.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-21 03:29:29'),
(56, 'MS261215495F8', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 52560.00, 60.00, 0.00, 52620.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-30 22:20:37'),
(57, 'MS2612156BB3E', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 3070.00, 120.00, 0.00, 3190.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-13 20:16:11'),
(58, 'MS261215041FD', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 7350.00, 60.00, 0.00, 7410.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-18 22:12:47'),
(59, 'MS2612150B842', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 15760.00, 60.00, 0.00, 15820.00, NULL, 'nagad', 'unpaid', NULL, 'processing', NULL, '2026-12-11 08:08:57'),
(60, 'MS261215B599B', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 9980.00, 60.00, 0.00, 10040.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-11-25 22:14:02'),
(61, 'MS261215DCF25', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 5990.00, 60.00, 0.00, 6050.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-23 17:29:50'),
(62, 'MS261215636FA', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 5570.00, 60.00, 0.00, 5630.00, NULL, 'bkash', 'unpaid', NULL, 'shipped', NULL, '2026-12-07 14:27:11'),
(63, 'MS261215564D8', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 5660.00, 60.00, 0.00, 5720.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-18 06:27:39'),
(64, 'MS2612157FABF', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 6770.00, 60.00, 0.00, 6830.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-12-02 15:16:09'),
(65, 'MS261215D7AD1', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 7070.00, 60.00, 0.00, 7130.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-26 09:01:30'),
(66, 'MS26121507E31', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 8650.00, 120.00, 0.00, 8770.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-05 04:47:35'),
(67, 'MS2612155DFE5', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 7960.00, 120.00, 0.00, 8080.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-22 23:35:05'),
(68, 'MS26121555A06', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 147050.00, 60.00, 0.00, 147110.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-25 06:36:06'),
(69, 'MS261215675D1', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 4680.00, 60.00, 0.00, 4740.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-02 07:31:14'),
(70, 'MS261215B2926', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 13250.00, 60.00, 0.00, 13310.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-10-28 16:54:59'),
(71, 'MS2612153BA28', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 1790.00, 60.00, 0.00, 1850.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-10-23 14:57:05'),
(72, 'MS261215D9018', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 10140.00, 60.00, 0.00, 10200.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-10 02:30:39'),
(73, 'MS261215BB1B9', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 10850.00, 60.00, 0.00, 10910.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-12-01 08:37:50'),
(74, 'MS2612159FF6C', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 144760.00, 60.00, 0.00, 144820.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-18 00:40:55'),
(75, 'MS261215254CF', 12, 'Tanvir Ahmed', 'customer6@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 32750.00, 60.00, 0.00, 32810.00, NULL, 'cod', 'unpaid', NULL, 'shipped', NULL, '2026-12-06 06:36:03'),
(76, 'MS261215F6A7F', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 1490.00, 120.00, 0.00, 1610.00, NULL, 'cod', 'unpaid', NULL, 'processing', NULL, '2026-12-08 04:20:08'),
(77, 'MS261215FB382', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 1290.00, 120.00, 0.00, 1410.00, NULL, 'cod', 'unpaid', NULL, 'cancelled', NULL, '2026-11-09 15:10:06'),
(78, 'MS2612151C27E', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 109160.00, 120.00, 0.00, 109280.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-10-30 16:09:59'),
(79, 'MS26121506707', 11, 'Sumaiya Islam', 'customer5@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 3780.00, 60.00, 0.00, 3840.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-23 15:42:21'),
(80, 'MS26121559A2B', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 23950.00, 120.00, 0.00, 24070.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-11-14 02:06:35'),
(81, 'MS26121596447', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 4070.00, 120.00, 0.00, 4190.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-26 11:48:43'),
(82, 'MS261215EB0AE', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 1990.00, 60.00, 0.00, 2050.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-10 02:51:20'),
(83, 'MS26121510959', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 15750.00, 60.00, 0.00, 15810.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-08 08:30:14'),
(84, 'MS26121544034', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 9160.00, 60.00, 0.00, 9220.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-10-22 20:22:08'),
(85, 'MS2612150539F', 10, 'Imran Khan', 'customer4@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 2490.00, 60.00, 0.00, 2550.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-11-23 05:09:43'),
(86, 'MS2612150B8F4', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 57570.00, 60.00, 0.00, 57630.00, NULL, 'nagad', 'paid', NULL, 'completed', NULL, '2026-11-18 17:22:16'),
(87, 'MS2612156BCA5', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 2380.00, 60.00, 0.00, 2440.00, NULL, 'cod', 'unpaid', NULL, 'processing', NULL, '2026-12-06 10:58:11'),
(88, 'MS26121519EC3', 9, 'Farhana Akter', 'customer3@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 1990.00, 60.00, 0.00, 2050.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-12-06 06:35:30'),
(89, 'MS26121551BF3', 8, 'Mahmudul Hasan', 'customer2@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Rajshahi', 'outside', 12260.00, 120.00, 0.00, 12380.00, NULL, 'cod', 'paid', NULL, 'completed', NULL, '2026-11-03 06:25:41'),
(90, 'MS261215999ED', 7, 'Ayesha Siddika', 'customer1@demo.test', '01812345678', 'House 12, Road 5, Dhanmondi', 'Dhaka', 'inside', 59970.00, 60.00, 0.00, 60030.00, NULL, 'bkash', 'paid', NULL, 'completed', NULL, '2026-10-29 00:40:10'),
(91, 'MS2612208741A', 22, 'TALENT BANGLA LTD', 'jahidkhanboss2712@gmail.com', '01957288638', 'ffsshshsh', 'Dhaka', 'inside', 7380.00, 0.00, 0.00, 7380.00, NULL, 'cod', 'paid', NULL, 'completed', '', '2026-12-20 12:39:01'),
(92, 'MS261220D8913', 22, 'TALENT BANGLA LTD', 'jahidkhanboss2712@gmail.com', '01957288638', 'ffsshshsh', 'Dhaka', 'inside', 2190.00, 60.00, 0.00, 2250.00, NULL, 'cod', 'paid', NULL, 'completed', '', '2026-12-20 13:03:46'),
(93, 'MS2612220730B', 22, 'TALENT BANGLA LTD', 'jahidkhanboss2712@gmail.com', '01957288638', 'ffsshshsh', 'Dhaka', 'inside', 25000.00, 0.00, 0.00, 25000.00, NULL, 'cod', 'unpaid', NULL, 'pending', '', '2026-12-22 13:13:24'),
(94, 'MS2612227BDE1', 22, 'TALENT BANGLA LTD', 'jahidkhanboss2712@gmail.com', '01957288638', 'ffsshshsh', 'Dhaka', 'inside', 2190.00, 60.00, 0.00, 2250.00, NULL, 'cod', 'unpaid', NULL, 'pending', '', '2026-12-22 13:14:19'),
(95, 'MS261222C0970', 22, 'TALENT BANGLA LTD', 'jahidkhanboss2712@gmail.com', '01957288638', 'ffsshshsh', 'Dhaka', 'inside', 184630.00, 60.00, 0.00, 184690.00, NULL, 'cod', 'paid', NULL, 'completed', '', '2026-12-22 13:32:04'),
(96, 'MS261223A366F', 23, 'jahid', 'jahidkhanboss2@gmail.com', '01957288638', 'ffsshshsh', 'Dhaka', 'inside', 99500.00, 60.00, 0.00, 99560.00, NULL, 'cod', 'unpaid', NULL, 'pending', '', '2026-12-23 10:23:42'),
(97, 'MS26122390291', 7, 'Ayesha Siddika', 'customer1@demo.test', '01811569314', 'House 43, Road 9, Dhaka', 'Dhaka', 'inside', 19900.00, 60.00, 0.00, 19960.00, NULL, 'cod', 'unpaid', NULL, 'pending', '', '2026-12-23 13:45:23');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED DEFAULT NULL,
  `vendor_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL,
  `qty` int(10) UNSIGNED NOT NULL,
  `cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `commission_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `commission_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `vendor_earning` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','confirmed','processing','shipped','delivered','cancelled','returned') NOT NULL DEFAULT 'pending',
  `courier` varchar(60) DEFAULT NULL,
  `tracking_no` varchar(80) DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `vendor_id`, `name`, `image`, `price`, `qty`, `cost`, `commission_rate`, `commission_amount`, `vendor_earning`, `status`, `courier`, `tracking_no`, `delivered_at`, `created_at`) VALUES
(2, 2, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 1, 1600.00, 8.00, 191.20, 2198.80, 'delivered', NULL, NULL, '2026-11-28 08:30:19', '2026-11-25 08:30:19'),
(3, 2, NULL, 5, 'Yoga Mat (6mm)', NULL, 990.00, 2, 500.00, 12.00, 237.60, 1742.40, 'delivered', NULL, NULL, '2026-11-28 08:30:19', '2026-11-25 08:30:19'),
(4, 2, NULL, 5, 'Football (Size 5)', NULL, 1790.00, 1, 950.00, 12.00, 214.80, 1575.20, 'returned', NULL, NULL, NULL, '2026-11-25 08:30:19'),
(5, 3, NULL, 1, 'Redmi Note 13 (6/128GB)', NULL, 24990.00, 2, 21000.00, 9.00, 4498.20, 45481.80, 'delivered', NULL, NULL, '2026-12-04 21:12:30', '2026-12-01 21:12:30'),
(6, 3, NULL, 4, 'Gaming Mouse (High DPI)', NULL, 1290.00, 1, 700.00, 8.00, 103.20, 1186.80, 'returned', NULL, NULL, NULL, '2026-12-01 21:12:30'),
(7, 4, NULL, 2, 'Cotton Panjabi (Eid Edition)', NULL, 1590.00, 1, 900.00, 12.00, 190.80, 1399.20, 'delivered', NULL, NULL, '2026-10-21 01:43:59', '2026-10-18 01:43:59'),
(8, 4, NULL, 5, 'Yoga Mat (6mm)', NULL, 990.00, 2, 500.00, 12.00, 237.60, 1742.40, 'delivered', NULL, NULL, '2026-10-21 01:43:59', '2026-10-18 01:43:59'),
(9, 5, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 1, 1600.00, 8.00, 191.20, 2198.80, 'delivered', NULL, NULL, '2026-11-26 21:05:41', '2026-11-23 21:05:41'),
(10, 6, 35, 3, 'Notebook Set (A5, 5 pcs)', NULL, 490.00, 1, 220.00, 10.00, 49.00, 441.00, 'processing', NULL, NULL, NULL, '2026-12-14 16:16:41'),
(11, 7, NULL, 4, 'Gaming Mouse (High DPI)', NULL, 1290.00, 2, 700.00, 8.00, 206.40, 2373.60, 'delivered', NULL, NULL, '2026-11-29 12:27:19', '2026-11-26 12:27:19'),
(12, 7, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 2, 1600.00, 8.00, 382.40, 4397.60, 'delivered', NULL, NULL, '2026-11-29 12:27:19', '2026-11-26 12:27:19'),
(13, 8, NULL, 1, 'Blood Pressure Monitor', NULL, 2790.00, 1, 1900.00, 9.00, 251.10, 2538.90, 'delivered', NULL, NULL, '2026-10-22 02:33:50', '2026-10-19 02:33:50'),
(14, 8, NULL, 2, 'Men\'s Winter Jacket', NULL, 3290.00, 1, 1700.00, 12.00, 394.80, 2895.20, 'returned', NULL, NULL, NULL, '2026-10-19 02:33:50'),
(15, 9, NULL, 2, 'Men\'s Winter Jacket', NULL, 3290.00, 2, 1700.00, 12.00, 789.60, 5790.40, 'delivered', NULL, NULL, '2026-11-16 16:11:48', '2026-11-13 16:11:48'),
(16, 9, NULL, 3, 'Wooden Study Chair', NULL, 6490.00, 2, 4300.00, 10.00, 1298.00, 11682.00, 'delivered', NULL, NULL, '2026-11-16 16:11:48', '2026-11-13 16:11:48'),
(17, 9, NULL, 5, 'Yoga Mat (6mm)', NULL, 990.00, 1, 500.00, 12.00, 118.80, 871.20, 'delivered', NULL, NULL, '2026-11-16 16:11:48', '2026-11-13 16:11:48'),
(18, 10, 35, 3, 'Notebook Set (A5, 5 pcs)', NULL, 490.00, 1, 220.00, 10.00, 49.00, 441.00, 'shipped', NULL, NULL, NULL, '2026-12-07 03:56:42'),
(19, 11, NULL, 4, 'RGB Mechanical Keyboard', NULL, 3190.00, 2, 2300.00, 8.00, 510.40, 5869.60, 'delivered', NULL, NULL, '2026-12-10 19:59:12', '2026-12-07 19:59:12'),
(20, 12, NULL, 2, 'Men\'s Winter Jacket', NULL, 3290.00, 1, 1700.00, 12.00, 394.80, 2895.20, 'delivered', NULL, NULL, '2026-11-18 02:28:52', '2026-11-15 02:28:52'),
(21, 12, 36, 3, 'Kids Building Blocks (250 pcs)', NULL, 1190.00, 2, 650.00, 10.00, 238.00, 2142.00, 'returned', NULL, NULL, NULL, '2026-11-15 02:28:52'),
(22, 12, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 2, 1600.00, 8.00, 382.40, 4397.60, 'cancelled', NULL, NULL, NULL, '2026-11-15 02:28:52'),
(23, 13, NULL, 5, 'Herbal Shampoo 500ml', NULL, 590.00, 2, 280.00, 12.00, 141.60, 1038.40, 'cancelled', NULL, NULL, NULL, '2026-10-21 20:59:19'),
(24, 14, NULL, 3, 'Wooden Study Chair', NULL, 6490.00, 1, 4300.00, 10.00, 649.00, 5841.00, 'delivered', NULL, NULL, '2026-12-06 22:10:29', '2026-12-03 22:10:29'),
(25, 15, NULL, 3, 'Memory Foam Pillow', NULL, 1290.00, 2, 600.00, 10.00, 258.00, 2322.00, 'delivered', NULL, NULL, '2026-10-30 17:28:24', '2026-10-27 17:28:24'),
(26, 15, NULL, 4, 'Gaming Mouse (High DPI)', NULL, 1290.00, 2, 700.00, 8.00, 206.40, 2373.60, 'cancelled', NULL, NULL, NULL, '2026-10-27 17:28:24'),
(27, 16, NULL, 1, 'Samsung Galaxy A55 (8/256GB)', NULL, 51990.00, 1, 47000.00, 9.00, 4679.10, 47310.90, 'delivered', NULL, NULL, '2026-11-18 17:36:22', '2026-11-15 17:36:22'),
(28, 17, NULL, 1, 'Samsung Galaxy A55 (8/256GB)', NULL, 51990.00, 1, 47000.00, 9.00, 4679.10, 47310.90, 'delivered', NULL, NULL, '2026-11-29 09:39:22', '2026-11-26 09:39:22'),
(29, 17, 37, 3, 'Car Phone Holder', NULL, 690.00, 1, 300.00, 10.00, 69.00, 621.00, 'returned', NULL, NULL, NULL, '2026-11-26 09:39:22'),
(30, 17, NULL, 5, 'Herbal Shampoo 500ml', NULL, 590.00, 1, 280.00, 12.00, 70.80, 519.20, 'delivered', NULL, NULL, '2026-11-29 09:39:22', '2026-11-26 09:39:22'),
(31, 18, NULL, 1, 'iPhone 15 (128GB)', NULL, 114990.00, 2, 101000.00, 9.00, 20698.20, 209281.80, 'delivered', NULL, NULL, '2026-11-11 13:32:51', '2026-11-08 13:32:51'),
(32, 18, NULL, 5, 'Hair Dryer 2000W', NULL, 1990.00, 1, 1300.00, 12.00, 238.80, 1751.20, 'cancelled', NULL, NULL, NULL, '2026-11-08 13:32:51'),
(33, 19, NULL, 1, 'Samsung Galaxy A55 (8/256GB)', NULL, 51990.00, 1, 47000.00, 9.00, 4679.10, 47310.90, 'delivered', NULL, NULL, '2026-11-19 23:23:51', '2026-11-16 23:23:51'),
(34, 19, NULL, 2, 'Men\'s Winter Jacket', NULL, 3290.00, 2, 1700.00, 12.00, 789.60, 5790.40, 'delivered', NULL, NULL, '2026-11-19 23:23:51', '2026-11-16 23:23:51'),
(35, 19, NULL, 3, 'Memory Foam Pillow', NULL, 1290.00, 1, 600.00, 10.00, 129.00, 1161.00, 'cancelled', NULL, NULL, NULL, '2026-11-16 23:23:51'),
(36, 20, 35, 3, 'Notebook Set (A5, 5 pcs)', NULL, 490.00, 2, 220.00, 10.00, 98.00, 882.00, 'delivered', NULL, NULL, '2026-11-21 11:33:20', '2026-11-18 11:33:20'),
(37, 21, NULL, 3, 'Wooden Study Chair', NULL, 6490.00, 2, 4300.00, 10.00, 1298.00, 11682.00, 'delivered', NULL, NULL, '2026-12-06 12:10:00', '2026-12-03 12:10:00'),
(38, 22, NULL, 5, 'Yoga Mat (6mm)', NULL, 990.00, 1, 500.00, 12.00, 118.80, 871.20, 'delivered', NULL, NULL, '2026-11-29 09:11:29', '2026-11-26 09:11:29'),
(39, 23, 37, 3, 'Car Phone Holder', NULL, 690.00, 1, 300.00, 10.00, 69.00, 621.00, 'cancelled', NULL, NULL, NULL, '2026-11-23 16:28:36'),
(40, 23, NULL, 5, 'Yoga Mat (6mm)', NULL, 990.00, 2, 500.00, 12.00, 237.60, 1742.40, 'cancelled', NULL, NULL, NULL, '2026-11-23 16:28:36'),
(41, 24, NULL, 1, 'Sony WH-CH720N Wireless Headphone', NULL, 12990.00, 1, 15500.00, 9.00, 1169.10, 11820.90, 'delivered', NULL, NULL, '2026-11-11 02:13:55', '2026-11-08 02:13:55'),
(42, 24, NULL, 2, 'Women\'s Party Dress', NULL, 2990.00, 2, 1500.00, 12.00, 717.60, 5262.40, 'delivered', NULL, NULL, '2026-11-11 02:13:55', '2026-11-08 02:13:55'),
(43, 25, NULL, 4, 'RGB Mechanical Keyboard', NULL, 3190.00, 2, 2300.00, 8.00, 510.40, 5869.60, 'delivered', NULL, NULL, '2026-10-26 17:05:00', '2026-10-23 17:05:00'),
(44, 25, 33, 4, 'USB-C Fast Charger 65W', NULL, 1990.00, 1, 1100.00, 8.00, 159.20, 1830.80, 'cancelled', NULL, NULL, NULL, '2026-10-23 17:05:00'),
(45, 26, NULL, 2, 'Men\'s Sports Shoes', NULL, 2490.00, 2, 1500.00, 12.00, 597.60, 4382.40, 'delivered', NULL, NULL, '2026-10-24 11:38:03', '2026-10-21 11:38:03'),
(46, 26, 33, 4, 'USB-C Fast Charger 65W', NULL, 1990.00, 1, 1100.00, 8.00, 159.20, 1830.80, 'delivered', NULL, NULL, '2026-10-24 11:38:03', '2026-10-21 11:38:03'),
(47, 27, NULL, 3, 'Electric Kettle 1.8L', NULL, 1890.00, 1, 1000.00, 10.00, 189.00, 1701.00, 'processing', NULL, NULL, NULL, '2026-12-06 12:12:04'),
(48, 27, NULL, 3, 'Modern Floor Lamp', NULL, 3490.00, 1, 1900.00, 10.00, 349.00, 3141.00, 'shipped', NULL, NULL, NULL, '2026-12-06 12:12:04'),
(49, 28, NULL, 5, 'Hair Dryer 2000W', NULL, 1990.00, 2, 1300.00, 12.00, 477.60, 3502.40, 'returned', NULL, NULL, NULL, '2026-11-21 05:52:34'),
(50, 29, NULL, 3, 'Wooden Study Chair', NULL, 6490.00, 1, 4300.00, 10.00, 649.00, 5841.00, 'delivered', NULL, NULL, '2026-11-23 21:40:48', '2026-11-20 21:40:48'),
(51, 29, 37, 3, 'Car Phone Holder', NULL, 690.00, 1, 300.00, 10.00, 69.00, 621.00, 'delivered', NULL, NULL, '2026-11-23 21:40:48', '2026-11-20 21:40:48'),
(52, 29, NULL, 5, 'Yoga Mat (6mm)', NULL, 990.00, 1, 500.00, 12.00, 118.80, 871.20, 'delivered', NULL, NULL, '2026-11-23 21:40:48', '2026-11-20 21:40:48'),
(53, 30, NULL, 2, 'Men\'s Winter Jacket', NULL, 3290.00, 1, 1700.00, 12.00, 394.80, 2895.20, 'delivered', NULL, NULL, '2026-11-06 05:56:20', '2026-11-03 05:56:20'),
(54, 30, NULL, 5, 'Hair Dryer 2000W', NULL, 1990.00, 1, 1300.00, 12.00, 238.80, 1751.20, 'delivered', NULL, NULL, '2026-11-06 05:56:20', '2026-11-03 05:56:20'),
(55, 31, NULL, 3, 'Modern Floor Lamp', NULL, 3490.00, 2, 1900.00, 10.00, 698.00, 6282.00, 'delivered', NULL, NULL, '2026-11-20 20:29:40', '2026-11-17 20:29:40'),
(56, 31, NULL, 5, 'Football (Size 5)', NULL, 1790.00, 2, 950.00, 12.00, 429.60, 3150.40, 'delivered', NULL, NULL, '2026-11-20 20:29:40', '2026-11-17 20:29:40'),
(57, 32, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 1, 1600.00, 8.00, 191.20, 2198.80, 'shipped', NULL, NULL, NULL, '2026-12-08 13:44:27'),
(58, 33, NULL, 1, 'iPhone 15 (128GB)', NULL, 114990.00, 1, 101000.00, 9.00, 10349.10, 104640.90, 'delivered', NULL, NULL, '2026-10-22 08:12:36', '2026-10-19 08:12:36'),
(59, 34, NULL, 3, 'Memory Foam Pillow', NULL, 1290.00, 2, 600.00, 10.00, 258.00, 2322.00, 'delivered', NULL, NULL, '2026-12-07 01:12:09', '2026-12-04 01:12:09'),
(60, 34, NULL, 4, 'Laptop Backpack', NULL, 1790.00, 1, 900.00, 8.00, 143.20, 1646.80, 'delivered', NULL, NULL, '2026-12-07 01:12:09', '2026-12-04 01:12:09'),
(61, 34, NULL, 5, 'Vitamin C Face Serum', NULL, 890.00, 1, 450.00, 12.00, 106.80, 783.20, 'delivered', NULL, NULL, '2026-12-07 01:12:09', '2026-12-04 01:12:09'),
(62, 35, NULL, 1, 'Smartphone Tripod Stand', NULL, 890.00, 2, 400.00, 9.00, 160.20, 1619.80, 'delivered', NULL, NULL, '2026-11-10 14:37:01', '2026-11-07 14:37:01'),
(63, 35, 34, 4, 'Bluetooth Speaker (Waterproof)', NULL, 4990.00, 1, 3500.00, 8.00, 399.20, 4590.80, 'delivered', NULL, NULL, '2026-11-10 14:37:01', '2026-11-07 14:37:01'),
(64, 35, NULL, 5, 'Herbal Shampoo 500ml', NULL, 590.00, 2, 280.00, 12.00, 141.60, 1038.40, 'cancelled', NULL, NULL, NULL, '2026-11-07 14:37:01'),
(65, 36, NULL, 2, 'Adidas Training T-Shirt', NULL, 1490.00, 1, 800.00, 12.00, 178.80, 1311.20, 'delivered', NULL, NULL, '2026-10-30 07:05:44', '2026-10-27 07:05:44'),
(66, 36, 23, 3, 'Non-stick Cookware Set (7 pcs)', NULL, 3990.00, 2, 2600.00, 10.00, 798.00, 7182.00, 'delivered', NULL, NULL, '2026-10-30 07:05:44', '2026-10-27 07:05:44'),
(67, 36, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 1, 1600.00, 8.00, 191.20, 2198.80, 'delivered', NULL, NULL, '2026-10-30 07:05:44', '2026-10-27 07:05:44'),
(68, 37, NULL, 1, 'Sony WH-CH720N Wireless Headphone', NULL, 12990.00, 2, 15500.00, 9.00, 2338.20, 23641.80, 'confirmed', NULL, NULL, NULL, '2026-12-13 21:02:04'),
(69, 37, NULL, 2, 'Men\'s Winter Jacket', NULL, 3290.00, 1, 1700.00, 12.00, 394.80, 2895.20, 'pending', NULL, NULL, NULL, '2026-12-13 21:02:04'),
(70, 37, NULL, 5, 'Hair Dryer 2000W', NULL, 1990.00, 2, 1300.00, 12.00, 477.60, 3502.40, 'pending', NULL, NULL, NULL, '2026-12-13 21:02:04'),
(71, 38, NULL, 3, 'Wooden Study Chair', NULL, 6490.00, 2, 4300.00, 10.00, 1298.00, 11682.00, 'delivered', NULL, NULL, '2026-11-20 05:11:14', '2026-11-17 05:11:14'),
(72, 38, 17, 4, 'Casio Analog Watch', NULL, 2190.00, 1, 1300.00, 8.00, 175.20, 2014.80, 'delivered', NULL, NULL, '2026-11-20 05:11:14', '2026-11-17 05:11:14'),
(73, 39, NULL, 2, 'Adidas Training T-Shirt', NULL, 1490.00, 2, 800.00, 12.00, 357.60, 2622.40, 'delivered', NULL, NULL, '2026-11-24 05:48:33', '2026-11-21 05:48:33'),
(74, 40, 35, 3, 'Notebook Set (A5, 5 pcs)', NULL, 490.00, 1, 220.00, 10.00, 49.00, 441.00, 'delivered', NULL, NULL, '2026-10-25 21:17:22', '2026-10-22 21:17:22'),
(75, 40, 33, 4, 'USB-C Fast Charger 65W', NULL, 1990.00, 2, 1100.00, 8.00, 318.40, 3661.60, 'delivered', NULL, NULL, '2026-10-25 21:17:22', '2026-10-22 21:17:22'),
(76, 41, NULL, 2, 'Adidas Training T-Shirt', NULL, 1490.00, 1, 800.00, 12.00, 178.80, 1311.20, 'delivered', NULL, NULL, '2026-10-26 21:05:27', '2026-10-23 21:05:27'),
(77, 42, NULL, 1, 'Sony WH-CH720N Wireless Headphone', NULL, 12990.00, 1, 15500.00, 9.00, 1169.10, 11820.90, 'delivered', NULL, NULL, '2026-11-05 22:33:35', '2026-11-02 22:33:35'),
(78, 43, NULL, 5, 'Perfume for Men 100ml', NULL, 1490.00, 1, 800.00, 12.00, 178.80, 1311.20, 'delivered', NULL, NULL, '2026-11-08 15:07:05', '2026-11-05 15:07:05'),
(79, 44, 35, 3, 'Notebook Set (A5, 5 pcs)', NULL, 490.00, 2, 220.00, 10.00, 98.00, 882.00, 'processing', NULL, NULL, NULL, '2026-12-08 08:39:10'),
(80, 45, NULL, 5, 'Perfume for Men 100ml', NULL, 1490.00, 2, 800.00, 12.00, 357.60, 2622.40, 'delivered', NULL, NULL, '2026-12-03 07:51:38', '2026-11-30 07:51:38'),
(82, 46, NULL, 4, 'RGB Mechanical Keyboard', NULL, 3190.00, 1, 2300.00, 8.00, 255.20, 2934.80, 'returned', NULL, NULL, NULL, '2026-11-28 22:58:08'),
(83, 46, 33, 4, 'USB-C Fast Charger 65W', NULL, 1990.00, 2, 1100.00, 8.00, 318.40, 3661.60, 'delivered', NULL, NULL, '2026-12-01 22:58:08', '2026-11-28 22:58:08'),
(84, 47, NULL, 3, 'Electric Kettle 1.8L', NULL, 1890.00, 2, 1000.00, 10.00, 378.00, 3402.00, 'shipped', NULL, NULL, NULL, '2026-12-09 01:59:09'),
(85, 47, NULL, 3, 'Modern Floor Lamp', NULL, 3490.00, 1, 1900.00, 10.00, 349.00, 3141.00, 'delivered', NULL, NULL, '2026-12-12 01:59:09', '2026-12-09 01:59:09'),
(86, 47, NULL, 5, 'Vitamin C Face Serum', NULL, 890.00, 1, 450.00, 12.00, 106.80, 783.20, 'delivered', NULL, NULL, '2026-12-12 01:59:09', '2026-12-09 01:59:09'),
(87, 48, NULL, 4, 'RGB Mechanical Keyboard', NULL, 3190.00, 2, 2300.00, 8.00, 510.40, 5869.60, 'cancelled', NULL, NULL, NULL, '2026-12-04 22:46:37'),
(88, 48, 17, 4, 'Casio Analog Watch', NULL, 2190.00, 2, 1300.00, 8.00, 350.40, 4029.60, 'delivered', NULL, NULL, '2026-12-07 22:46:37', '2026-12-04 22:46:37'),
(90, 49, NULL, 2, 'Cotton Panjabi (Eid Edition)', NULL, 1590.00, 2, 900.00, 12.00, 381.60, 2798.40, 'processing', NULL, NULL, NULL, '2026-12-09 20:30:34'),
(91, 49, NULL, 3, 'Memory Foam Pillow', NULL, 1290.00, 2, 600.00, 10.00, 258.00, 2322.00, 'shipped', NULL, NULL, NULL, '2026-12-09 20:30:34'),
(92, 49, NULL, 4, 'Laptop Backpack', NULL, 1790.00, 1, 900.00, 8.00, 143.20, 1646.80, 'shipped', NULL, NULL, NULL, '2026-12-09 20:30:34'),
(93, 50, NULL, 2, 'Embroidered Salwar Kameez', NULL, 2990.00, 2, 1800.00, 12.00, 717.60, 5262.40, 'delivered', NULL, NULL, '2026-11-22 01:58:13', '2026-11-19 01:58:13'),
(94, 50, NULL, 3, 'Wooden Study Chair', NULL, 6490.00, 2, 4300.00, 10.00, 1298.00, 11682.00, 'delivered', NULL, NULL, '2026-11-22 01:58:13', '2026-11-19 01:58:13'),
(95, 50, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 1, 1600.00, 8.00, 191.20, 2198.80, 'cancelled', NULL, NULL, NULL, '2026-11-19 01:58:13'),
(96, 51, NULL, 3, 'Electric Kettle 1.8L', NULL, 1890.00, 1, 1000.00, 10.00, 189.00, 1701.00, 'delivered', NULL, NULL, '2026-12-13 08:11:54', '2026-12-10 08:11:54'),
(97, 51, NULL, 5, 'Vitamin C Face Serum', NULL, 890.00, 2, 450.00, 12.00, 213.60, 1566.40, 'delivered', NULL, NULL, '2026-12-13 08:11:54', '2026-12-10 08:11:54'),
(98, 51, NULL, 5, 'Herbal Shampoo 500ml', NULL, 590.00, 1, 280.00, 12.00, 70.80, 519.20, 'delivered', NULL, NULL, '2026-12-13 08:11:54', '2026-12-10 08:11:54'),
(99, 52, NULL, 3, 'Memory Foam Pillow', NULL, 1290.00, 1, 600.00, 10.00, 129.00, 1161.00, 'delivered', NULL, NULL, '2026-11-23 09:30:01', '2026-11-20 09:30:01'),
(100, 52, NULL, 4, 'Laptop Backpack', NULL, 1790.00, 2, 900.00, 8.00, 286.40, 3293.60, 'delivered', NULL, NULL, '2026-11-23 09:30:01', '2026-11-20 09:30:01'),
(101, 53, NULL, 2, 'Cotton Panjabi (Eid Edition)', NULL, 1590.00, 1, 900.00, 12.00, 190.80, 1399.20, 'delivered', NULL, NULL, '2026-11-03 17:40:16', '2026-10-31 17:40:16'),
(102, 53, NULL, 3, 'Memory Foam Pillow', NULL, 1290.00, 2, 600.00, 10.00, 258.00, 2322.00, 'delivered', NULL, NULL, '2026-11-03 17:40:16', '2026-10-31 17:40:16'),
(103, 54, 35, 3, 'Notebook Set (A5, 5 pcs)', NULL, 490.00, 1, 220.00, 10.00, 49.00, 441.00, 'delivered', NULL, NULL, '2026-11-12 07:01:25', '2026-11-09 07:01:25'),
(104, 54, NULL, 4, 'Wireless Earbuds ANC', NULL, 1890.00, 2, 1100.00, 8.00, 302.40, 3477.60, 'delivered', NULL, NULL, '2026-11-12 07:01:25', '2026-11-09 07:01:25'),
(105, 54, NULL, 5, 'Football (Size 5)', NULL, 1790.00, 1, 950.00, 12.00, 214.80, 1575.20, 'returned', NULL, NULL, NULL, '2026-11-09 07:01:25'),
(106, 55, NULL, 1, 'iPhone 15 (128GB)', NULL, 114990.00, 2, 101000.00, 9.00, 20698.20, 209281.80, 'delivered', NULL, NULL, '2026-11-24 03:29:29', '2026-11-21 03:29:29'),
(107, 55, NULL, 4, 'Laptop Backpack', NULL, 1790.00, 1, 900.00, 8.00, 143.20, 1646.80, 'delivered', NULL, NULL, '2026-11-24 03:29:29', '2026-11-21 03:29:29'),
(108, 55, NULL, 5, 'Herbal Shampoo 500ml', NULL, 590.00, 2, 280.00, 12.00, 141.60, 1038.40, 'delivered', NULL, NULL, '2026-11-24 03:29:29', '2026-11-21 03:29:29'),
(109, 56, NULL, 1, 'Redmi Note 13 (6/128GB)', NULL, 24990.00, 2, 21000.00, 9.00, 4498.20, 45481.80, 'delivered', NULL, NULL, '2026-11-02 22:20:37', '2026-10-30 22:20:37'),
(110, 56, NULL, 3, 'Electric Kettle 1.8L', NULL, 1890.00, 1, 1000.00, 10.00, 189.00, 1701.00, 'delivered', NULL, NULL, '2026-11-02 22:20:37', '2026-10-30 22:20:37'),
(111, 56, 37, 3, 'Car Phone Holder', NULL, 690.00, 1, 300.00, 10.00, 69.00, 621.00, 'delivered', NULL, NULL, '2026-11-02 22:20:37', '2026-10-30 22:20:37'),
(112, 57, NULL, 4, 'Gaming Mouse (High DPI)', NULL, 1290.00, 1, 700.00, 8.00, 103.20, 1186.80, 'delivered', NULL, NULL, '2026-11-16 20:16:11', '2026-11-13 20:16:11'),
(113, 57, NULL, 5, 'Vitamin C Face Serum', NULL, 890.00, 2, 450.00, 12.00, 213.60, 1566.40, 'delivered', NULL, NULL, '2026-11-16 20:16:11', '2026-11-13 20:16:11'),
(114, 58, NULL, 3, 'Memory Foam Pillow', NULL, 1290.00, 2, 600.00, 10.00, 258.00, 2322.00, 'delivered', NULL, NULL, '2026-10-21 22:12:47', '2026-10-18 22:12:47'),
(115, 58, 36, 3, 'Kids Building Blocks (250 pcs)', NULL, 1190.00, 2, 650.00, 10.00, 238.00, 2142.00, 'delivered', NULL, NULL, '2026-10-21 22:12:47', '2026-10-18 22:12:47'),
(116, 58, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 1, 1600.00, 8.00, 191.20, 2198.80, 'delivered', NULL, NULL, '2026-10-21 22:12:47', '2026-10-18 22:12:47'),
(117, 59, NULL, 3, 'Electric Kettle 1.8L', NULL, 1890.00, 2, 1000.00, 10.00, 378.00, 3402.00, 'confirmed', NULL, NULL, NULL, '2026-12-11 08:08:57'),
(118, 59, NULL, 5, 'Cricket Bat (English Willow)', NULL, 5990.00, 2, 4200.00, 12.00, 1437.60, 10542.40, 'confirmed', NULL, NULL, NULL, '2026-12-11 08:08:57'),
(119, 60, 34, 4, 'Bluetooth Speaker (Waterproof)', NULL, 4990.00, 2, 3500.00, 8.00, 798.40, 9181.60, 'delivered', NULL, NULL, '2026-11-28 22:14:02', '2026-11-25 22:14:02'),
(120, 61, NULL, 5, 'Cricket Bat (English Willow)', NULL, 5990.00, 1, 4200.00, 12.00, 718.80, 5271.20, 'delivered', NULL, NULL, '2026-11-26 17:29:50', '2026-11-23 17:29:50'),
(121, 62, 36, 3, 'Kids Building Blocks (250 pcs)', NULL, 1190.00, 1, 650.00, 10.00, 119.00, 1071.00, 'processing', NULL, NULL, NULL, '2026-12-07 14:27:11'),
(122, 62, 17, 4, 'Casio Analog Watch', NULL, 2190.00, 2, 1300.00, 8.00, 350.40, 4029.60, 'shipped', NULL, NULL, NULL, '2026-12-07 14:27:11'),
(123, 63, NULL, 1, 'Smartphone Tripod Stand', NULL, 890.00, 1, 400.00, 9.00, 80.10, 809.90, 'delivered', NULL, NULL, '2026-10-21 06:27:39', '2026-10-18 06:27:39'),
(124, 63, NULL, 2, 'Embroidered Salwar Kameez', NULL, 2990.00, 1, 1800.00, 12.00, 358.80, 2631.20, 'delivered', NULL, NULL, '2026-10-21 06:27:39', '2026-10-18 06:27:39'),
(125, 63, NULL, 5, 'Vitamin C Face Serum', NULL, 890.00, 2, 450.00, 12.00, 213.60, 1566.40, 'delivered', NULL, NULL, '2026-10-21 06:27:39', '2026-10-18 06:27:39'),
(126, 64, NULL, 2, 'Men\'s Sports Shoes', NULL, 2490.00, 2, 1500.00, 12.00, 597.60, 4382.40, 'delivered', NULL, NULL, '2026-12-05 15:16:09', '2026-12-02 15:16:09'),
(127, 64, NULL, 5, 'Football (Size 5)', NULL, 1790.00, 1, 950.00, 12.00, 214.80, 1575.20, 'delivered', NULL, NULL, '2026-12-05 15:16:09', '2026-12-02 15:16:09'),
(128, 65, NULL, 1, 'Blood Pressure Monitor', NULL, 2790.00, 1, 1900.00, 9.00, 251.10, 2538.90, 'delivered', NULL, NULL, '2026-11-29 09:01:30', '2026-11-26 09:01:30'),
(129, 65, NULL, 2, 'Men\'s Sports Shoes', NULL, 2490.00, 1, 1500.00, 12.00, 298.80, 2191.20, 'delivered', NULL, NULL, '2026-11-29 09:01:30', '2026-11-26 09:01:30'),
(130, 65, NULL, 4, 'Laptop Backpack', NULL, 1790.00, 1, 900.00, 8.00, 143.20, 1646.80, 'delivered', NULL, NULL, '2026-11-29 09:01:30', '2026-11-26 09:01:30'),
(131, 66, NULL, 2, 'Adidas Training T-Shirt', NULL, 1490.00, 2, 800.00, 12.00, 357.60, 2622.40, 'delivered', NULL, NULL, '2026-11-08 04:47:35', '2026-11-05 04:47:35'),
(132, 66, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 2, 1600.00, 8.00, 382.40, 4397.60, 'delivered', NULL, NULL, '2026-11-08 04:47:35', '2026-11-05 04:47:35'),
(133, 66, NULL, 5, 'Vitamin C Face Serum', NULL, 890.00, 1, 450.00, 12.00, 106.80, 783.20, 'delivered', NULL, NULL, '2026-11-08 04:47:35', '2026-11-05 04:47:35'),
(134, 67, NULL, 1, 'Blood Pressure Monitor', NULL, 2790.00, 1, 1900.00, 9.00, 251.10, 2538.90, 'delivered', NULL, NULL, '2026-11-25 23:35:05', '2026-11-22 23:35:05'),
(135, 67, NULL, 4, 'RGB Mechanical Keyboard', NULL, 3190.00, 1, 2300.00, 8.00, 255.20, 2934.80, 'delivered', NULL, NULL, '2026-11-25 23:35:05', '2026-11-22 23:35:05'),
(136, 67, NULL, 5, 'Yoga Mat (6mm)', NULL, 990.00, 2, 500.00, 12.00, 237.60, 1742.40, 'returned', NULL, NULL, NULL, '2026-11-22 23:35:05'),
(137, 68, NULL, 1, 'ASUS Vivobook 15', NULL, 69990.00, 2, 62000.00, 9.00, 12598.20, 127381.80, 'delivered', NULL, NULL, '2026-10-28 06:36:06', '2026-10-25 06:36:06'),
(138, 68, NULL, 3, 'Modern Floor Lamp', NULL, 3490.00, 1, 1900.00, 10.00, 349.00, 3141.00, 'delivered', NULL, NULL, '2026-10-28 06:36:06', '2026-10-25 06:36:06'),
(139, 68, NULL, 5, 'Football (Size 5)', NULL, 1790.00, 2, 950.00, 12.00, 429.60, 3150.40, 'delivered', NULL, NULL, '2026-10-28 06:36:06', '2026-10-25 06:36:06'),
(140, 69, NULL, 1, 'Blood Pressure Monitor', NULL, 2790.00, 1, 1900.00, 9.00, 251.10, 2538.90, 'delivered', NULL, NULL, '2026-11-05 07:31:14', '2026-11-02 07:31:14'),
(141, 69, NULL, 3, 'Electric Kettle 1.8L', NULL, 1890.00, 1, 1000.00, 10.00, 189.00, 1701.00, 'delivered', NULL, NULL, '2026-11-05 07:31:14', '2026-11-02 07:31:14'),
(142, 70, NULL, 2, 'Embroidered Salwar Kameez', NULL, 2990.00, 2, 1800.00, 12.00, 717.60, 5262.40, 'delivered', NULL, NULL, '2026-10-31 16:54:59', '2026-10-28 16:54:59'),
(143, 70, NULL, 4, 'RGB Mechanical Keyboard', NULL, 3190.00, 2, 2300.00, 8.00, 510.40, 5869.60, 'cancelled', NULL, NULL, NULL, '2026-10-28 16:54:59'),
(144, 70, NULL, 5, 'Vitamin C Face Serum', NULL, 890.00, 1, 450.00, 12.00, 106.80, 783.20, 'delivered', NULL, NULL, '2026-10-31 16:54:59', '2026-10-28 16:54:59'),
(145, 71, NULL, 4, 'Laptop Backpack', NULL, 1790.00, 1, 900.00, 8.00, 143.20, 1646.80, 'delivered', NULL, NULL, '2026-10-26 14:57:05', '2026-10-23 14:57:05'),
(146, 72, NULL, 2, 'Cotton Panjabi (Eid Edition)', NULL, 1590.00, 2, 900.00, 12.00, 381.60, 2798.40, 'cancelled', NULL, NULL, NULL, '2026-11-10 02:30:39'),
(147, 72, NULL, 2, 'Adidas Training T-Shirt', NULL, 1490.00, 2, 800.00, 12.00, 357.60, 2622.40, 'delivered', NULL, NULL, '2026-11-13 02:30:39', '2026-11-10 02:30:39'),
(148, 72, NULL, 5, 'Hair Dryer 2000W', NULL, 1990.00, 2, 1300.00, 12.00, 477.60, 3502.40, 'delivered', NULL, NULL, '2026-11-13 02:30:39', '2026-11-10 02:30:39'),
(149, 73, NULL, 1, 'Smartphone Tripod Stand', NULL, 890.00, 1, 400.00, 9.00, 80.10, 809.90, 'delivered', NULL, NULL, '2026-12-04 08:37:50', '2026-12-01 08:37:50'),
(150, 73, NULL, 2, 'Adidas Training T-Shirt', NULL, 1490.00, 2, 800.00, 12.00, 357.60, 2622.40, 'delivered', NULL, NULL, '2026-12-04 08:37:50', '2026-12-01 08:37:50'),
(151, 73, NULL, 3, 'Modern Floor Lamp', NULL, 3490.00, 2, 1900.00, 10.00, 698.00, 6282.00, 'delivered', NULL, NULL, '2026-12-04 08:37:50', '2026-12-01 08:37:50'),
(152, 74, NULL, 1, 'ASUS Vivobook 15', NULL, 69990.00, 2, 62000.00, 9.00, 12598.20, 127381.80, 'delivered', NULL, NULL, '2026-11-21 00:40:55', '2026-11-18 00:40:55'),
(153, 74, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 2, 1600.00, 8.00, 382.40, 4397.60, 'delivered', NULL, NULL, '2026-11-21 00:40:55', '2026-11-18 00:40:55'),
(154, 75, NULL, 1, 'Sony WH-CH720N Wireless Headphone', NULL, 12990.00, 2, 15500.00, 9.00, 2338.20, 23641.80, 'shipped', NULL, NULL, NULL, '2026-12-06 06:36:03'),
(155, 75, NULL, 2, 'Men\'s Sports Shoes', NULL, 2490.00, 2, 1500.00, 12.00, 597.60, 4382.40, 'delivered', NULL, NULL, '2026-12-09 06:36:03', '2026-12-06 06:36:03'),
(156, 75, NULL, 5, 'Football (Size 5)', NULL, 1790.00, 1, 950.00, 12.00, 214.80, 1575.20, 'shipped', NULL, NULL, NULL, '2026-12-06 06:36:03'),
(157, 76, NULL, 2, 'Adidas Training T-Shirt', NULL, 1490.00, 1, 800.00, 12.00, 178.80, 1311.20, 'processing', NULL, NULL, NULL, '2026-12-08 04:20:08'),
(158, 77, NULL, 4, 'Gaming Mouse (High DPI)', NULL, 1290.00, 1, 700.00, 8.00, 103.20, 1186.80, 'returned', NULL, NULL, NULL, '2026-11-09 15:10:06'),
(159, 78, NULL, 1, 'Smart Watch Pro (BT Calling)', NULL, 2590.00, 2, 1700.00, 9.00, 466.20, 4713.80, 'delivered', NULL, NULL, '2026-11-02 16:09:59', '2026-10-30 16:09:59'),
(160, 78, NULL, 1, 'Samsung Galaxy A55 (8/256GB)', NULL, 51990.00, 2, 47000.00, 9.00, 9358.20, 94621.80, 'delivered', NULL, NULL, '2026-11-02 16:09:59', '2026-10-30 16:09:59'),
(161, 79, NULL, 3, 'Electric Kettle 1.8L', NULL, 1890.00, 2, 1000.00, 10.00, 378.00, 3402.00, 'delivered', NULL, NULL, '2026-11-26 15:42:21', '2026-11-23 15:42:21'),
(162, 80, NULL, 2, 'Embroidered Salwar Kameez', NULL, 2990.00, 1, 1800.00, 12.00, 358.80, 2631.20, 'delivered', NULL, NULL, '2026-11-17 02:06:35', '2026-11-14 02:06:35'),
(163, 80, NULL, 3, 'Wooden Study Chair', NULL, 6490.00, 2, 4300.00, 10.00, 1298.00, 11682.00, 'delivered', NULL, NULL, '2026-11-17 02:06:35', '2026-11-14 02:06:35'),
(164, 80, 23, 3, 'Non-stick Cookware Set (7 pcs)', NULL, 3990.00, 2, 2600.00, 10.00, 798.00, 7182.00, 'returned', NULL, NULL, NULL, '2026-11-14 02:06:35'),
(165, 81, NULL, 2, 'Adidas Training T-Shirt', NULL, 1490.00, 1, 800.00, 12.00, 178.80, 1311.20, 'delivered', NULL, NULL, '2026-10-29 11:48:43', '2026-10-26 11:48:43'),
(166, 81, NULL, 3, 'Memory Foam Pillow', NULL, 1290.00, 2, 600.00, 10.00, 258.00, 2322.00, 'delivered', NULL, NULL, '2026-10-29 11:48:43', '2026-10-26 11:48:43'),
(167, 82, NULL, 5, 'Hair Dryer 2000W', NULL, 1990.00, 1, 1300.00, 12.00, 238.80, 1751.20, 'delivered', NULL, NULL, '2026-11-13 02:51:20', '2026-11-10 02:51:20'),
(169, 83, NULL, 4, 'RGB Mechanical Keyboard', NULL, 3190.00, 1, 2300.00, 8.00, 255.20, 2934.80, 'delivered', NULL, NULL, '2026-11-11 08:30:14', '2026-11-08 08:30:14'),
(170, 83, 34, 4, 'Bluetooth Speaker (Waterproof)', NULL, 4990.00, 2, 3500.00, 8.00, 798.40, 9181.60, 'delivered', NULL, NULL, '2026-11-11 08:30:14', '2026-11-08 08:30:14'),
(171, 84, NULL, 2, 'Women\'s Party Dress', NULL, 2990.00, 2, 1500.00, 12.00, 717.60, 5262.40, 'delivered', NULL, NULL, '2026-10-25 20:22:08', '2026-10-22 20:22:08'),
(172, 84, NULL, 2, 'Cotton Panjabi (Eid Edition)', NULL, 1590.00, 2, 900.00, 12.00, 381.60, 2798.40, 'delivered', NULL, NULL, '2026-10-25 20:22:08', '2026-10-22 20:22:08'),
(173, 85, NULL, 2, 'Men\'s Sports Shoes', NULL, 2490.00, 1, 1500.00, 12.00, 298.80, 2191.20, 'delivered', NULL, NULL, '2026-11-26 05:09:43', '2026-11-23 05:09:43'),
(174, 86, NULL, 1, 'Smart Watch Pro (BT Calling)', NULL, 2590.00, 1, 1700.00, 9.00, 233.10, 2356.90, 'delivered', NULL, NULL, '2026-11-21 17:22:16', '2026-11-18 17:22:16'),
(175, 86, NULL, 1, 'Samsung Galaxy A55 (8/256GB)', NULL, 51990.00, 1, 47000.00, 9.00, 4679.10, 47310.90, 'delivered', NULL, NULL, '2026-11-21 17:22:16', '2026-11-18 17:22:16'),
(176, 86, NULL, 2, 'Women\'s Party Dress', NULL, 2990.00, 1, 1500.00, 12.00, 358.80, 2631.20, 'returned', NULL, NULL, NULL, '2026-11-18 17:22:16'),
(177, 87, 36, 3, 'Kids Building Blocks (250 pcs)', NULL, 1190.00, 2, 650.00, 10.00, 238.00, 2142.00, 'processing', NULL, NULL, NULL, '2026-12-06 10:58:11'),
(178, 88, 33, 4, 'USB-C Fast Charger 65W', NULL, 1990.00, 1, 1100.00, 8.00, 159.20, 1830.80, 'delivered', NULL, NULL, '2026-12-09 06:35:30', '2026-12-06 06:35:30'),
(179, 89, NULL, 3, 'Electric Kettle 1.8L', NULL, 1890.00, 1, 1000.00, 10.00, 189.00, 1701.00, 'delivered', NULL, NULL, '2026-11-06 06:25:41', '2026-11-03 06:25:41'),
(180, 89, 23, 3, 'Non-stick Cookware Set (7 pcs)', NULL, 3990.00, 2, 2600.00, 10.00, 798.00, 7182.00, 'delivered', NULL, NULL, '2026-11-06 06:25:41', '2026-11-03 06:25:41'),
(181, 89, 6, 4, 'Power Bank 20000mAh', NULL, 2390.00, 1, 1600.00, 8.00, 191.20, 2198.80, 'delivered', NULL, NULL, '2026-11-06 06:25:41', '2026-11-03 06:25:41'),
(182, 90, NULL, 1, 'Samsung Galaxy A55 (8/256GB)', NULL, 51990.00, 1, 47000.00, 9.00, 4679.10, 47310.90, 'delivered', NULL, NULL, '2026-11-01 00:40:10', '2026-10-29 00:40:10'),
(183, 90, NULL, 5, 'Hair Dryer 2000W', NULL, 1990.00, 1, 1300.00, 12.00, 238.80, 1751.20, 'delivered', NULL, NULL, '2026-11-01 00:40:10', '2026-10-29 00:40:10'),
(184, 90, NULL, 5, 'Cricket Bat (English Willow)', NULL, 5990.00, 1, 4200.00, 12.00, 718.80, 5271.20, 'returned', NULL, NULL, NULL, '2026-10-29 00:40:10'),
(185, 91, 6, 4, 'Power Bank 20000mAh', '30bdc56250015d6e53d8f377.png', 2390.00, 1, 1600.00, 8.00, 191.20, 2198.80, 'delivered', '', '', '2026-12-20 12:44:59', '2026-12-20 12:39:01'),
(186, 91, 34, 4, 'Bluetooth Speaker (Waterproof)', '5d8cffc20894c78f321f1f3c.png', 4990.00, 1, 3500.00, 8.00, 399.20, 4590.80, 'delivered', '', '', '2026-12-20 12:44:53', '2026-12-20 12:39:01'),
(187, 92, 17, 4, 'Casio Analog Watch', '294a7dab95cc019ac7b4b90f.png', 2190.00, 1, 1300.00, 8.00, 175.20, 2014.80, 'delivered', '', '', '2026-12-20 13:09:30', '2026-12-20 13:03:46'),
(188, 93, 40, 4, 'Asus laptop', '82b3543ae0ff6b18c3b2f3ab.png', 25000.00, 1, 20000.00, 8.00, 2000.00, 23000.00, 'pending', NULL, NULL, NULL, '2026-12-22 13:13:24'),
(189, 94, 17, 4, 'Casio Analog Watch', '294a7dab95cc019ac7b4b90f.png', 2190.00, 1, 1300.00, 8.00, 175.20, 2014.80, 'pending', NULL, NULL, NULL, '2026-12-22 13:14:19'),
(190, 95, 34, 4, 'Bluetooth Speaker (Waterproof)', '5d8cffc20894c78f321f1f3c.png', 4990.00, 37, 3500.00, 8.00, 14770.40, 169859.60, 'delivered', '', '', '2026-12-22 13:33:21', '2026-12-22 13:32:04'),
(191, 96, 33, 4, 'USB-C Fast Charger 65W', '016a32b5fcfdbcc78fe2ab05.png', 1990.00, 50, 1100.00, 8.00, 7960.00, 91540.00, 'pending', NULL, NULL, NULL, '2026-12-23 10:23:42'),
(192, 97, 33, 4, 'USB-C Fast Charger 65W', '016a32b5fcfdbcc78fe2ab05.png', 1990.00, 10, 1100.00, 8.00, 1592.00, 18308.00, 'pending', NULL, NULL, NULL, '2026-12-23 13:45:23');

-- --------------------------------------------------------

--
-- Table structure for table `order_status_log`
--

CREATE TABLE `order_status_log` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `order_item_id` int(10) UNSIGNED DEFAULT NULL,
  `status` varchar(30) NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `actor` varchar(60) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_status_log`
--

INSERT INTO `order_status_log` (`id`, `order_id`, `order_item_id`, `status`, `note`, `actor`, `created_at`) VALUES
(1, 1, NULL, 'pending', 'Order placed', 'customer', '2026-10-27 12:31:18'),
(2, 2, NULL, 'pending', 'Order placed', 'customer', '2026-11-25 08:30:19'),
(3, 3, NULL, 'pending', 'Order placed', 'customer', '2026-12-01 21:12:30'),
(4, 4, NULL, 'pending', 'Order placed', 'customer', '2026-10-18 01:43:59'),
(5, 5, NULL, 'pending', 'Order placed', 'customer', '2026-11-23 21:05:41'),
(6, 6, NULL, 'pending', 'Order placed', 'customer', '2026-12-14 16:16:41'),
(7, 7, NULL, 'pending', 'Order placed', 'customer', '2026-11-26 12:27:19'),
(8, 8, NULL, 'pending', 'Order placed', 'customer', '2026-10-19 02:33:50'),
(9, 9, NULL, 'pending', 'Order placed', 'customer', '2026-11-13 16:11:48'),
(10, 10, NULL, 'pending', 'Order placed', 'customer', '2026-12-07 03:56:42'),
(11, 11, NULL, 'pending', 'Order placed', 'customer', '2026-12-07 19:59:12'),
(12, 12, NULL, 'pending', 'Order placed', 'customer', '2026-11-15 02:28:52'),
(13, 13, NULL, 'pending', 'Order placed', 'customer', '2026-10-21 20:59:19'),
(14, 14, NULL, 'pending', 'Order placed', 'customer', '2026-12-03 22:10:29'),
(15, 15, NULL, 'pending', 'Order placed', 'customer', '2026-10-27 17:28:24'),
(16, 16, NULL, 'pending', 'Order placed', 'customer', '2026-11-15 17:36:22'),
(17, 17, NULL, 'pending', 'Order placed', 'customer', '2026-11-26 09:39:22'),
(18, 18, NULL, 'pending', 'Order placed', 'customer', '2026-11-08 13:32:51'),
(19, 19, NULL, 'pending', 'Order placed', 'customer', '2026-11-16 23:23:51'),
(20, 20, NULL, 'pending', 'Order placed', 'customer', '2026-11-18 11:33:20'),
(21, 21, NULL, 'pending', 'Order placed', 'customer', '2026-12-03 12:10:00'),
(22, 22, NULL, 'pending', 'Order placed', 'customer', '2026-11-26 09:11:29'),
(23, 23, NULL, 'pending', 'Order placed', 'customer', '2026-11-23 16:28:36'),
(24, 24, NULL, 'pending', 'Order placed', 'customer', '2026-11-08 02:13:55'),
(25, 25, NULL, 'pending', 'Order placed', 'customer', '2026-10-23 17:05:00'),
(26, 26, NULL, 'pending', 'Order placed', 'customer', '2026-10-21 11:38:03'),
(27, 27, NULL, 'pending', 'Order placed', 'customer', '2026-12-06 12:12:04'),
(28, 28, NULL, 'pending', 'Order placed', 'customer', '2026-11-21 05:52:34'),
(29, 29, NULL, 'pending', 'Order placed', 'customer', '2026-11-20 21:40:48'),
(30, 30, NULL, 'pending', 'Order placed', 'customer', '2026-11-03 05:56:20'),
(31, 31, NULL, 'pending', 'Order placed', 'customer', '2026-11-17 20:29:40'),
(32, 32, NULL, 'pending', 'Order placed', 'customer', '2026-12-08 13:44:27'),
(33, 33, NULL, 'pending', 'Order placed', 'customer', '2026-10-19 08:12:36'),
(34, 34, NULL, 'pending', 'Order placed', 'customer', '2026-12-04 01:12:09'),
(35, 35, NULL, 'pending', 'Order placed', 'customer', '2026-11-07 14:37:01'),
(36, 36, NULL, 'pending', 'Order placed', 'customer', '2026-10-27 07:05:44'),
(37, 37, NULL, 'pending', 'Order placed', 'customer', '2026-12-13 21:02:04'),
(38, 38, NULL, 'pending', 'Order placed', 'customer', '2026-11-17 05:11:14'),
(39, 39, NULL, 'pending', 'Order placed', 'customer', '2026-11-21 05:48:33'),
(40, 40, NULL, 'pending', 'Order placed', 'customer', '2026-10-22 21:17:22'),
(41, 41, NULL, 'pending', 'Order placed', 'customer', '2026-10-23 21:05:27'),
(42, 42, NULL, 'pending', 'Order placed', 'customer', '2026-11-02 22:33:35'),
(43, 43, NULL, 'pending', 'Order placed', 'customer', '2026-11-05 15:07:05'),
(44, 44, NULL, 'pending', 'Order placed', 'customer', '2026-12-08 08:39:10'),
(45, 45, NULL, 'pending', 'Order placed', 'customer', '2026-11-30 07:51:38'),
(46, 46, NULL, 'pending', 'Order placed', 'customer', '2026-11-28 22:58:08'),
(47, 47, NULL, 'pending', 'Order placed', 'customer', '2026-12-09 01:59:09'),
(48, 48, NULL, 'pending', 'Order placed', 'customer', '2026-12-04 22:46:37'),
(49, 49, NULL, 'pending', 'Order placed', 'customer', '2026-12-09 20:30:34'),
(50, 50, NULL, 'pending', 'Order placed', 'customer', '2026-11-19 01:58:13'),
(51, 51, NULL, 'pending', 'Order placed', 'customer', '2026-12-10 08:11:54'),
(52, 52, NULL, 'pending', 'Order placed', 'customer', '2026-11-20 09:30:01'),
(53, 53, NULL, 'pending', 'Order placed', 'customer', '2026-10-31 17:40:16'),
(54, 54, NULL, 'pending', 'Order placed', 'customer', '2026-11-09 07:01:25'),
(55, 55, NULL, 'pending', 'Order placed', 'customer', '2026-11-21 03:29:29'),
(56, 56, NULL, 'pending', 'Order placed', 'customer', '2026-10-30 22:20:37'),
(57, 57, NULL, 'pending', 'Order placed', 'customer', '2026-11-13 20:16:11'),
(58, 58, NULL, 'pending', 'Order placed', 'customer', '2026-10-18 22:12:47'),
(59, 59, NULL, 'pending', 'Order placed', 'customer', '2026-12-11 08:08:57'),
(60, 60, NULL, 'pending', 'Order placed', 'customer', '2026-11-25 22:14:02'),
(61, 61, NULL, 'pending', 'Order placed', 'customer', '2026-11-23 17:29:50'),
(62, 62, NULL, 'pending', 'Order placed', 'customer', '2026-12-07 14:27:11'),
(63, 63, NULL, 'pending', 'Order placed', 'customer', '2026-10-18 06:27:39'),
(64, 64, NULL, 'pending', 'Order placed', 'customer', '2026-12-02 15:16:09'),
(65, 65, NULL, 'pending', 'Order placed', 'customer', '2026-11-26 09:01:30'),
(66, 66, NULL, 'pending', 'Order placed', 'customer', '2026-11-05 04:47:35'),
(67, 67, NULL, 'pending', 'Order placed', 'customer', '2026-11-22 23:35:05'),
(68, 68, NULL, 'pending', 'Order placed', 'customer', '2026-10-25 06:36:06'),
(69, 69, NULL, 'pending', 'Order placed', 'customer', '2026-11-02 07:31:14'),
(70, 70, NULL, 'pending', 'Order placed', 'customer', '2026-10-28 16:54:59'),
(71, 71, NULL, 'pending', 'Order placed', 'customer', '2026-10-23 14:57:05'),
(72, 72, NULL, 'pending', 'Order placed', 'customer', '2026-11-10 02:30:39'),
(73, 73, NULL, 'pending', 'Order placed', 'customer', '2026-12-01 08:37:50'),
(74, 74, NULL, 'pending', 'Order placed', 'customer', '2026-11-18 00:40:55'),
(75, 75, NULL, 'pending', 'Order placed', 'customer', '2026-12-06 06:36:03'),
(76, 76, NULL, 'pending', 'Order placed', 'customer', '2026-12-08 04:20:08'),
(77, 77, NULL, 'pending', 'Order placed', 'customer', '2026-11-09 15:10:06'),
(78, 78, NULL, 'pending', 'Order placed', 'customer', '2026-10-30 16:09:59'),
(79, 79, NULL, 'pending', 'Order placed', 'customer', '2026-11-23 15:42:21'),
(80, 80, NULL, 'pending', 'Order placed', 'customer', '2026-11-14 02:06:35'),
(81, 81, NULL, 'pending', 'Order placed', 'customer', '2026-10-26 11:48:43'),
(82, 82, NULL, 'pending', 'Order placed', 'customer', '2026-11-10 02:51:20'),
(83, 83, NULL, 'pending', 'Order placed', 'customer', '2026-11-08 08:30:14'),
(84, 84, NULL, 'pending', 'Order placed', 'customer', '2026-10-22 20:22:08'),
(85, 85, NULL, 'pending', 'Order placed', 'customer', '2026-11-23 05:09:43'),
(86, 86, NULL, 'pending', 'Order placed', 'customer', '2026-11-18 17:22:16'),
(87, 87, NULL, 'pending', 'Order placed', 'customer', '2026-12-06 10:58:11'),
(88, 88, NULL, 'pending', 'Order placed', 'customer', '2026-12-06 06:35:30'),
(89, 89, NULL, 'pending', 'Order placed', 'customer', '2026-11-03 06:25:41'),
(90, 90, NULL, 'pending', 'Order placed', 'customer', '2026-10-29 00:40:10'),
(91, 91, NULL, 'pending', 'Order placed', 'customer', '2026-12-20 12:39:01'),
(92, 91, 185, 'confirmed', 'Power Bank 20000mAh', 'vendor:Gadget Point', '2026-12-20 12:43:56'),
(93, 91, 186, 'confirmed', 'Bluetooth Speaker (Waterproof)', 'vendor:Gadget Point', '2026-12-20 12:44:03'),
(94, 91, 185, 'shipped', 'Power Bank 20000mAh', 'vendor:Gadget Point', '2026-12-20 12:44:37'),
(95, 91, 186, 'shipped', 'Bluetooth Speaker (Waterproof)', 'vendor:Gadget Point', '2026-12-20 12:44:50'),
(96, 91, 186, 'delivered', 'Bluetooth Speaker (Waterproof)', 'vendor:Gadget Point', '2026-12-20 12:44:53'),
(97, 91, 185, 'delivered', 'Power Bank 20000mAh', 'vendor:Gadget Point', '2026-12-20 12:44:59'),
(98, 91, NULL, 'payment paid', 'Payment marked paid by admin', 'admin', '2026-12-20 12:48:36'),
(99, 92, NULL, 'pending', 'Order placed', 'customer', '2026-12-20 13:03:46'),
(100, 92, 187, 'confirmed', 'Casio Analog Watch', 'vendor:Gadget Point', '2026-12-20 13:05:26'),
(101, 92, 187, 'processing', 'Casio Analog Watch', 'vendor:Gadget Point', '2026-12-20 13:07:13'),
(102, 92, 187, 'shipped', 'Casio Analog Watch', 'vendor:Gadget Point', '2026-12-20 13:07:15'),
(103, 92, NULL, 'payment paid', 'Payment marked paid by admin', 'admin', '2026-12-20 13:08:24'),
(104, 92, 187, 'delivered', 'Casio Analog Watch', 'vendor:Gadget Point', '2026-12-20 13:09:30'),
(105, 93, NULL, 'pending', 'Order placed', 'customer', '2026-12-22 13:13:24'),
(106, 94, NULL, 'pending', 'Order placed', 'customer', '2026-12-22 13:14:19'),
(107, 95, NULL, 'pending', 'Order placed', 'customer', '2026-12-22 13:32:04'),
(108, 95, 190, 'confirmed', 'Bluetooth Speaker (Waterproof)', 'vendor:Gadget Point', '2026-12-22 13:32:58'),
(109, 95, 190, 'processing', 'Bluetooth Speaker (Waterproof)', 'vendor:Gadget Point', '2026-12-22 13:33:13'),
(110, 95, 190, 'shipped', 'Bluetooth Speaker (Waterproof)', 'vendor:Gadget Point', '2026-12-22 13:33:14'),
(111, 95, 190, 'delivered', 'Bluetooth Speaker (Waterproof)', 'vendor:Gadget Point', '2026-12-22 13:33:21'),
(112, 95, NULL, 'payment paid', 'Payment marked paid by admin', 'admin', '2026-12-22 13:50:29'),
(113, 96, NULL, 'pending', 'Order placed', 'customer', '2026-12-23 10:23:42'),
(114, 97, NULL, 'pending', 'Order placed', 'customer', '2026-12-23 13:45:23');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` int(10) UNSIGNED NOT NULL,
  `slug` varchar(80) NOT NULL,
  `title` varchar(150) NOT NULL,
  `content` mediumtext DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `slug`, `title`, `content`, `active`, `updated_at`) VALUES
(1, 'help-support', 'Help & Support', '<h4>How can we help?</h4><p>Browse the questions below or contact our support team.</p><h5>How do I track my order?</h5><p>Use the <a href=\'track-order.php\'>Track Your Order</a> page with your order number and the email or phone number you used at checkout.</p><h5>Which payment methods do you accept?</h5><p>Cash on Delivery, bKash, Nagad and other methods shown at checkout.</p><h5>I am a seller — how do I join?</h5><p>Send a request from the <a href=\'become-seller.php\'>Become a Seller</a> page. After the marketplace admin approves it you receive a confirmation email with a link to set your password.</p>', 1, '2026-12-15 18:12:29'),
(2, 'return-refund', 'Return & Refund', '<p>You can return most items within 7 days of delivery if they are unused and in the original packaging.</p><ul><li>Contact support with your order number.</li><li>The seller will confirm the return and arrange pickup.</li><li>Refunds are processed after the item is received and checked.</li></ul>', 1, '2026-12-15 18:12:29'),
(3, 'privacy-policy', 'Privacy Policy', '<p>We collect only the information needed to process your orders and improve our service. We never sell your personal data. Payment details entered on mobile wallets are handled by the wallet provider.</p>', 1, '2026-12-15 18:12:29'),
(4, 'terms-conditions', 'Terms & Conditions', '<p>By using this marketplace you agree to provide accurate information, to pay for the orders you place, and to follow the rules for buyers and sellers. Sellers are responsible for the accuracy of their listings and for fulfilling orders on time.</p>', 1, '2026-12-15 18:12:29'),
(5, 'seller-guidelines', 'Seller Guidelines', '<ul><li>List only genuine, legal products with accurate photos and prices.</li><li>Confirm and ship orders within 2 working days.</li><li>The marketplace charges a commission on each delivered item; your rate is shown in your vendor panel.</li><li>Request payouts from your vendor panel once your balance passes the minimum amount.</li></ul>', 1, '2026-12-15 18:12:29');

-- --------------------------------------------------------

--
-- Table structure for table `password_tokens`
--

CREATE TABLE `password_tokens` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `purpose` enum('setup','reset') NOT NULL DEFAULT 'reset',
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_tokens`
--

INSERT INTO `password_tokens` (`id`, `user_id`, `token_hash`, `purpose`, `expires_at`, `used_at`, `created_at`) VALUES
(1, 1, '5e24d7b04e8125d72ca1e213a681ce268b6f12229e235e407e93eef622ac75f1', 'reset', '2026-12-19 22:25:53', '2026-12-19 21:00:02', '2026-12-19 20:25:53'),
(2, 1, '69e2491b79b86e7a869c31885199c93f40b95f828704e65b8cda334caf855016', 'reset', '2026-12-19 23:00:02', '2026-12-19 21:00:47', '2026-12-19 21:00:02'),
(3, 1, 'e6bcbb387edfc15e15e89aac90e1b5ee6a13c968ccf5541944470153cf145306', 'reset', '2026-12-20 03:32:01', '2026-12-20 01:32:07', '2026-12-20 01:32:01'),
(4, 1, '480ad16d7c244f4fb95aca8f1f5fbbacfd088946ab5de88c9d8b072725ac071d', 'reset', '2026-12-20 03:32:07', '2026-12-20 01:33:22', '2026-12-20 01:32:07'),
(5, 1, 'd9c175d7d70e3918684d9482341279fada40a016c1b30d9a02f307a2beeafef6', 'reset', '2026-12-20 03:33:22', '2026-12-20 01:36:45', '2026-12-20 01:33:22'),
(6, 1, 'cba82e4ba6074d5e57689d3076a484f7230a1ebb1eb9f11d868dfc91f6bcb6bf', 'reset', '2026-12-20 01:51:45', '2026-12-20 01:37:45', '2026-12-20 01:36:45'),
(7, 21, 'f11589af1559647db31f000bff023043381b05f623a40ebbda621401de5985c3', 'setup', '2026-12-24 14:33:54', NULL, '2026-12-21 14:33:54');

-- --------------------------------------------------------

--
-- Table structure for table `payouts`
--

CREATE TABLE `payouts` (
  `id` int(10) UNSIGNED NOT NULL,
  `vendor_id` int(10) UNSIGNED NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `method` varchar(30) NOT NULL,
  `account` varchar(120) NOT NULL,
  `status` enum('requested','paid','rejected') NOT NULL DEFAULT 'requested',
  `vendor_note` varchar(255) DEFAULT NULL,
  `admin_note` varchar(255) DEFAULT NULL,
  `transaction_ref` varchar(80) DEFAULT NULL,
  `requested_at` datetime NOT NULL DEFAULT current_timestamp(),
  `processed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payouts`
--

INSERT INTO `payouts` (`id`, `vendor_id`, `amount`, `method`, `account`, `status`, `vendor_note`, `admin_note`, `transaction_ref`, `requested_at`, `processed_at`) VALUES
(1, 4, 98697.00, 'bkash', '01711-000000', 'requested', NULL, NULL, NULL, '2026-12-20 02:35:44', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `vendor_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `brand_id` int(10) UNSIGNED DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(230) NOT NULL,
  `sku` varchar(60) DEFAULT NULL,
  `short_desc` varchar(300) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `price` decimal(12,2) NOT NULL,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `cost_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('pending','active','rejected','draft') NOT NULL DEFAULT 'pending',
  `reject_reason` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_flash` tinyint(1) NOT NULL DEFAULT 0,
  `views` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sold_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `rating_avg` decimal(3,2) NOT NULL DEFAULT 0.00,
  `rating_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `vendor_id`, `category_id`, `brand_id`, `name`, `slug`, `sku`, `short_desc`, `description`, `price`, `sale_price`, `cost_price`, `stock`, `image`, `status`, `reject_reason`, `is_featured`, `is_flash`, `views`, `sold_count`, `rating_avg`, `rating_count`, `created_at`, `updated_at`) VALUES
(6, 4, 3, 10, 'Power Bank 20000mAh', 'power-bank-20000mah', 'SKU94613', 'Genuine power bank 20000mah with warranty and fast delivery across Bangladesh.', '<p>Power Bank 20000mAh — quality guaranteed by Gadget Point.<br />\r\n100% original product<br />\r\n7 days easy return<br />\r\nFast delivery across Bangladesh</p>', 3690.00, 2390.00, 1600.00, 69, '30bdc56250015d6e53d8f377.png', 'active', NULL, 0, 1, 1645, 13, 4.50, 376, '2026-11-26 18:12:30', '2026-12-22 12:17:39'),
(17, 4, 14, 5, 'Casio Analog Watch', 'casio-analog-watch', 'SKU80211', 'Genuine casio analog watch with warranty and fast delivery across Bangladesh.', '<p>Casio Analog Watch — quality guaranteed by Gadget Point.<br />\r\n100% original product<br />\r\n7 days easy return<br />\r\nFast delivery across Bangladesh</p>', 2190.00, NULL, 1300.00, 48, '294a7dab95cc019ac7b4b90f.png', 'active', NULL, 1, 0, 2992, 7, 4.80, 152, '2026-11-10 18:12:30', '2026-12-23 10:40:36'),
(23, 3, 18, 13, 'Non-stick Cookware Set (7 pcs)', 'non-stick-cookware-set-7-pcs', 'SKU88337', 'Genuine non-stick cookware set (7 pcs) with warranty and fast delivery across Bangladesh.', '<p>Non-stick Cookware Set (7 pcs) — quality guaranteed by Home Living BD.</p><ul><li>100% original product</li><li>7 days easy return</li><li>Fast delivery across Bangladesh</li></ul>', 4990.00, 3990.00, 2600.00, 33, NULL, 'draft', NULL, 1, 0, 714, 5, 4.10, 71, '2026-11-16 18:12:30', '2026-12-20 10:56:34'),
(33, 4, 3, 10, 'USB-C Fast Charger 65W', 'usb-c-fast-charger-65w', 'SKU48306', 'Genuine usb-c fast charger 65w with warranty and fast delivery across Bangladesh.', '<p>USB-C Fast Charger 65W — quality guaranteed by Gadget Point.<br />\r\n100% original product<br />\r\n7 days easy return<br />\r\nFast delivery across Bangladesh</p>', 2490.00, 1990.00, 1100.00, 35, '016a32b5fcfdbcc78fe2ab05.png', 'active', NULL, 1, 0, 557, 66, 4.60, 720, '2026-11-15 18:12:30', '2026-12-23 13:45:23'),
(34, 4, 13, 1, 'Bluetooth Speaker (Waterproof)', 'bluetooth-speaker-waterproof', 'SKU80863', 'Genuine bluetooth speaker (waterproof) with warranty and fast delivery across Bangladesh.', '<p>Bluetooth Speaker (Waterproof) — quality guaranteed by Gadget Point.<br />\r\n100% original product<br />\r\n7 days easy return<br />\r\nFast delivery across Bangladesh</p>', 5990.00, 4990.00, 3500.00, 50, '5d8cffc20894c78f321f1f3c.png', 'active', NULL, 1, 0, 1789, 43, 4.50, 477, '2026-11-09 18:12:30', '2026-12-23 13:48:08'),
(35, 3, 8, 13, 'Notebook Set (A5, 5 pcs)', 'notebook-set-a5-5-pcs', 'SKU36726', 'Genuine notebook set (a5, 5 pcs) with warranty and fast delivery across Bangladesh.', '<p>Notebook Set (A5, 5 pcs) — quality guaranteed by Home Living BD.<br />\r\n100% original product<br />\r\n7 days easy return<br />\r\nFast delivery across Bangladesh</p>', 490.00, NULL, 220.00, 300, '4da68552f8cc51a643e6e1d5.png', 'active', NULL, 0, 0, 768, 8, 4.40, 322, '2026-12-12 18:12:30', '2026-12-22 13:59:57'),
(36, 3, 9, 13, 'Kids Building Blocks (250 pcs)', 'kids-building-blocks-250-pcs', 'SKU91012', 'Genuine kids building blocks (250 pcs) with warranty and fast delivery across Bangladesh.', '<p>Kids Building Blocks (250 pcs) — quality guaranteed by Home Living BD.<br />\r\n100% original product<br />\r\n7 days easy return<br />\r\nFast delivery across Bangladesh</p>', 1490.00, 1190.00, 650.00, 50, '67982374857d49745878ea63.png', 'active', NULL, 0, 0, 1194, 5, 4.20, 151, '2026-11-29 18:12:30', '2026-12-22 13:59:52'),
(37, 3, 10, 13, 'Car Phone Holder', 'car-phone-holder', 'SKU15677', 'Genuine car phone holder with warranty and fast delivery across Bangladesh.', '<p>Car Phone Holder — quality guaranteed by Home Living BD.<br />\r\n100% original product<br />\r\n7 days easy return<br />\r\nFast delivery across Bangladesh</p>', 690.00, NULL, 300.00, 120, 'dbcc2c1447d0e9248882cce3.png', 'active', NULL, 0, 0, 1627, 2, 4.40, 1049, '2026-12-03 18:12:30', '2026-12-20 11:02:44'),
(40, 4, 12, 4, 'Asus laptop', 'asus-laptop', 'Lap-1', 'Best laptop', '<p>size,</p>', 30000.00, 25000.00, 20000.00, 49, '82b3543ae0ff6b18c3b2f3ab.png', 'active', NULL, 1, 1, 3, 1, 0.00, 0, '2026-12-21 14:39:56', '2026-12-22 13:59:46');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image`, `sort_order`) VALUES
(1, 34, '3706d9cd984837ac7653204a.png', 0),
(2, 34, '582567f56138f1acae393520.png', 1),
(3, 34, '12523f0e877bb8b756d275aa.png', 2),
(4, 33, '6138c3ada399af385976091e.png', 0),
(5, 33, 'd5da8fed50cf0130557b8a76.png', 1),
(6, 33, '6ad7a05b57898597af17a877.png', 2),
(7, 17, '911df16bcf474ac4bd1faaf3.png', 0),
(8, 17, '2a9457c92feb8064fbf511a5.png', 1),
(9, 17, '2bf5a15644ae2a0a3f5ea183.png', 2),
(10, 37, 'bd3b7a23f88cf7a887a1f8c6.png', 0),
(11, 37, '61581ca2739774abd2e5b4b2.png', 1),
(12, 37, '9810608ab553e9fd8da0d89f.png', 2),
(13, 36, '76bbd7c945d9ae88368147aa.png', 0),
(14, 35, '46ea0c3fa4debfb306f34516.png', 0),
(15, 35, 'bcb61700eb7187dc3ef1b21d.png', 1),
(16, 35, 'e7aa1518eeb419b082643ec9.png', 2),
(17, 6, '208fbf2dbf8288a5f36fc031.png', 0),
(18, 6, '40d9084c6efc82ccaf013c70.png', 1),
(19, 6, '0d346cf1c54a03e9700e0355.png', 2);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `comment` text DEFAULT NULL,
  `status` enum('approved','hidden') NOT NULL DEFAULT 'approved',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `product_id`, `user_id`, `rating`, `comment`, `status`, `created_at`) VALUES
(10, 6, 7, 5, 'Very happy with this purchase.', 'approved', '2026-12-15 18:12:32'),
(11, 6, 8, 4, 'Very happy with this purchase.', 'approved', '2026-12-15 18:12:32'),
(12, 6, 9, 4, 'Value for money. Recommended seller.', 'approved', '2026-12-15 18:12:32');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `k` varchar(100) NOT NULL,
  `v` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`k`, `v`) VALUES
('bank_details', 'Bank: Example Bank Ltd, A/C: 0000 0000 0000, Name: Multi Shop'),
('bkash_number', '01957288638'),
('brand_sub', 'Multi-Vendor E-Commerce'),
('currency_symbol', '৳'),
('default_commission', '10'),
('flash_sale_ends_at', '2026-12-18 18:12:00'),
('footer_about', 'A trusted multi-vendor marketplace in Bangladesh. Shop from multiple verified sellers with confidence.'),
('free_shipping_over', '0'),
('mail_from', 'artsbd.com@gmail.com'),
('min_payout', '500'),
('nagad_number', '01837090666'),
('payment_methods', 'cod,bkash,nagad'),
('require_product_approval', '1'),
('shipping_inside', '60'),
('shipping_outside', '120'),
('site_logo', 'mimshop-logo.png'),
('site_name', 'Mim Shop'),
('site_url', 'http://localhost/e-commerce'),
('smtp_encryption', 'tls'),
('smtp_host', 'smtp.gmail.com'),
('smtp_pass', 'pvcelqphogjwchxb'),
('smtp_port', '587'),
('smtp_user', 'artsbd.com@gmail.com'),
('social_facebook', '#'),
('social_instagram', '#'),
('social_tiktok', '#'),
('social_youtube', '#'),
('tagline_top', 'Multi-Vendor Marketplace'),
('tagline_top2', 'Shop from Verified Sellers'),
('vendor_registration', '1');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `role` enum('admin','vendor','customer') NOT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `password_reset_required` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('active','suspended') NOT NULL DEFAULT 'active',
  `address` text DEFAULT NULL,
  `city` varchar(80) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `profile_image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role`, `name`, `email`, `phone`, `password_hash`, `password_reset_required`, `status`, `address`, `city`, `last_login`, `created_at`, `profile_image`) VALUES
(1, 'admin', 'Jahid', 'mdjhk19@gmail.com', NULL, '$2y$10$obzrpXDfqdTVuaHvj1aJJe4zNdtBhIRQukXgxYvkNXB4ZSTbxuLvG', 0, 'active', NULL, NULL, '2026-12-23 13:15:00', '2026-12-15 18:12:29', '8ea624f8512d1a11c0bf44d1.jpg'),
(4, 'vendor', 'Karim Hossain', 'homeliving@demo.test', '01717999110', '$2y$10$Hm.rYJN/9Eac1fHPjKgSNec23bUR9xf0RCsKDL6al3gQti97aGkHO', 0, 'active', NULL, 'Dhaka', '2026-12-20 10:55:09', '2026-12-15 18:12:30', NULL),
(5, 'vendor', 'Sabbir Ahmed', 'gadgetpoint@demo.test', '01718625819', '$2y$10$BOPe.Cdt/gO1EDbIzL4e5uoII4YJKl3kzvief54WPPuoVGaHW/Be.', 0, 'active', NULL, 'Sylhet', '2026-12-23 10:43:50', '2026-12-15 18:12:30', NULL),
(7, 'customer', 'Ayesha Siddika', 'customer1@demo.test', '01811569314', '$2y$10$Nd6nG1B94GSeqzwLTXYG7eRDXLROrI4yQ1Kt7..7Y3IvwoEs8QC6C', 0, 'active', 'House 43, Road 9, Dhaka', 'Dhaka', '2026-12-23 13:18:46', '2026-12-15 18:12:30', '198a6b8cd3e729e513f11390.png'),
(8, 'customer', 'Mahmudul Hasan', 'customer2@demo.test', '01817068059', '$2y$10$XCYyU.Q/2OQ8Es1f9RdW6e8buF06wwNeIAQr.Q5rkBSrm3bUKgM7.', 1, 'suspended', 'House 61, Road 20, Dhaka', 'Dhaka', NULL, '2026-12-15 18:12:30', NULL),
(9, 'customer', 'Farhana Akter', 'customer3@demo.test', '01813368713', '$2y$10$5CQC1OlGIKzu157i0VJkDuV/YUtPTObwL59hthU6bolV7vdSI1Y8C', 1, 'active', 'House 56, Road 18, Dhaka', 'Dhaka', NULL, '2026-12-15 18:12:30', NULL),
(21, 'vendor', 'susmi', 'faabishu@gmail.com', '01830437869', '$2y$10$WiC5yzOcNOuuskuZEpYRuuVO2uNiOXYphcA4wSLP8g/UEjAqzllLO', 0, 'active', 'College gate gazipur.', 'Gazipur', NULL, '2026-12-21 14:33:54', NULL),
(22, 'customer', 'TALENT BANGLA LTD', 'jahidkhanboss2712@gmail.com', '01957288638', '$2y$10$0L4fh4PXJIse9dY3Pl.2y.IDAMAEPHUPF91oUOmnLgnPzK2Q/151G', 1, 'active', 'ffsshshsh', 'Dhaka', NULL, '2026-12-23 10:38:21', NULL),
(23, 'customer', 'jahid', 'jahidkhanboss2@gmail.com', '01957288638', '$2y$10$i/Bx/J9OwIa0AGfJg4ppquEsYf5IhxQiGsWwzCVmLDxmdxkKxnbI6', 1, 'active', 'ffsshshsh', 'Dhaka', NULL, '2026-12-23 10:38:21', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `application_id` int(10) UNSIGNED DEFAULT NULL,
  `store_name` varchar(150) NOT NULL,
  `slug` varchar(160) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `tagline` varchar(190) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(80) DEFAULT NULL,
  `commission_rate` decimal(5,2) NOT NULL DEFAULT 10.00,
  `status` enum('active','suspended') NOT NULL DEFAULT 'active',
  `is_verified` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `rating_avg` decimal(3,2) NOT NULL DEFAULT 0.00,
  `rating_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `icon` varchar(40) DEFAULT NULL,
  `color` varchar(9) DEFAULT NULL,
  `payout_method` varchar(30) DEFAULT NULL,
  `payout_account` varchar(120) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`id`, `user_id`, `application_id`, `store_name`, `slug`, `logo`, `banner`, `tagline`, `description`, `phone`, `address`, `city`, `commission_rate`, `status`, `is_verified`, `is_featured`, `rating_avg`, `rating_count`, `icon`, `color`, `payout_method`, `payout_account`, `created_at`) VALUES
(3, 4, NULL, 'Home Living BD', 'home-living-bd', NULL, NULL, 'Trusted seller on Multi Shop', 'Home Living BD offers genuine products with fast delivery and easy returns.', NULL, NULL, 'Dhaka', 10.00, 'active', 1, 1, 4.70, 3100, 'bi-cup-hot', '#0891b2', 'bkash', '01711-000000', '2026-12-15 18:12:30'),
(4, 5, NULL, 'Gadget Point', 'gadget-point', '5cad0e106323b376a57703f0.png', '28ca6da37f2bdef6420f3e4b.png', 'Trusted seller on Multi Shop', 'Gadget Point offers genuine products with fast delivery and easy returns.', '', '', 'Sylhet', 8.00, 'active', 1, 1, 4.80, 1600, 'bi-truck', '#1e293b', 'bkash', '01711-000000', '2026-12-15 18:12:30'),
(7, 21, 2, 'Fabisu', 'fabisu', NULL, NULL, 'Welcome to Fabisu', '', '01830437869', 'College gate gazipur.', 'Gazipur', 5.00, 'active', 1, 0, 0.00, 0, 'bi-shop', '#2563eb', NULL, NULL, '2026-12-21 14:33:54');

-- --------------------------------------------------------

--
-- Table structure for table `vendor_applications`
--

CREATE TABLE `vendor_applications` (
  `id` int(10) UNSIGNED NOT NULL,
  `ref` varchar(20) NOT NULL,
  `owner_name` varchar(120) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `store_name` varchar(150) NOT NULL,
  `category_interest` varchar(150) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(80) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `nid_front` varchar(255) DEFAULT NULL,
  `nid_back` varchar(255) DEFAULT NULL,
  `trade_license` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `admin_note` text DEFAULT NULL,
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendor_applications`
--

INSERT INTO `vendor_applications` (`id`, `ref`, `owner_name`, `email`, `phone`, `store_name`, `category_interest`, `address`, `city`, `description`, `nid_front`, `nid_back`, `trade_license`, `status`, `admin_note`, `reviewed_by`, `reviewed_at`, `created_at`) VALUES
(1, 'APP-DEMO01', 'Shamim Reza', 'shamim.reza@demo.test', '01755000111', 'Reza Electronics', 'Electronics, Mobiles', 'Mirpur 10, Dhaka', 'Dhaka', 'We sell genuine mobile accessories and small electronics. 5 years of offline retail experience.', NULL, NULL, NULL, 'pending', NULL, NULL, NULL, '2026-12-15 18:12:32'),
(2, 'APP-8676C8', 'susmi', 'faabishu@gmail.com', '01830437869', 'Fabisu', 'Cloths', 'College gate gazipur.', 'Gazipur', '', 'doc_59b42e90f3dd102181dbfaa65e89.png', 'doc_91c826be89c298ce9f75d965f886.png', NULL, 'approved', NULL, 1, '2026-12-21 14:33:54', '2026-12-21 14:32:36');

-- --------------------------------------------------------

--
-- Table structure for table `vendor_expenses`
--

CREATE TABLE `vendor_expenses` (
  `id` int(10) UNSIGNED NOT NULL,
  `vendor_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `category` varchar(50) NOT NULL DEFAULT 'Other',
  `amount` decimal(12,2) NOT NULL,
  `expense_date` date NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendor_expenses`
--

INSERT INTO `vendor_expenses` (`id`, `vendor_id`, `title`, `category`, `amount`, `expense_date`, `note`, `created_at`) VALUES
(21, 3, 'Marketing cost', 'Marketing', 4956.00, '2026-12-10', NULL, '2026-12-15 18:12:32'),
(22, 3, 'Packaging cost', 'Packaging', 3428.00, '2026-10-28', NULL, '2026-12-15 18:12:32'),
(23, 3, 'Rent cost', 'Rent', 4070.00, '2026-11-26', NULL, '2026-12-15 18:12:32'),
(24, 3, 'Staff cost', 'Staff', 7273.00, '2026-10-30', NULL, '2026-12-15 18:12:32'),
(25, 3, 'Delivery cost', 'Delivery', 3413.00, '2026-11-06', NULL, '2026-12-15 18:12:32'),
(26, 3, 'Utilities cost', 'Utilities', 6803.00, '2026-11-17', NULL, '2026-12-15 18:12:32'),
(27, 3, 'Marketing cost', 'Marketing', 2618.00, '2026-10-22', NULL, '2026-12-15 18:12:32'),
(28, 3, 'Packaging cost', 'Packaging', 8080.00, '2026-12-14', NULL, '2026-12-15 18:12:32'),
(29, 3, 'Rent cost', 'Rent', 5612.00, '2026-11-24', NULL, '2026-12-15 18:12:32'),
(30, 3, 'Staff cost', 'Staff', 3724.00, '2026-10-27', NULL, '2026-12-15 18:12:32'),
(31, 4, 'Marketing cost', 'Marketing', 7582.00, '2026-12-03', NULL, '2026-12-15 18:12:32'),
(32, 4, 'Packaging cost', 'Packaging', 6166.00, '2026-11-22', NULL, '2026-12-15 18:12:32'),
(33, 4, 'Rent cost', 'Rent', 6509.00, '2026-12-14', NULL, '2026-12-15 18:12:32'),
(34, 4, 'Staff cost', 'Staff', 5199.00, '2026-11-30', NULL, '2026-12-15 18:12:32'),
(35, 4, 'Delivery cost', 'Delivery', 6583.00, '2026-11-23', NULL, '2026-12-15 18:12:32'),
(36, 4, 'Utilities cost', 'Utilities', 1759.00, '2026-12-08', NULL, '2026-12-15 18:12:32'),
(37, 4, 'Marketing cost', 'Marketing', 7566.00, '2026-12-09', NULL, '2026-12-15 18:12:32'),
(38, 4, 'Packaging cost', 'Packaging', 2677.00, '2026-12-01', NULL, '2026-12-15 18:12:32'),
(39, 4, 'Rent cost', 'Rent', 6978.00, '2026-11-08', NULL, '2026-12-15 18:12:32'),
(40, 4, 'Staff cost', 'Staff', 3489.00, '2026-11-24', NULL, '2026-12-15 18:12:32');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_created` (`created_at`);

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
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_parent` (`parent_id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `email_log`
--
ALTER TABLE `email_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ident` (`ident`,`created_at`);

--
-- Indexes for table `newsletter`
--
ALTER TABLE `newsletter`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_no` (`order_no`),
  ADD KEY `idx_customer` (`customer_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order` (`order_id`),
  ADD KEY `idx_vendor` (`vendor_id`,`status`),
  ADD KEY `idx_product` (`product_id`);

--
-- Indexes for table `order_status_log`
--
ALTER TABLE `order_status_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order` (`order_id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `password_tokens`
--
ALTER TABLE `password_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_hash` (`token_hash`),
  ADD KEY `fk_pt_user` (`user_id`);

--
-- Indexes for table `payouts`
--
ALTER TABLE `payouts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_vendor` (`vendor_id`,`status`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_vendor` (`vendor_id`),
  ADD KEY `idx_cat` (`category_id`),
  ADD KEY `idx_brand` (`brand_id`),
  ADD KEY `idx_status` (`status`);
ALTER TABLE `products` ADD FULLTEXT KEY `ft_search` (`name`,`short_desc`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_product` (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_product` (`user_id`,`product_id`),
  ADD KEY `idx_product` (`product_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`k`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_role` (`role`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `vendor_applications`
--
ALTER TABLE `vendor_applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ref` (`ref`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_email` (`email`);

--
-- Indexes for table `vendor_expenses`
--
ALTER TABLE `vendor_expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_vendor_date` (`vendor_id`,`expense_date`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`user_id`,`product_id`),
  ADD KEY `fk_wl_product` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `email_log`
--
ALTER TABLE `email_log`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `newsletter`
--
ALTER TABLE `newsletter`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT for table `order_status_log`
--
ALTER TABLE `order_status_log`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `password_tokens`
--
ALTER TABLE `password_tokens`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `payouts`
--
ALTER TABLE `payouts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `vendor_applications`
--
ALTER TABLE `vendor_applications`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `vendor_expenses`
--
ALTER TABLE `vendor_expenses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_oi_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_status_log`
--
ALTER TABLE `order_status_log`
  ADD CONSTRAINT `fk_osl_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `password_tokens`
--
ALTER TABLE `password_tokens`
  ADD CONSTRAINT `fk_pt_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `fk_pi_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `fk_rv_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vendors`
--
ALTER TABLE `vendors`
  ADD CONSTRAINT `fk_vendor_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `fk_wl_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
