-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Mar 13, 2026 at 05:45 AM
-- Server version: 11.8.3-MariaDB-log
-- PHP Version: 7.2.34
--
-- FIXED: Replaced incompatible collations:
--   utf8mb4_uca1400_ai_ci (MariaDB 11.x only) -> utf8mb4_unicode_ci
--   utf8mb4_0900_ai_ci (MySQL 8.0+ only) -> utf8mb4_unicode_ci

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u823344286_rahiigo_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL COMMENT 'Hashed password',
  `name` varchar(255) NOT NULL,
  `area` varchar(100) DEFAULT NULL COMMENT 'Area assigned to admin (e.g., Boisar, Palghar). NULL for super admin',
  `role` enum('admin','super_admin') DEFAULT 'admin' COMMENT 'admin = area-specific, super_admin = all areas',
  `is_active` tinyint(1) DEFAULT 1,
  `last_login` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `email`, `password`, `name`, `area`, `role`, `is_active`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'superadmin@rahiigo.com', '$2y$12$mOS4n0KcLh7n8YUSkFLKhu1sRFS5w1BukdzkZXNrAdAYwK54OuvMW', 'Super Admin', NULL, 'super_admin', 1, '2026-03-10 17:00:20', '2025-12-05 15:43:54', '2026-03-10 17:00:20');
-- --------------------------------------------------------

--
-- Table structure for table `admin_sessions`
--

CREATE TABLE `admin_sessions` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `session_token` varchar(255) NOT NULL,
  `device_info` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `pickup_lat` double DEFAULT NULL,
  `pickup_lng` double DEFAULT NULL,
  `drop_lat` double DEFAULT NULL,
  `drop_lng` double DEFAULT NULL,
  `vehicle_type` varchar(20) DEFAULT NULL,
  `status` enum('pending','accepted','ongoing','completed','cancelled') DEFAULT 'pending',
  `created_at` datetime DEFAULT NULL,
  `rental_type` varchar(50) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `start_otp` varchar(6) DEFAULT NULL,
  `end_otp` varchar(6) DEFAULT NULL,
  `payment_id` varchar(255) DEFAULT NULL,
  `razorpay_order_id` varchar(255) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `fare` int(11) DEFAULT 0 COMMENT 'Total fare in rupees',
  `distance` decimal(10,2) DEFAULT 0.00 COMMENT 'Distance in kilometers',
  `area` varchar(100) DEFAULT NULL COMMENT 'Booking area (e.g., Boisar, Palghar)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;



