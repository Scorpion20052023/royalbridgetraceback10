-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2025 at 09:51 PM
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
-- Database: `royalbridge_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daily_uploads`
--

CREATE TABLE `daily_uploads` (
  `id` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `daily_uploads`
--

INSERT INTO `daily_uploads` (`id`, `file_name`, `uploaded_by`, `created_at`) VALUES
(4, 'daily_1765969641.png', 14, '2025-12-17 11:07:21');

-- --------------------------------------------------------

--
-- Table structure for table `investments`
--

CREATE TABLE `investments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `rate` decimal(5,2) NOT NULL,
  `duration_days` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` enum('active','completed') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `investments`
--

INSERT INTO `investments` (`id`, `user_id`, `amount`, `rate`, `duration_days`, `start_date`, `end_date`, `status`, `created_at`) VALUES
(1, 7, 1.00, 1.30, 0, '2025-12-06', '2025-12-07', 'completed', '2025-12-06 07:30:33'),
(2, 7, 1.00, 1.30, 0, '2025-12-06', '2025-12-07', 'completed', '2025-12-06 07:56:45'),
(3, 7, 1.00, 1.30, 1, '2025-12-06', '2025-12-07', 'completed', '2025-12-06 13:13:53'),
(4, 7, 1.00, 1.30, 1, '2025-12-06', '2025-12-07', 'completed', '2025-12-06 14:02:28'),
(5, 7, 1.00, 1.30, 1, '2025-12-06', '2025-12-07', 'completed', '2025-12-06 19:33:48'),
(6, 7, 1.00, 1.30, 1, '2025-12-08', '2025-12-09', 'completed', '2025-12-08 07:32:51'),
(7, 7, 1.00, 1.30, 1, '2025-12-08', '2025-12-09', 'completed', '2025-12-08 08:41:23'),
(8, 7, 1.00, 1.50, 2, '2025-12-08', '2025-12-10', 'completed', '2025-12-08 08:43:16'),
(9, 7, 1.00, 1.30, 1, '2025-12-08', '2025-12-09', 'completed', '2025-12-08 09:37:54'),
(10, 7, 1.00, 1.30, 1, '2025-12-08', '2025-12-09', 'completed', '2025-12-08 10:00:44'),
(11, 7, 1.00, 1.30, 1, '2025-12-08', '2025-12-09', 'completed', '2025-12-08 10:07:53'),
(12, 7, 1.00, 1.30, 1, '2025-12-08', '2025-12-09', 'completed', '2025-12-08 15:48:20'),
(13, 7, 100.00, 1.30, 1, '2025-12-13', '2025-12-14', '', '2025-12-13 10:14:51'),
(14, 7, 200.00, 1.50, 2, '2025-12-13', '2025-12-15', '', '2025-12-13 11:45:36'),
(15, 7, 1000.00, 1.30, 1, '2025-12-14', '2025-12-15', '', '2025-12-13 22:32:05'),
(16, 7, 1000.00, 1.30, 1, '2025-12-14', '2025-12-15', '', '2025-12-13 22:37:56'),
(17, 7, 1000.00, 1.50, 2, '2025-12-14', '2025-12-16', '', '2025-12-13 22:38:32'),
(18, 7, 1000.00, 1.30, 1, '2025-12-14', '2025-12-15', '', '2025-12-13 22:43:13'),
(19, 7, 1000.00, 1.00, 1, '2025-12-14', '2025-12-15', '', '2025-12-13 22:53:27'),
(20, 7, 1000.00, 1.30, 1, '2025-12-14', '2025-12-15', '', '2025-12-13 23:07:55'),
(21, 7, 1000.00, 1.85, 5, '2025-12-14', '2025-12-19', 'active', '2025-12-13 23:08:41'),
(24, 7, 1000.00, 1.30, 1, '2025-12-16', '2025-12-17', '', '2025-12-16 01:14:43'),
(25, 7, 3000.00, 1.85, 5, '2025-12-16', '2025-12-21', 'active', '2025-12-16 01:22:32'),
(26, 7, 1000.00, 1.30, 1, '2025-12-16', '2025-12-17', '', '2025-12-16 01:39:50'),
(27, 14, 1000.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 11:15:24'),
(28, 14, 2000.00, 1.50, 2, '2025-12-17', '2025-12-19', 'active', '2025-12-17 11:15:36'),
(29, 12, 2500.00, 1.50, 2, '2025-12-17', '2025-12-19', 'active', '2025-12-17 12:58:13'),
(30, 7, 1500.00, 1.50, 2, '2025-12-17', '2025-12-19', 'active', '2025-12-17 13:22:15'),
(31, 7, 1000.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 13:41:50'),
(32, 7, 1000.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 13:56:08'),
(33, 7, 1200.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 14:03:31'),
(34, 7, 1200.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 14:08:32'),
(35, 7, 1300.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 14:13:53'),
(36, 7, 1360.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 14:14:30'),
(37, 7, 1350.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 14:56:04'),
(38, 7, 1000.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 15:04:22'),
(39, 7, 1230.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 16:25:59'),
(40, 7, 1250.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 16:58:36'),
(41, 7, 1340.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 16:58:57'),
(42, 6, 1000.00, 1.30, 1, '2025-12-17', '2025-12-18', 'active', '2025-12-17 20:49:30');

-- --------------------------------------------------------

--
-- Table structure for table `matured_investments`
--

CREATE TABLE `matured_investments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `investment_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `duration_days` int(11) NOT NULL,
  `matured_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `matured_investments`
--

INSERT INTO `matured_investments` (`id`, `user_id`, `investment_id`, `amount`, `duration_days`, `matured_at`) VALUES
(1, 7, 26, 1300.00, 1, '2025-12-17 11:01:22');

-- --------------------------------------------------------

--
-- Table structure for table `mpesa_logs`
--

CREATE TABLE `mpesa_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `amount` float DEFAULT NULL,
  `mpesa_ref` varchar(20) DEFAULT NULL,
  `raw_response` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mpesa_requests`
--

CREATE TABLE `mpesa_requests` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `amount` int(11) NOT NULL,
  `merchant_request_id` varchar(64) DEFAULT NULL,
  `checkout_request_id` varchar(64) DEFAULT NULL,
  `status` enum('PENDING','SUCCESS','FAILED') DEFAULT 'PENDING',
  `result_desc` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mpesa_requests`
--

INSERT INTO `mpesa_requests` (`id`, `user_id`, `phone`, `amount`, `merchant_request_id`, `checkout_request_id`, `status`, `result_desc`, `created_at`) VALUES
(1, 7, '0707746815', 100, NULL, NULL, 'PENDING', NULL, '2025-11-22 05:47:54'),
(2, 7, '0707746815', 100, '3f56-4b46-be17-a8e8f5e0447b24869', 'ws_CO_22112025100751398707746815', 'FAILED', 'The balance is insufficient for the transaction.', '2025-11-22 07:07:51'),
(3, 7, '0707746815', 10, '3e6b-4049-8062-90e8d8a090e73642', 'ws_CO_22112025100948407707746815', 'FAILED', 'Request Cancelled by user.', '2025-11-22 07:09:48'),
(4, 7, '0724070500', 50, 'e076-42ee-9eee-3d5e8c3e7c1c1379', 'ws_CO_22112025101217895724070500', 'FAILED', 'Request Cancelled by user.', '2025-11-22 07:12:18'),
(5, 7, '0724070500', 1000, 'd38e-47b6-a311-2b723935bf103181', 'ws_CO_22112025101351987724070500', 'PENDING', NULL, '2025-11-22 07:13:52'),
(6, 7, '0746280942', 20, '24bd-49d7-97db-56c7d3e91a631778', 'ws_CO_23112025014015838746280942', 'FAILED', 'No response from user.', '2025-11-22 22:40:15'),
(7, 7, '0707746815', 5, '3e6b-4049-8062-90e8d8a090e714147', 'ws_CO_23112025015800679707746815', 'SUCCESS', 'The service request is processed successfully.', '2025-11-22 22:58:00'),
(8, 10, '0708724821', 5, 'ab5a-4ac7-bf19-3e70518a4fe83670', 'ws_CO_23112025213509537708724821', 'SUCCESS', 'The service request is processed successfully.', '2025-11-23 18:35:09'),
(9, 7, '0792607527', 17777, '9d7f-4683-807f-73e1b18b22f49832', 'ws_CO_24112025113618985792607527', 'FAILED', 'Request Cancelled by user.', '2025-11-24 08:36:17'),
(10, 7, '0707746815', 10, '47bf-4fb0-8f1d-0bc74d8bb44036605', 'ws_CO_26112025044917936707746815', 'SUCCESS', 'The service request is processed successfully.', '2025-11-26 01:49:17'),
(11, 7, '0746280942', 1, '3a80-4dc9-b03e-f38e45b5117d6441', 'ws_CO_26112025062922892746280942', 'SUCCESS', 'The service request is processed successfully.', '2025-11-26 03:29:24'),
(12, 7, '0746280942', 1, 'f377-4b34-bd59-a3500cebc5786284', 'ws_CO_26112025065650000746280942', 'SUCCESS', 'The service request is processed successfully.', '2025-11-26 03:56:49'),
(13, 7, '0746280942', 1, 'f377-4b34-bd59-a3500cebc5786689', 'ws_CO_26112025073233725746280942', 'SUCCESS', 'The service request is processed successfully.', '2025-11-26 04:32:33'),
(14, 7, '0746280942', 1, 'f377-4b34-bd59-a3500cebc5786965', 'ws_CO_26112025075626041746280942', 'SUCCESS', 'The service request is processed successfully.', '2025-11-26 04:56:25'),
(15, 7, '0707746815', 1, 'e263-4700-9883-644fd9cb0f481883', 'ws_CO_27112025071035741707746815', 'PENDING', NULL, '2025-11-27 04:10:36'),
(16, 7, '0707746815', 1, '65c1-4675-96a1-ce3150ced5c66873', 'ws_CO_27112025073828584707746815', 'PENDING', NULL, '2025-11-27 04:38:29'),
(17, 7, '0707746815', 1, 'd4b5-41f0-b096-696b4cc638a83582', 'ws_CO_27112025074637722707746815', 'SUCCESS', 'The service request is processed successfully.', '2025-11-27 04:46:38'),
(18, 7, '0707746815', 1, 'd4b5-41f0-b096-696b4cc638a83593', 'ws_CO_27112025074729956707746815', 'FAILED', 'Rule limited.', '2025-11-27 04:47:30'),
(19, 7, '0713382167', 1, '8194-4ed7-b711-b21aa4f7e76512372', 'ws_CO_27112025165420868713382167', 'SUCCESS', 'The service request is processed successfully.', '2025-11-27 13:54:20'),
(20, 7, '0707746815', 1, '1d8d-4478-a27c-7a966831b1d916478', 'ws_CO_28112025072036155707746815', 'FAILED', 'The balance is insufficient for the transaction.', '2025-11-28 04:20:35'),
(21, 6, '0707746815', 1, '964c-4954-ad6f-9d91d6cc6e8616579', 'ws_CO_28112025200932910707746815', 'SUCCESS', 'The service request is processed successfully.', '2025-11-28 17:09:33'),
(22, 7, '0707746815', 10, 'bb14-4675-a9e7-fe3917fec9209192', 'ws_CO_13122025131632532707746815', 'PENDING', NULL, '2025-12-13 10:16:35'),
(23, 7, '0707746815', 15, 'd4b7-41bb-bb8a-cc6ec5ea8bfa15075', 'ws_CO_13122025132550631707746815', 'PENDING', NULL, '2025-12-13 10:25:53'),
(24, 7, '0707746815', 15, 'bb14-4675-a9e7-fe3917fec9209300', 'ws_CO_13122025133034567707746815', 'PENDING', NULL, '2025-12-13 10:30:38'),
(25, 7, '0707746815', 15, '8314-4da9-b471-0322c4e1c3854074', 'ws_CO_14122025013250515707746815', 'PENDING', NULL, '2025-12-13 22:32:53'),
(26, 7, '0707746815', 10, '8314-4da9-b471-0322c4e1c3854087', 'ws_CO_14122025013346214707746815', 'PENDING', NULL, '2025-12-13 22:33:49'),
(27, 7, '0707746815', 10, 'c6d9-42e5-8388-0da36be9c57a269', 'ws_CO_14122025144652932707746815', 'PENDING', NULL, '2025-12-14 11:46:55'),
(28, 7, '0746280942', 10, '5859-47c2-9623-65a1da3a10bb77145', 'ws_CO_14122025144659944746280942', 'PENDING', NULL, '2025-12-14 11:47:02'),
(29, 7, '0746280942', 10, 'c6d9-42e5-8388-0da36be9c57a1586', 'ws_CO_14122025181746542746280942', 'PENDING', NULL, '2025-12-14 15:17:52'),
(30, 7, '0746280942', 10, NULL, NULL, 'PENDING', NULL, '2025-12-14 15:17:56');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `reset_code` varchar(10) DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tokens`
--

CREATE TABLE `tokens` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `token_code` varchar(10) DEFAULT NULL,
  `is_used` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category` enum('deposit','investment','whatsapp','cashback','aviator','forex','affiliate','withdrawal','service_purchase','investment_principal','investment_return') NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `views` int(11) NOT NULL DEFAULT 0,
  `method` varchar(50) DEFAULT NULL,
  `status` enum('pending','success','failed','confirmed','matured') NOT NULL DEFAULT 'pending',
  `mpesa_ref` varchar(50) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `category`, `amount`, `views`, `method`, `status`, `mpesa_ref`, `description`, `created_at`) VALUES
(1, 7, 'deposit', 10.00, 0, 'mpesa', 'success', 'TKQO6B6CQT', NULL, '2025-11-26 01:49:39'),
(2, 7, 'deposit', 1.00, 0, 'mpesa', 'success', 'TKQ0HB5MJV', NULL, '2025-11-26 03:29:30'),
(3, 7, 'deposit', 1.00, 0, 'mpesa', 'success', 'TKQ0HB5JT0', NULL, '2025-11-26 03:57:02'),
(4, 7, 'deposit', 1.00, 0, 'mpesa', 'success', 'TKQ0HB5LNF', NULL, '2025-11-26 04:32:44'),
(5, 7, 'deposit', 1.00, 0, 'mpesa', 'success', 'TKQ0HB5NCF', NULL, '2025-11-26 04:56:52'),
(6, 7, 'deposit', 1.00, 0, 'mpesa', 'success', 'TKRO6B9QSH', NULL, '2025-11-27 04:46:55'),
(7, 7, 'deposit', 1.00, 0, 'mpesa', 'success', 'TKRNPBBWUA', NULL, '2025-11-27 13:54:32'),
(8, 6, 'deposit', 1.00, 0, 'mpesa', 'success', 'TKSO6BFE68', NULL, '2025-11-28 17:09:57'),
(9, 7, 'investment', 1.00, 0, 'system', 'pending', '1-day', 'Investment for 1 days at rate 1.3', '2025-12-06 07:30:33'),
(10, 7, 'investment', 1.00, 0, 'system', 'pending', '1-day', 'Investment for 1 days at rate 1.3', '2025-12-06 07:56:45'),
(11, 7, 'investment', 1.00, 0, 'system', 'pending', '1-day', 'Investment for 1 days at rate 1.3', '2025-12-08 10:00:44'),
(12, 7, 'investment', 1.00, 0, 'system', 'pending', '1-day', 'Investment for 1 days at rate 1.3', '2025-12-08 10:07:53'),
(13, 7, 'investment', 1.00, 0, 'system', 'pending', '1-day', 'Investment for 1 days at rate 1.3', '2025-12-08 15:48:20'),
(14, 7, '', 1.00, 0, 'system', 'success', NULL, 'Return from 1-day investment started on 2025-12-08', '2025-12-08 21:04:29'),
(15, 7, '', 1.00, 0, 'system', 'success', NULL, 'Return from 1-day investment started on 2025-12-08', '2025-12-08 21:04:29'),
(16, 7, '', 1.00, 0, 'system', 'success', NULL, 'Return from 1-day investment started on 2025-12-08', '2025-12-08 21:04:29'),
(17, 7, '', 1.00, 0, 'system', 'success', NULL, 'Return from 1-day investment started on 2025-12-08', '2025-12-08 21:04:29'),
(18, 7, '', 1.00, 0, 'system', 'success', NULL, 'Return from 1-day investment started on 2025-12-08', '2025-12-08 21:04:29'),
(19, 7, '', 1.00, 0, 'system', 'success', NULL, 'Return from 1-day investment started on 2025-12-08', '2025-12-08 21:04:29'),
(22, 7, '', 1.00, 0, 'system', 'success', NULL, 'Return from 2-day investment started on 2025-12-08', '2025-12-10 08:20:25'),
(23, 7, 'whatsapp', 1500.00, 10, 'system', 'success', NULL, 'Earned 1500 KES from WhatsApp upload (10 views)', '2025-12-10 11:45:27'),
(24, 7, 'whatsapp', 1500.00, 10, 'system', 'success', NULL, 'Earned 1500 KES from WhatsApp upload (10 views)', '2025-12-10 11:50:32'),
(25, 7, 'investment', 100.00, 0, 'system', 'pending', 'Confirmed', 'Investment for 1 days at rate 1.3', '2025-12-13 10:14:51'),
(26, 7, 'whatsapp', 3000.00, 20, 'system', 'success', NULL, 'Earned 3000 KES from WhatsApp upload (20 views)', '2025-12-13 10:23:49'),
(27, 7, 'investment', 200.00, 0, 'system', 'pending', 'Confirmed', 'Investment for 2 days at rate 1.5', '2025-12-13 11:45:36'),
(28, 7, 'investment', 100.00, 0, 'system', 'success', '1-day', 'Return from 1-day investment started on 2025-12-13', '2025-12-13 21:17:40'),
(29, 7, 'investment', 1000.00, 0, 'system', 'pending', 'Confirmed', 'Investment for 1 days at rate 1300', '2025-12-13 22:32:05'),
(30, 7, 'investment', 1000.00, 0, 'system', 'pending', 'Confirmed', 'Investment for 1 days at rate 1.3', '2025-12-13 22:37:56'),
(31, 7, 'investment', 1000.00, 0, 'system', 'pending', 'Confirmed', 'Investment for 2 days at rate 1.5', '2025-12-13 22:38:32'),
(32, 7, 'investment', 1000.00, 0, 'system', 'pending', 'Confirmed', 'Investment for 1 days at rate 1.3', '2025-12-13 22:43:13'),
(33, 7, 'investment', 1000.00, 0, 'system', 'pending', 'Confirmed', 'Investment for 1 days at rate 1.3', '2025-12-13 22:53:27'),
(34, 7, 'investment', 1000.00, 0, 'system', 'pending', 'Confirmed', 'Investment for 1 days at rate 1.3', '2025-12-13 23:07:55'),
(35, 7, 'investment', 1000.00, 0, 'system', 'pending', 'Confirmed', 'Investment for 5 days at rate 1.85', '2025-12-13 23:08:41'),
(36, 7, 'whatsapp', 1800.00, 12, 'system', 'success', NULL, 'Earned 1800 KES from WhatsApp upload (12 views)', '2025-12-14 00:02:16'),
(37, 7, 'whatsapp', 1200.00, 8, 'system', 'success', NULL, 'Earned 1200 KES from WhatsApp upload (8 views)', '2025-12-14 17:14:47'),
(38, 14, 'whatsapp', 18000.00, 120, 'system', 'success', NULL, 'Earned 18000 KES from WhatsApp upload (120 views)', '2025-12-14 23:41:27'),
(39, 14, 'whatsapp', 18000.00, 120, 'system', 'success', NULL, 'Earned 18000 KES from WhatsApp upload (120 views)', '2025-12-14 23:42:56'),
(40, 14, 'whatsapp', 2400.00, 16, 'system', 'success', NULL, 'Earned 2400 KES from WhatsApp upload (16 views)', '2025-12-15 23:15:55'),
(41, 14, 'whatsapp', 2100.00, 14, 'system', 'success', NULL, 'Earned 2100 KES from WhatsApp upload (14 views)', '2025-12-16 00:46:23'),
(42, 14, 'whatsapp', 2100.00, 14, 'system', 'success', NULL, 'Earned 2100 KES from WhatsApp upload (14 views)', '2025-12-16 00:51:40'),
(43, 7, 'whatsapp', 2100.00, 14, 'system', 'success', NULL, 'Earned 2100 KES from WhatsApp upload (14 views)', '2025-12-16 00:53:28'),
(44, 7, 'investment', 1000.00, 0, 'system', 'success', '1-day', NULL, '2025-12-16 01:14:43'),
(45, 7, 'investment', 1000.00, 0, 'system', 'success', '1-day', 'Investment for 1 days at rate 1.3', '2025-12-16 01:14:43'),
(46, 7, 'investment', 3000.00, 0, 'system', 'success', '5-day', NULL, '2025-12-16 01:22:32'),
(47, 7, 'investment', 3000.00, 0, 'system', 'success', '5-day', 'Investment for 5 days at rate 1.85', '2025-12-16 01:22:32'),
(48, 7, 'investment', 1000.00, 0, 'system', 'success', '1-day', NULL, '2025-12-16 01:39:50'),
(49, 7, 'investment', 1000.00, 0, 'system', 'success', '1-day', 'Investment for 1 days at rate 1.3', '2025-12-16 01:39:50'),
(50, 7, 'investment', 1300.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 11:01:22'),
(51, 7, 'investment', 1300.00, 0, 'system', 'success', '1-day', 'Return from 1-day investment started on 2025-12-16', '2025-12-17 11:01:22'),
(52, 14, 'whatsapp', 1650.00, 11, 'system', 'success', NULL, 'Earned 1650 KES from WhatsApp upload (11 views)', '2025-12-17 11:12:19'),
(53, 14, 'investment', 1000.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 11:15:24'),
(54, 14, 'investment', 1000.00, 0, 'system', 'success', '1-day', 'Investment for 1 days at rate 1.3', '2025-12-17 11:15:24'),
(55, 14, 'investment', 2000.00, 0, 'system', 'success', '2-day', NULL, '2025-12-17 11:15:36'),
(56, 14, 'investment', 2000.00, 0, 'system', 'success', '2-day', 'Investment for 2 days at rate 1.5', '2025-12-17 11:15:36'),
(57, 7, 'service_purchase', 1000.00, 0, 'system', 'success', 'PKG_PURCHASE', 'Purchased package: Elite Membership', '2025-12-17 11:51:12'),
(58, 14, 'service_purchase', 1000.00, 0, 'system', 'success', 'PKG_PURCHASE', 'Purchased package: Elite Membership', '2025-12-17 12:03:36'),
(59, 7, 'service_purchase', 5000.00, 0, 'system', 'success', 'Grand Membership', 'Purchased package: Grand Membership', '2025-12-17 12:37:32'),
(60, 14, 'service_purchase', 2500.00, 0, 'system', 'success', 'Prestige Membership', 'Purchased package: Prestige Membership', '2025-12-17 12:46:31'),
(61, 12, 'service_purchase', 1000.00, 0, 'system', 'success', 'Elite Membership', 'Purchased package: Elite Membership', '2025-12-17 12:57:14'),
(62, 12, 'whatsapp', 1500.00, 10, 'system', 'success', NULL, 'Earned 1500 KES from WhatsApp upload (10 views)', '2025-12-17 12:57:49'),
(63, 12, 'investment', 2500.00, 0, 'system', 'success', '2-day', NULL, '2025-12-17 12:58:13'),
(64, 12, 'investment', 2500.00, 0, 'system', 'success', '2-day', 'Investment for 2 days at rate 1.5', '2025-12-17 12:58:13'),
(65, 7, 'investment', 1500.00, 0, 'system', 'success', '2-day', NULL, '2025-12-17 13:22:15'),
(66, 7, 'investment', 1500.00, 0, 'system', 'success', '2-day', 'Investment for 2 days at rate 1.5', '2025-12-17 13:22:15'),
(67, 7, 'investment', 1000.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 13:41:50'),
(68, 7, 'investment', 1000.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 13:56:08'),
(69, 7, 'investment', 1200.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 14:03:31'),
(70, 7, 'investment', 1200.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 14:08:32'),
(71, 7, 'investment', 1300.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 14:13:53'),
(72, 7, 'investment', 1360.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 14:14:30'),
(73, 7, 'whatsapp', 1650.00, 11, 'system', 'success', NULL, 'Earned 1650 KES from WhatsApp upload (11 views)', '2025-12-17 14:41:47'),
(74, 7, 'investment', 1350.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 14:56:04'),
(75, 7, 'investment', 1000.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 15:04:22'),
(76, 7, 'investment', 1230.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 16:25:59'),
(77, 14, 'investment', 100.00, 0, 'system', 'success', '1-day-test', NULL, '2025-12-17 16:51:20'),
(78, 14, 'investment', 100.00, 0, 'system', 'success', '1-day-test', NULL, '2025-12-17 16:55:27'),
(79, 7, 'investment', 1250.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 16:58:36'),
(80, 7, 'investment', 1340.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 16:58:57'),
(81, 12, 'service_purchase', 2500.00, 0, 'system', 'success', 'Prestige Membership', 'Purchased package: Prestige Membership', '2025-12-17 20:00:50'),
(82, 12, 'service_purchase', 3500.00, 0, 'system', 'success', 'Deluxe Membership', 'Purchased package: Deluxe Membership', '2025-12-17 20:22:03'),
(83, 12, 'cashback', 7000.00, 0, 'system', 'success', 'Cashback for Deluxe Membership', NULL, '2025-12-17 20:22:03'),
(84, 14, 'service_purchase', 3500.00, 0, 'system', 'success', 'Deluxe Membership', 'Purchased package: Deluxe Membership', '2025-12-17 20:44:39'),
(85, 14, 'cashback', 7000.00, 0, 'system', 'success', 'Deluxe Membership', NULL, '2025-12-17 20:44:39'),
(86, 6, 'whatsapp', 18450.00, 123, 'system', 'success', NULL, 'Earned 18450 KES from WhatsApp upload (123 views)', '2025-12-17 20:48:18'),
(87, 6, 'investment', 1000.00, 0, 'system', 'success', '1-day', NULL, '2025-12-17 20:49:30');

--
-- Triggers `transactions`
--
DELIMITER $$
CREATE TRIGGER `trg_transactions_after_insert_credit` AFTER INSERT ON `transactions` FOR EACH ROW BEGIN
  
  IF NEW.category IN ('deposit','affiliate','whatsapp','aviator','forex') 
     AND NEW.status = 'success' THEN
    UPDATE wallets
    SET 
      account_total = account_total + NEW.amount,
      account_balance = account_balance + NEW.amount,
      
      total_deposits = IF(NEW.category='deposit', total_deposits + NEW.amount, total_deposits),
      affiliate_total = IF(NEW.category='affiliate', affiliate_total + NEW.amount, affiliate_total),
      
      whatsapp_balance = IF(NEW.category='whatsapp', whatsapp_balance + NEW.amount, whatsapp_balance)
      
    WHERE user_id = NEW.user_id;
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_transactions_after_insert_withdraw` AFTER INSERT ON `transactions` FOR EACH ROW BEGIN
  IF NEW.category = 'withdrawal' AND NEW.status = 'success' THEN
    UPDATE wallets
    SET 
      total_withdrawn = total_withdrawn + NEW.amount,
      account_balance = account_balance - NEW.amount
    WHERE user_id = NEW.user_id;
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `package` varchar(50) DEFAULT 'NO PACKAGE',
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `phone` varchar(20) NOT NULL,
  `first_login_shown` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `package`, `password`, `created_at`, `phone`, `first_login_shown`) VALUES
(6, 'Alfred Frank', 'cyraxpunisher@gmail.com', 'NO PACKAGE', '$2y$10$9SPmRy2HIcFEu5e0KI6O0e71sv1ltQiw7MQUntv6Vzt7tdOyreFIG', '2025-11-18 16:08:27', '0746280942', 1),
(7, 'GhostFace', 'alvaeuv66@gmail.com', 'Grand Membership', '$2y$10$lMze3AaWPhFzDSyIcQMoZe9f9shcVTGPuTPo34HGm.UTR7ir22SS.', '2025-11-18 18:12:43', '0707746815', 1),
(8, 'Franklin', 'cyrax6ix9ine@gmail.com', 'NO PACKAGE', '$2y$10$pcTCdKG7gdO69mINKNGCEeD4tATXUxd0jTPmXmGEg20.PkBXFYCYO', '2025-11-21 00:09:34', '0713382167', 1),
(9, 'michaelkitheka', 'michaelkitheka@gmail.com', 'NO PACKAGE', '$2y$10$sN09yM/T6b3a5QhGuYoCL.ZztChP/boEHLv5LsRgbs.VsuuHMEHHe', '2025-11-21 01:12:35', '0712345679', 0),
(10, 'cynish', 'cynthiakingoti@gmail.com', 'NO PACKAGE', '$2y$10$qcHRyYniQlpfTGOmWplemOCID/wZUdzgJzLxOCqx0vbFwWPtdjG2O', '2025-11-23 18:23:30', '0708724821', 1),
(11, 'Cynthia', 'cynthia@gmail.com', 'NO PACKAGE', '$2y$10$Tl3P4t6Cn65sX1xiYu1v2.Xjt6q0H8QDzoJxT93mutsRq03iy7No.', '2025-11-30 14:29:45', '0737684906', 1),
(12, 'Alfred', 'cyraxpunishers@gmail.com', 'Deluxe Membership', '$2y$10$/EzK/sZWkUo/5C5ZwibsZeQPCQINwxEdnfr6FB8nK6/z4gZM4uBLu', '2025-12-02 08:28:38', '0700000000', 1),
(13, 'OchiengFA', 'ochiengfrank@gmail.com', 'NO PACKAGE', '$2y$10$JUZN.mkSS/9Ru3sFZns8ouJdt.Spnoh0qK4Nc6gnKu83ILmwZD0YS', '2025-12-05 10:59:08', '0707746814', 0),
(14, 'Peter254', 'peter254254@gmail.com', 'Deluxe Membership', '$2y$10$OVRZAMChQGAUHN0Cq2OrU.pBFXSmOkoiLXy3w9aCreFGRO6pS2CnK', '2025-12-14 22:30:16', '0712345678', 1);

-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--

CREATE TABLE `wallets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `deposit_balance` decimal(12,2) DEFAULT 0.00,
  `total_deposits` decimal(12,2) DEFAULT 0.00,
  `invested_capital` decimal(12,2) DEFAULT 0.00,
  `affiliate_balance` decimal(12,2) DEFAULT 0.00,
  `affiliate_total` decimal(12,2) DEFAULT 0.00,
  `whatsapp_balance` decimal(12,2) DEFAULT 0.00,
  `account_balance` decimal(12,2) DEFAULT 0.00,
  `account_total` decimal(12,2) DEFAULT 0.00,
  `cashback_balance` decimal(12,2) DEFAULT 0.00,
  `total_withdrawn` decimal(12,2) DEFAULT 0.00,
  `cashback_withdrawn` decimal(12,2) DEFAULT 0.00,
  `whatsapp_withdrawn` decimal(12,2) DEFAULT 0.00,
  `affiliate_withdrawn` decimal(12,2) DEFAULT 0.00,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wallets`
--

INSERT INTO `wallets` (`id`, `user_id`, `deposit_balance`, `total_deposits`, `invested_capital`, `affiliate_balance`, `affiliate_total`, `whatsapp_balance`, `account_balance`, `account_total`, `cashback_balance`, `total_withdrawn`, `cashback_withdrawn`, `whatsapp_withdrawn`, `affiliate_withdrawn`, `updated_at`) VALUES
(1, 7, 78770.00, 118016.00, 17954.60, 0.00, 0.00, 12750.00, 3866.00, 27356.00, 0.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 16:58:57'),
(2, 7, 78770.00, 16.00, 17954.60, 0.00, 0.00, 21750.00, 866.00, 24356.00, 0.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 16:58:57'),
(3, 7, 78770.00, 16.00, 17954.60, 0.00, 0.00, 21750.00, 866.00, 24356.00, 0.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 16:58:57'),
(4, 7, 78770.00, 16.00, 17954.60, 0.00, 0.00, 21750.00, 866.00, 24356.00, 0.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 16:58:57'),
(5, 7, 78770.00, 16.00, 17954.60, 0.00, 0.00, 21750.00, 866.00, 24356.00, 0.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 16:58:57'),
(6, 7, 78770.00, 16.00, 17954.60, 0.00, 0.00, 21750.00, 866.00, 24356.00, 0.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 16:58:57'),
(7, 7, 78770.00, 16.00, 17954.60, 0.00, 0.00, 21750.00, 866.00, 24356.00, 0.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 16:58:57'),
(8, 6, 99000.00, 100000.00, 0.00, 0.00, 0.00, 18450.00, 117450.00, 118450.00, 0.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 20:49:30'),
(9, 12, 88000.00, 100000.00, 0.00, 0.00, 0.00, 1500.00, 93000.00, 101500.00, 7000.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 20:22:03'),
(10, 13, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, '2025-12-05 10:59:08'),
(11, 14, 99500.00, 110000.00, 100.00, 0.00, 0.00, 44250.00, 140350.00, 147050.00, 7000.00, 0.00, 0.00, 0.00, 0.00, '2025-12-17 20:44:39');

--
-- Triggers `wallets`
--
DELIMITER $$
CREATE TRIGGER `init_account_with_deposit` BEFORE INSERT ON `wallets` FOR EACH ROW BEGIN
  -- Initialize account_balance to include any starting deposit
  SET NEW.account_balance = COALESCE(NEW.account_balance, 0) + COALESCE(NEW.deposit_balance, 0);

  -- Initialize account_total to include starting deposit inflow (lifetime credits)
  SET NEW.account_total = COALESCE(NEW.account_total, 0) + GREATEST(COALESCE(NEW.deposit_balance, 0), 0);

  -- Guard against negatives
  IF NEW.account_balance < 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'account_balance cannot be negative on insert';
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `init_account_with_invested_capital` BEFORE INSERT ON `wallets` FOR EACH ROW BEGIN
  -- Initialize account_balance to include any starting invested_capital
  SET NEW.account_balance = COALESCE(NEW.account_balance, 0) + COALESCE(NEW.invested_capital, 0);

  -- Initialize account_total to include starting invested_capital inflow
  SET NEW.account_total = COALESCE(NEW.account_total, 0) + GREATEST(COALESCE(NEW.invested_capital, 0), 0);

  IF NEW.account_balance < 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'account_balance cannot be negative on insert';
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `prevent_negative_wallets` BEFORE UPDATE ON `wallets` FOR EACH ROW BEGIN
    IF NEW.deposit_balance     < 0 OR
       NEW.total_deposits      < 0 OR
       NEW.invested_capital    < 0 OR
       NEW.affiliate_balance   < 0 OR
       NEW.affiliate_total     < 0 OR
       NEW.whatsapp_balance    < 0 OR
       NEW.account_balance     < 0 OR
       NEW.account_total       < 0 OR
       NEW.cashback_balance    < 0 OR
       NEW.total_withdrawn     < 0 OR
       NEW.cashback_withdrawn  < 0 OR
       NEW.whatsapp_withdrawn  < 0 OR
       NEW.affiliate_withdrawn < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Wallet balances cannot go below zero';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `sync_account_with_deposit` BEFORE UPDATE ON `wallets` FOR EACH ROW BEGIN
  DECLARE deposit_delta DECIMAL(12,2);
  SET deposit_delta = NEW.deposit_balance - OLD.deposit_balance;

  -- Adjust account_balance by the delta (up or down)
  IF deposit_delta <> 0 THEN
    SET NEW.account_balance = OLD.account_balance + deposit_delta;
  END IF;

  -- Only increment account_total when deposit increases
  IF deposit_delta > 0 THEN
    SET NEW.account_total = OLD.account_total + deposit_delta;
  END IF;

  -- Guard against negatives
  IF NEW.account_balance < 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'account_balance cannot go below zero (sync from deposit_balance)';
  END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `sync_account_with_invested_capital` BEFORE UPDATE ON `wallets` FOR EACH ROW BEGIN
  DECLARE capital_delta DECIMAL(12,2);
  SET capital_delta = NEW.invested_capital - OLD.invested_capital;

  -- Adjust account_balance up or down
  IF capital_delta <> 0 THEN
    SET NEW.account_balance = OLD.account_balance + capital_delta;
  END IF;

  -- Only increment account_total when invested_capital increases
  IF capital_delta > 0 THEN
    SET NEW.account_total = OLD.account_total + capital_delta;
  END IF;

  -- Guard against negatives
  IF NEW.account_balance < 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'account_balance cannot go below zero (sync from invested_capital)';
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `whatsapp_uploads`
--

CREATE TABLE `whatsapp_uploads` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `views` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `whatsapp_uploads`
--

INSERT INTO `whatsapp_uploads` (`id`, `user_id`, `file_name`, `views`, `amount`, `created_at`) VALUES
(1, 7, 'WA_1765367127_7218.jpeg', 10, 1500.00, '2025-12-10 11:45:27'),
(2, 7, 'WA_1765367432_4911.png', 10, 1500.00, '2025-12-10 11:50:32'),
(3, 7, 'WA_1765619862_2383.jpg', 100, 15000.00, '2025-12-13 09:57:42'),
(4, 7, 'WA_1765620857_8849.jpeg', 100, 15000.00, '2025-12-13 10:14:17'),
(5, 7, 'WA_1765621429_9752.png', 20, 3000.00, '2025-12-13 10:23:49'),
(6, 7, 'WA_1765670536_9988.jpg', 12, 1800.00, '2025-12-14 00:02:16'),
(7, 7, 'WA_1765732487_7684.png', 8, 1200.00, '2025-12-14 17:14:47'),
(8, 14, 'WA_1765755687_2326.jpg', 120, 18000.00, '2025-12-14 23:41:27'),
(9, 14, 'WA_1765755776_2722.jpg', 120, 18000.00, '2025-12-14 23:42:56'),
(10, 14, 'WA_1765840555_2130.jpg', 16, 2400.00, '2025-12-15 23:15:55'),
(11, 14, 'WA_1765845983_8552.jpg', 14, 2100.00, '2025-12-16 00:46:23'),
(12, 14, 'WA_1765846300_4008.jpg', 14, 2100.00, '2025-12-16 00:51:40'),
(13, 7, 'WA_1765846408_5815.png', 14, 2100.00, '2025-12-16 00:53:28'),
(14, 14, 'WA_1765969939_2346.jpg', 11, 1650.00, '2025-12-17 11:12:19'),
(15, 12, 'WA_1765976269_4012.jpg', 10, 1500.00, '2025-12-17 12:57:49'),
(16, 7, 'WA_1765982507_8140.jpg', 11, 1650.00, '2025-12-17 14:41:47'),
(17, 6, 'WA_1766004498_1182.jpg', 123, 18450.00, '2025-12-17 20:48:18');

-- --------------------------------------------------------

--
-- Table structure for table `withdrawals`
--

CREATE TABLE `withdrawals` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `amount` float DEFAULT NULL,
  `source` enum('cashback','whatsapp','referrals','invested') DEFAULT NULL,
  `token_code` varchar(10) DEFAULT NULL,
  `status` enum('pending','approved','declined') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `daily_uploads`
--
ALTER TABLE `daily_uploads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `investments`
--
ALTER TABLE `investments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `matured_investments`
--
ALTER TABLE `matured_investments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `mpesa_logs`
--
ALTER TABLE `mpesa_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mpesa_requests`
--
ALTER TABLE `mpesa_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tokens`
--
ALTER TABLE `tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_wallet_user` (`user_id`);

--
-- Indexes for table `whatsapp_uploads`
--
ALTER TABLE `whatsapp_uploads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `withdrawals`
--
ALTER TABLE `withdrawals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `daily_uploads`
--
ALTER TABLE `daily_uploads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `investments`
--
ALTER TABLE `investments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `matured_investments`
--
ALTER TABLE `matured_investments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `mpesa_logs`
--
ALTER TABLE `mpesa_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mpesa_requests`
--
ALTER TABLE `mpesa_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tokens`
--
ALTER TABLE `tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `wallets`
--
ALTER TABLE `wallets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `whatsapp_uploads`
--
ALTER TABLE `whatsapp_uploads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `withdrawals`
--
ALTER TABLE `withdrawals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `investments`
--
ALTER TABLE `investments`
  ADD CONSTRAINT `investments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `matured_investments`
--
ALTER TABLE `matured_investments`
  ADD CONSTRAINT `matured_investments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tokens`
--
ALTER TABLE `tokens`
  ADD CONSTRAINT `tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `wallets`
--
ALTER TABLE `wallets`
  ADD CONSTRAINT `fk_wallet_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `whatsapp_uploads`
--
ALTER TABLE `whatsapp_uploads`
  ADD CONSTRAINT `whatsapp_uploads_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `withdrawals`
--
ALTER TABLE `withdrawals`
  ADD CONSTRAINT `withdrawals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