CREATE TABLE `booking_for_others` (
  `booking_id` int(11) NOT NULL,
  `booking_for` enum('self','other') NOT NULL DEFAULT 'self',
  `booked_for_name` varchar(80) DEFAULT NULL,
  `booked_for_phone` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `booking_for_others`
--

INSERT INTO `booking_for_others` (`booking_id`, `booking_for`, `booked_for_name`, `booked_for_phone`, `created_at`, `updated_at`) VALUES
(300, 'self', '', '', '2026-03-12 13:40:24', '2026-03-12 13:40:24'),
(301, 'self', '', '', '2026-03-12 13:40:50', '2026-03-12 13:40:50'),
(302, 'self', '', '', '2026-03-13 04:45:33', '2026-03-13 04:45:33'),
(303, 'self', '', '', '2026-03-13 04:49:24', '2026-03-13 04:49:24');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_messages`
--

CREATE TABLE `chatbot_messages` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `message` text NOT NULL,
  `sender` enum('user','bot') NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chatbot_messages`
--

INSERT INTO `chatbot_messages` (`id`, `user_id`, `message`, `sender`, `created_at`) VALUES
(1, 35, 'hi', 'user', '2026-01-13 15:54:20'),
(2, 35, 'Hello! How can I help you today?', 'bot', '2026-01-13 15:54:20'),
(3, 54, 'Delete my account', 'user', '2026-02-07 13:56:25');


-- --------------------------------------------------------

--
-- Table structure for table `drivers`
--

CREATE TABLE `drivers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `profile_image` varchar(500) DEFAULT NULL,
  `selfie_image` varchar(500) DEFAULT NULL,
  `id_card_front` varchar(500) DEFAULT NULL,
  `id_card_back` varchar(500) DEFAULT NULL,
  `referral_code` varchar(20) DEFAULT NULL,
  `referred_by` int(11) DEFAULT NULL,
  `auth_provider` enum('email','google') DEFAULT 'email',
  `provider_id` varchar(255) DEFAULT NULL,
  `email_verified` tinyint(1) DEFAULT 0,
  `phone_verified` tinyint(1) DEFAULT 0,
  `status` enum('pending','approved','rejected','suspended') DEFAULT 'pending',
  `vehicle_type` varchar(50) DEFAULT NULL,
  `lat` decimal(10,6) DEFAULT NULL,
  `lng` decimal(10,6) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT 0.0,
  `fare_per_km` decimal(6,2) DEFAULT 0.00,
  `is_active` tinyint(1) DEFAULT 0,
  `model` varchar(100) DEFAULT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `number_plate` varchar(20) DEFAULT NULL,
  `number_of_completed_rides` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `license_number` varchar(50) DEFAULT NULL,
  `area` varchar(100) DEFAULT NULL COMMENT 'Driver area (e.g., Boisar, Palghar)',
  `fcm_token` varchar(500) DEFAULT NULL,
  `points` int(11) DEFAULT 0 COMMENT 'Total points earned'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;




CREATE TABLE `driver_bank_accounts` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `account_holder_name` varchar(255) NOT NULL,
  `bank_name` varchar(255) NOT NULL,
  `account_number` varchar(50) NOT NULL,
  `ifsc_code` varchar(11) NOT NULL,
  `address` text DEFAULT NULL,
  `zipcode` varchar(10) DEFAULT NULL,
  `upi_id` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `driver_bank_accounts`
--

INSERT INTO `driver_bank_accounts` (`id`, `driver_id`, `account_holder_name`, `bank_name`, `account_number`, `ifsc_code`, `address`, `zipcode`, `upi_id`, `created_at`, `updated_at`) VALUES

-- --------------------------------------------------------

--
-- Table structure for table `driver_commission_transactions`
--

CREATE TABLE `driver_commission_transactions` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `commission_percentage` decimal(5,2) NOT NULL DEFAULT 10.00,
  `razorpay_payment_id` varchar(255) DEFAULT NULL,
  `status` enum('pending','completed','failed') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- --------------------------------------------------------

--
-- Table structure for table `driver_documents`
--

CREATE TABLE `driver_documents` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `aadhaar_front` varchar(500) DEFAULT NULL COMMENT 'Aadhaar card front image path',
  `aadhaar_back` varchar(500) DEFAULT NULL COMMENT 'Aadhaar card back image path',
  `driving_licence` varchar(500) DEFAULT NULL COMMENT 'Driving licence image path',
  `pan_card` varchar(500) DEFAULT NULL COMMENT 'PAN card image path',
  `aadhaar_front_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `aadhaar_back_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `driving_licence_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `pan_card_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `verification_status` enum('pending','in_review','approved','rejected') DEFAULT 'pending' COMMENT 'Overall verification status',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `rc_document` varchar(500) DEFAULT NULL COMMENT 'Vehicle Registration Certificate (RC) image path',
  `rc_document_status` enum('pending','approved','rejected') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



CREATE TABLE `driver_points_transactions` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `points` int(11) NOT NULL COMMENT 'Positive for earned, negative for used',
  `transaction_type` enum('ride_completed','invite_friend','referral_bonus','converted_to_cash','admin_adjustment') NOT NULL,
  `description` text DEFAULT NULL,
  `related_id` int(11) DEFAULT NULL COMMENT 'Related booking_id, referral_id, etc.',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `driver_preferences`
--

CREATE TABLE `driver_preferences` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `service_type` enum('moto','parcel') DEFAULT 'moto',
  `accept_cash` tinyint(1) DEFAULT 1,
  `auto_accept_trips` tinyint(1) DEFAULT 1,
  `exclude_low_rated_riders` tinyint(1) DEFAULT 0,
  `long_distance_trips` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `driver_preferences`
--

INSERT INTO `driver_preferences` (`id`, `driver_id`, `service_type`, `accept_cash`, `auto_accept_trips`, `exclude_low_rated_riders`, `long_distance_trips`, `created_at`, `updated_at`) VALUES
(1, 75, 'moto', 1, 1, 1, 1, '2026-01-09 14:37:08', '2026-01-15 16:56:24'),
(3, 77, 'moto', 1, 0, 0, 0, '2026-01-10 06:53:15', '2026-01-14 08:51:09'),
(4, 80, 'moto', 1, 0, 1, 1, '2026-01-10 10:14:16', '2026-01-10 10:14:20'),
(8, 85, 'moto', 1, 1, 0, 1, '2026-01-11 16:09:55', '2026-01-11 16:10:06'),
(11, 89, 'moto', 1, 1, 0, 0, '2026-01-12 07:57:09', '2026-01-14 05:59:35'),
(12, 88, 'moto', 1, 1, 0, 0, '2026-01-12 10:26:17', '2026-01-21 17:41:54'),
(15, 94, 'moto', 1, 1, 1, 0, '2026-01-12 10:35:35', '2026-01-12 10:35:35'),
(19, 57, 'moto', 1, 1, 1, 1, '2026-01-12 14:29:29', '2026-01-14 07:08:37'),
(20, 91, 'moto', 1, 1, 0, 0, '2026-01-14 03:04:09', '2026-01-14 03:05:48'),
(25, 101, 'moto', 1, 1, 1, 1, '2026-01-14 05:25:28', '2026-01-18 13:14:46'),
(26, 105, 'moto', 1, 1, 0, 1, '2026-01-14 05:37:47', '2026-01-14 05:37:47'),
(30, 103, 'moto', 1, 1, 0, 0, '2026-01-14 06:32:53', '2026-01-14 06:32:53'),
(34, 117, 'moto', 1, 0, 0, 1, '2026-01-14 09:41:08', '2026-01-26 10:09:55'),
(37, 119, 'moto', 1, 1, 0, 0, '2026-01-14 13:36:36', '2026-01-16 14:51:02'),
(43, 111, 'moto', 1, 1, 1, 1, '2026-01-14 21:09:01', '2026-02-17 17:06:57'),
(46, 124, 'moto', 1, 1, 1, 1, '2026-01-15 07:39:20', '2026-01-20 11:00:06'),
(51, 118, 'moto', 1, 1, 0, 1, '2026-01-16 08:58:17', '2026-01-16 08:58:17'),
(57, 125, 'moto', 1, 1, 0, 0, '2026-01-17 13:57:13', '2026-01-17 13:57:13'),
(58, 133, 'moto', 1, 1, 1, 1, '2026-01-18 07:31:32', '2026-01-30 03:54:43'),
(61, 126, 'moto', 1, 1, 1, 1, '2026-01-18 16:40:17', '2026-01-18 16:40:19'),
(66, 71, 'moto', 1, 1, 1, 1, '2026-01-20 16:36:20', '2026-01-20 16:36:20'),
(67, 90, 'moto', 1, 1, 0, 1, '2026-01-20 18:02:03', '2026-01-20 18:02:03'),
(69, 116, 'moto', 1, 1, 0, 1, '2026-01-22 07:00:32', '2026-01-22 07:00:32'),
(70, 100, 'moto', 1, 1, 0, 1, '2026-01-22 10:48:51', '2026-01-22 10:48:51'),
(73, 144, 'moto', 1, 1, 1, 1, '2026-02-12 06:34:31', '2026-02-18 10:38:35'),
(80, 150, 'parcel', 1, 1, 0, 1, '2026-02-14 19:12:02', '2026-02-14 19:12:15'),
(86, 154, 'moto', 1, 0, 0, 0, '2026-02-16 06:38:25', '2026-02-16 06:38:25'),
(87, 152, 'moto', 1, 1, 0, 0, '2026-02-16 09:14:01', '2026-02-21 06:28:06'),
(89, 165, 'parcel', 1, 1, 0, 0, '2026-02-17 09:23:31', '2026-02-17 09:23:31'),
(90, 168, 'moto', 1, 1, 0, 0, '2026-02-17 09:41:49', '2026-02-19 09:50:14'),
(92, 169, 'moto', 1, 1, 0, 1, '2026-02-17 10:58:27', '2026-02-17 10:58:27'),
(99, 153, 'moto', 1, 1, 1, 1, '2026-02-19 02:16:04', '2026-02-19 02:16:05'),
(101, 157, 'moto', 1, 1, 0, 0, '2026-02-19 03:54:36', '2026-02-19 03:56:00'),
(106, 176, 'moto', 1, 1, 0, 1, '2026-02-20 12:35:25', '2026-02-20 12:35:25'),
(107, 177, 'moto', 1, 0, 0, 1, '2026-02-21 06:03:55', '2026-02-21 06:03:55'),
(109, 181, 'moto', 1, 1, 1, 1, '2026-02-21 16:29:50', '2026-02-21 16:30:09'),
(112, 185, 'moto', 1, 1, 1, 1, '2026-02-26 03:45:28', '2026-03-01 16:01:27'),
(113, 184, 'moto', 1, 1, 1, 1, '2026-02-27 04:06:07', '2026-02-27 04:06:09'),
(115, 189, 'parcel', 1, 1, 1, 1, '2026-02-27 08:38:42', '2026-02-27 08:38:50'),
(124, 197, 'moto', 1, 1, 0, 0, '2026-03-06 04:26:50', '2026-03-06 04:26:50'),
(125, 200, 'moto', 1, 1, 1, 1, '2026-03-06 23:36:48', '2026-03-07 10:31:02'),
(127, 202, 'parcel', 1, 1, 1, 1, '2026-03-07 09:11:40', '2026-03-07 09:32:24'),
(132, 167, 'moto', 1, 1, 1, 1, '2026-03-08 21:16:01', '2026-03-08 21:16:01'),
(133, 195, 'moto', 1, 1, 1, 1, '2026-03-09 08:44:38', '2026-03-09 08:44:38'),
(134, 206, 'parcel', 1, 1, 0, 1, '2026-03-10 08:25:56', '2026-03-11 06:23:44'),
(136, 210, 'moto', 1, 1, 0, 0, '2026-03-12 16:00:59', '2026-03-12 16:00:59');

-- --------------------------------------------------------

--
-- Table structure for table `driver_referrals`
--

CREATE TABLE `driver_referrals` (
  `id` int(11) NOT NULL,
  `referrer_id` int(11) NOT NULL COMMENT 'Driver who referred',
  `referred_id` int(11) NOT NULL COMMENT 'Driver who was referred',
  `referral_code` varchar(20) NOT NULL,
  `status` enum('pending','completed','rewarded') DEFAULT 'pending',
  `inviter_points_awarded` tinyint(1) DEFAULT 0,
  `invitee_points_awarded` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `driver_sessions`
--

CREATE TABLE `driver_sessions` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `session_token` varchar(255) NOT NULL,
  `device_info` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;



CREATE TABLE `driver_wallet` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `balance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_earnings` decimal(10,2) NOT NULL DEFAULT 0.00,
  `commission_deducted_today` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `driver_wallet`
--

INSERT INTO `driver_wallet` (`id`, `driver_id`, `balance`, `total_earnings`, `commission_deducted_today`, `created_at`, `updated_at`) VALUES


-- --------------------------------------------------------

--
-- Table structure for table `fare_settings`
--

CREATE TABLE `fare_settings` (
  `id` int(11) NOT NULL,
  `vehicle_type` varchar(50) NOT NULL COMMENT 'Vehicle type: Bike, Car Mini, Car Sedan, etc.',
  `base_fare` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Base fare in rupees',
  `per_km` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Per kilometer rate in rupees',
  `minimum_fare` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Minimum fare in rupees',
  `is_active` tinyint(1) DEFAULT 1 COMMENT 'Whether this fare setting is active',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fare_settings`
--

INSERT INTO `fare_settings` (`id`, `vehicle_type`, `base_fare`, `per_km`, `minimum_fare`, `is_active`, `created_at`, `updated_at`) VALUES
(32, 'Auto', 23.00, 18.00, 40.00, 1, '2025-12-30 04:26:02', '2026-02-17 07:04:52'),
(33, 'Bike', 15.00, 12.00, 40.00, 1, '2025-12-30 04:26:02', '2026-02-17 07:05:11'),
(35, 'Car Mini', 40.00, 24.00, 50.00, 1, '2025-12-30 04:26:02', '2026-02-17 07:05:28'),
(37, 'RahiiGo', 55.00, 28.00, 55.00, 1, '2025-12-30 04:26:02', '2026-02-17 07:05:58'),
(38, 'RahiiGo XL', 59.00, 34.00, 60.00, 1, '2025-12-30 04:26:02', '2026-02-17 07:06:10'),
(39, 'RahiiGo Premium', 61.00, 38.00, 70.00, 1, '2025-12-30 04:26:02', '2026-02-17 07:06:24'),
(40, 'RahiiGo Premium XL', 63.00, 42.00, 130.00, 1, '2025-12-30 04:26:02', '2026-02-17 07:06:31'),
(41, 'RahiiGo Suv', 57.00, 39.00, 90.00, 1, '2025-12-30 04:26:02', '2026-02-17 07:06:40');

-- --------------------------------------------------------

--
-- Table structure for table `jwt_tokens`
--

CREATE TABLE `jwt_tokens` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `token` text NOT NULL,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_tokens`
--

CREATE TABLE `oauth_tokens` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `provider` varchar(50) NOT NULL,
  `access_token` text NOT NULL,
  `refresh_token` text DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `otps`
--

CREATE TABLE `otps` (
  `id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `otp_code` varchar(6) NOT NULL,
  `type` enum('start_ride','end_ride') NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NOT NULL,
  `is_used` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `otp_verifications`
--

CREATE TABLE `otp_verifications` (
  `id` int(11) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `otp` varchar(6) NOT NULL,
  `otp_type` enum('registration','login','forgot_password') DEFAULT 'registration',
  `is_used` tinyint(1) DEFAULT 0,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `otp_verifications`
--

INSERT INTO `otp_verifications` (`id`, `phone`, `otp`, `otp_type`, `is_used`, `expires_at`, `created_at`) VALUES


-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `razorpay_order_id` varchar(255) NOT NULL,
  `razorpay_payment_id` varchar(255) DEFAULT NULL,
  `razorpay_signature` varchar(255) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(10) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `status` enum('pending','completed','failed') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `driver_id`, `razorpay_order_id`, `razorpay_payment_id`, `razorpay_signature`, `amount`, `currency`, `payment_method`, `status`, `created_at`, `updated_at`) VALUES


CREATE TABLE `payment_failures` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `payment_id` varchar(255) DEFAULT NULL,
  `error_message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `points_conversions`
--

CREATE TABLE `points_conversions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL COMMENT 'NULL for drivers, user_id for users',
  `driver_id` int(11) DEFAULT NULL COMMENT 'NULL for users, driver_id for drivers',
  `points_used` int(11) NOT NULL,
  `cash_amount` decimal(10,2) NOT NULL COMMENT 'Cash amount in rupees',
  `conversion_rate` decimal(10,2) NOT NULL DEFAULT 2.00 COMMENT 'Points per rupee (10 points = 5 rupees = 2 points per rupee)',
  `booking_id` int(11) DEFAULT NULL COMMENT 'Booking where points were used',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ride_live_chats`
--

CREATE TABLE `ride_live_chats` (
  `id` int(11) NOT NULL,
  `booking_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `user_name` varchar(191) DEFAULT NULL,
  `user_phone` varchar(32) DEFAULT NULL,
  `status` enum('open','closed') NOT NULL DEFAULT 'open',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



--
-- Table structure for table `ride_live_chat_messages`
--

CREATE TABLE `ride_live_chat_messages` (
  `id` int(11) NOT NULL,
  `chat_id` int(11) NOT NULL,
  `sender_type` enum('user','admin') NOT NULL,
  `sender_id` int(11) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ride_live_chat_messages`
--

INSERT INTO `ride_live_chat_messages` (`id`, `chat_id`, `sender_type`, `sender_id`, `message`, `created_at`) VALUES


-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `key` varchar(100) NOT NULL COMMENT 'Setting key (e.g., driver_commission_limit)',
  `value` text NOT NULL COMMENT 'Setting value',
  `description` text DEFAULT NULL COMMENT 'Description of the setting',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES
(1, 'driver_commission_limit', '500', 'Maximum commission amount (in rupees) that drivers can hold before rides are blocked', '2026-01-13 13:13:51', '2026-01-13 13:13:51');

-- --------------------------------------------------------

--
-- Table structure for table `support_messages`
--

CREATE TABLE `support_messages` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` enum('pending','in_progress','resolved','closed') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `picture` text DEFAULT NULL,
  `device_token` varchar(500) DEFAULT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `profile_completed` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `area` varchar(100) DEFAULT NULL COMMENT 'User area (e.g., Boisar, Palghar)',
  `profile_image` varchar(255) NOT NULL,
  `referral_code` varchar(20) DEFAULT NULL,
  `points` int(11) DEFAULT 0 COMMENT 'Total points earned',
  `referred_by` int(11) DEFAULT NULL COMMENT 'User ID who referred this user',
  `wallet` decimal(10,2) DEFAULT 0.00 COMMENT 'Wallet balance in rupees',
  `referral_count` int(11) DEFAULT 0 COMMENT 'Number of successful referrals',
  `first_ride_discount_applied` tinyint(1) DEFAULT 0 COMMENT 'Whether first ride discount has been used'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;



CREATE TABLE `user_addresses` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `address_type` enum('home','work') NOT NULL,
  `address` text NOT NULL,
  `latitude` decimal(10,8) NOT NULL,
  `longitude` decimal(11,8) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_points_transactions`
--

CREATE TABLE `user_points_transactions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `points` int(11) NOT NULL COMMENT 'Positive for earned, negative for used',
  `transaction_type` enum('ride_completed','invite_friend','referral_bonus','converted_to_cash','admin_adjustment') NOT NULL,
  `description` text DEFAULT NULL,
  `related_id` int(11) DEFAULT NULL COMMENT 'Related booking_id, referral_id, etc.',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_referrals`
--

CREATE TABLE `user_referrals` (
  `id` int(11) NOT NULL,
  `referrer_id` int(11) NOT NULL COMMENT 'User who referred',
  `referred_id` int(11) NOT NULL COMMENT 'User who was referred',
  `referral_code` varchar(20) NOT NULL,
  `status` enum('pending','completed','rewarded') DEFAULT 'pending',
  `inviter_points_awarded` tinyint(1) DEFAULT 0,
  `invitee_points_awarded` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `referrer_wallet_amount` decimal(10,2) DEFAULT 0.00 COMMENT 'Amount credited to referrer wallet',
  `referred_discount_amount` decimal(10,2) DEFAULT 0.00 COMMENT 'Discount amount for referred user',
  `referred_discount_applied` tinyint(1) DEFAULT 0 COMMENT 'Whether discount was applied on first ride',
  `booking_id` int(11) DEFAULT NULL COMMENT 'Booking ID where discount was applied'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `session_token` varchar(255) NOT NULL,
  `device_info` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;



CREATE TABLE `user_wallet_transactions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL COMMENT 'Positive for credit, negative for debit',
  `transaction_type` enum('referral_bonus','ride_payment','refund','admin_adjustment','withdrawal') NOT NULL,
  `description` text DEFAULT NULL,
  `related_id` int(11) DEFAULT NULL COMMENT 'Related referral_id, booking_id, etc.',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `websocket_queue`
--

CREATE TABLE `websocket_queue` (
  `id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `data` text NOT NULL,
  `processed` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `processed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_area` (`area`),
  ADD KEY `idx_role` (`role`);

--
-- Indexes for table `admin_sessions`
--
ALTER TABLE `admin_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_token` (`session_token`),
  ADD KEY `idx_session_token` (`session_token`),
  ADD KEY `idx_admin_id` (`admin_id`),
  ADD KEY `idx_expires_at` (`expires_at`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_area` (`area`),
  ADD KEY `idx_payment_method` (`payment_method`),
  ADD KEY `idx_driver_status` (`driver_id`,`status`);

--
-- Indexes for table `booking_for_others`
--
ALTER TABLE `booking_for_others`
  ADD PRIMARY KEY (`booking_id`);

--
-- Indexes for table `chatbot_messages`
--
ALTER TABLE `chatbot_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `drivers`
--
ALTER TABLE `drivers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD UNIQUE KEY `referral_code` (`referral_code`),
  ADD KEY `referred_by` (`referred_by`),
  ADD KEY `idx_driver_phone` (`phone`),
  ADD KEY `idx_driver_email` (`email`),
  ADD KEY `idx_driver_provider` (`provider_id`),
  ADD KEY `idx_area` (`area`),
  ADD KEY `idx_driver_fcm_token` (`fcm_token`),
  ADD KEY `idx_driver_points` (`points`);

--
-- Indexes for table `driver_bank_accounts`
--
ALTER TABLE `driver_bank_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `driver_id` (`driver_id`),
  ADD KEY `idx_driver_id` (`driver_id`);

--
-- Indexes for table `driver_commission_transactions`
--
ALTER TABLE `driver_commission_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_driver_id` (`driver_id`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `driver_documents`
--
ALTER TABLE `driver_documents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_driver_documents` (`driver_id`),
  ADD KEY `idx_driver_id` (`driver_id`),
  ADD KEY `idx_verification_status` (`verification_status`);

--
-- Indexes for table `driver_points_transactions`
--
ALTER TABLE `driver_points_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_driver_id` (`driver_id`),
  ADD KEY `idx_transaction_type` (`transaction_type`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `driver_preferences`
--
ALTER TABLE `driver_preferences`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `driver_id` (`driver_id`),
  ADD KEY `idx_driver_id` (`driver_id`);

--
-- Indexes for table `driver_referrals`
--
ALTER TABLE `driver_referrals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_referral` (`referrer_id`,`referred_id`),
  ADD KEY `idx_referrer_id` (`referrer_id`),
  ADD KEY `idx_referred_id` (`referred_id`),
  ADD KEY `idx_referral_code` (`referral_code`);

--
-- Indexes for table `driver_sessions`
--
ALTER TABLE `driver_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_token` (`session_token`),
  ADD KEY `idx_driver_session_token` (`session_token`),
  ADD KEY `idx_driver_id` (`driver_id`);

--
-- Indexes for table `driver_wallet`
--
ALTER TABLE `driver_wallet`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `driver_id` (`driver_id`),
  ADD KEY `idx_driver_id` (`driver_id`),
  ADD KEY `idx_updated_at` (`updated_at`);

--
-- Indexes for table `fare_settings`
--
ALTER TABLE `fare_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vehicle_type` (`vehicle_type`),
  ADD KEY `idx_vehicle_type` (`vehicle_type`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Indexes for table `jwt_tokens`
--
ALTER TABLE `jwt_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_driver` (`driver_id`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Indexes for table `oauth_tokens`
--
ALTER TABLE `oauth_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_driver_provider` (`driver_id`,`provider`);

--
-- Indexes for table `otps`
--
ALTER TABLE `otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_id` (`booking_id`);

--
-- Indexes for table `otp_verifications`
--
ALTER TABLE `otp_verifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_phone_otp` (`phone`,`otp`),
  ADD KEY `idx_expires_at` (`expires_at`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `razorpay_order_id` (`razorpay_order_id`),
  ADD UNIQUE KEY `razorpay_payment_id` (`razorpay_payment_id`),
  ADD KEY `fk_payments_driver_id` (`driver_id`);

--
-- Indexes for table `payment_failures`
--
ALTER TABLE `payment_failures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `points_conversions`
--
ALTER TABLE `points_conversions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_driver_id` (`driver_id`),
  ADD KEY `idx_booking_id` (`booking_id`);

--
-- Indexes for table `ride_live_chats`
--
ALTER TABLE `ride_live_chats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_live_chat_user` (`user_id`),
  ADD KEY `idx_live_chat_booking` (`booking_id`),
  ADD KEY `idx_live_chat_status` (`status`);

--
-- Indexes for table `ride_live_chat_messages`
--
ALTER TABLE `ride_live_chat_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_live_chat_messages_chat` (`chat_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `key` (`key`),
  ADD KEY `idx_key` (`key`);

--
-- Indexes for table `support_messages`
--
ALTER TABLE `support_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD UNIQUE KEY `referral_code` (`referral_code`),
  ADD KEY `idx_phone` (`phone`),
  ADD KEY `idx_google_id` (`google_id`),
  ADD KEY `idx_area` (`area`),
  ADD KEY `idx_referral_code` (`referral_code`),
  ADD KEY `idx_referred_by` (`referred_by`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_address_type` (`user_id`,`address_type`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `user_points_transactions`
--
ALTER TABLE `user_points_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_transaction_type` (`transaction_type`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `user_referrals`
--
ALTER TABLE `user_referrals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_referral` (`referrer_id`,`referred_id`),
  ADD KEY `idx_referrer_id` (`referrer_id`),
  ADD KEY `idx_referred_id` (`referred_id`),
  ADD KEY `idx_referral_code` (`referral_code`),
  ADD KEY `idx_booking_id` (`booking_id`);

--
-- Indexes for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_token` (`session_token`),
  ADD KEY `idx_session_token` (`session_token`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `user_wallet_transactions`
--
ALTER TABLE `user_wallet_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_transaction_type` (`transaction_type`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `websocket_queue`
--
ALTER TABLE `websocket_queue`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_processed` (`processed`,`created_at`),
  ADD KEY `idx_type` (`type`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `admin_sessions`
--
ALTER TABLE `admin_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=304;

--
-- AUTO_INCREMENT for table `chatbot_messages`
--
ALTER TABLE `chatbot_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `drivers`
--
ALTER TABLE `drivers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=217;

--
-- AUTO_INCREMENT for table `driver_bank_accounts`
--
ALTER TABLE `driver_bank_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `driver_commission_transactions`
--
ALTER TABLE `driver_commission_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `driver_documents`
--
ALTER TABLE `driver_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT for table `driver_points_transactions`
--
ALTER TABLE `driver_points_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `driver_preferences`
--
ALTER TABLE `driver_preferences`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT for table `driver_referrals`
--
ALTER TABLE `driver_referrals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `driver_sessions`
--
ALTER TABLE `driver_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=295;

--
-- AUTO_INCREMENT for table `driver_wallet`
--
ALTER TABLE `driver_wallet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `fare_settings`
--
ALTER TABLE `fare_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `jwt_tokens`
--
ALTER TABLE `jwt_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `oauth_tokens`
--
ALTER TABLE `oauth_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `otps`
--
ALTER TABLE `otps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `otp_verifications`
--
ALTER TABLE `otp_verifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=517;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `payment_failures`
--
ALTER TABLE `payment_failures`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `points_conversions`
--
ALTER TABLE `points_conversions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ride_live_chats`
--
ALTER TABLE `ride_live_chats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ride_live_chat_messages`
--
ALTER TABLE `ride_live_chat_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `support_messages`
--
ALTER TABLE `support_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_points_transactions`
--
ALTER TABLE `user_points_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_referrals`
--
ALTER TABLE `user_referrals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=162;

--
-- AUTO_INCREMENT for table `user_wallet_transactions`
--
ALTER TABLE `user_wallet_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `websocket_queue`
--
ALTER TABLE `websocket_queue`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=428;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin_sessions`
--
ALTER TABLE `admin_sessions`
  ADD CONSTRAINT `admin_sessions_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `booking_for_others`
--
ALTER TABLE `booking_for_others`
  ADD CONSTRAINT `fk_booking_for_others_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `chatbot_messages`
--
ALTER TABLE `chatbot_messages`
  ADD CONSTRAINT `chatbot_messages_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `drivers`
--
ALTER TABLE `drivers`
  ADD CONSTRAINT `drivers_ibfk_1` FOREIGN KEY (`referred_by`) REFERENCES `drivers` (`id`);

--
-- Constraints for table `driver_documents`
--
ALTER TABLE `driver_documents`
  ADD CONSTRAINT `driver_documents_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `driver_points_transactions`
--
ALTER TABLE `driver_points_transactions`
  ADD CONSTRAINT `driver_points_transactions_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `driver_preferences`
--
ALTER TABLE `driver_preferences`
  ADD CONSTRAINT `driver_preferences_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `driver_referrals`
--
ALTER TABLE `driver_referrals`
  ADD CONSTRAINT `driver_referrals_ibfk_1` FOREIGN KEY (`referrer_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `driver_referrals_ibfk_2` FOREIGN KEY (`referred_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `driver_sessions`
--
ALTER TABLE `driver_sessions`
  ADD CONSTRAINT `driver_sessions_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `jwt_tokens`
--
ALTER TABLE `jwt_tokens`
  ADD CONSTRAINT `jwt_tokens_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `oauth_tokens`
--
ALTER TABLE `oauth_tokens`
  ADD CONSTRAINT `oauth_tokens_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `otps`
--
ALTER TABLE `otps`
  ADD CONSTRAINT `otps_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payments_driver` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`),
  ADD CONSTRAINT `fk_payments_driver_id` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`);

--
-- Constraints for table `payment_failures`
--
ALTER TABLE `payment_failures`
  ADD CONSTRAINT `payment_failures_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `ride_live_chat_messages`
--
ALTER TABLE `ride_live_chat_messages`
  ADD CONSTRAINT `fk_live_chat_messages_chat` FOREIGN KEY (`chat_id`) REFERENCES `ride_live_chats` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_messages`
--
ALTER TABLE `support_messages`
  ADD CONSTRAINT `support_messages_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`referred_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `user_addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_points_transactions`
--
ALTER TABLE `user_points_transactions`
  ADD CONSTRAINT `user_points_transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_referrals`
--
ALTER TABLE `user_referrals`
  ADD CONSTRAINT `user_referrals_ibfk_1` FOREIGN KEY (`referrer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_referrals_ibfk_2` FOREIGN KEY (`referred_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_wallet_transactions`
--
ALTER TABLE `user_wallet_transactions`
  ADD CONSTRAINT `user_wallet_transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
