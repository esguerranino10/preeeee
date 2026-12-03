-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 07:41 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laundry_shop_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`id`, `name`, `contact`, `address`, `date`, `email`) VALUES
(3, 'dale morales', '09539335850', 'wawa', '2026-11-10', 'emailkoto@yahoo'),
(4, 'nino esguerra', '2147483647', 'uno', '2026-11-25', 'email@email'),
(5, 'dale morales', '09539335850', 'wawa', '2026-11-29', 'emailkoto@yahoo');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `stock` decimal(10,3) NOT NULL DEFAULT 0.000,
  `status` varchar(100) NOT NULL DEFAULT 'In Stock',
  `category` varchar(100) DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `threshold` decimal(10,3) NOT NULL DEFAULT 0.000,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `consumption_rate` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`id`, `name`, `stock`, `status`, `category`, `unit`, `threshold`, `price`, `consumption_rate`) VALUES
(2, 'hays', 99.000, 'In Stock', 'Supplies', 'L', 90.000, 25.00, 0.00),
(3, 'detergent', 98.475, 'Low Stock', 'Consumables', 'L', 100.000, 25.00, 15.00),
(5, 'hayl', 100.000, 'In Stock', 'Supplies', 'L', 90.000, 0.00, 0.00),
(7, 'lnmlgd', 20.000, 'In Stock', 'Supplies', 'L', 10.000, 0.00, 0.00),
(8, 'fkllmfb', 48.720, 'Low Stock', 'Consumables', 'L', 50.000, 30.00, 10.00),
(9, 'hkjgv', 100.000, 'In Stock', 'Consumables', 'ML', 50.000, 20.00, 15.00);

-- --------------------------------------------------------

--
-- Table structure for table `laundry_queue`
--

CREATE TABLE `laundry_queue` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `machine_id` int(11) DEFAULT NULL,
  `stage` varchar(50) DEFAULT NULL,
  `queue_number` int(11) DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Waiting',
  `created_at` datetime DEFAULT current_timestamp(),
  `assigned_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laundry_queue`
--

INSERT INTO `laundry_queue` (`id`, `order_id`, `machine_id`, `stage`, `queue_number`, `status`, `created_at`, `assigned_at`, `completed_at`) VALUES
(1, 7, 4, 'Washer', NULL, 'Completed', '2026-11-17 02:33:05', '2026-11-27 12:17:29', '2026-11-27 13:17:19'),
(2, 12, NULL, 'Washer', NULL, 'Waiting', '2026-11-21 14:22:21', NULL, NULL),
(3, 13, NULL, 'Washer', NULL, 'Waiting', '2026-11-21 14:30:08', NULL, NULL),
(5, 3, 4, 'Washer', 1, 'Completed', '2026-11-24 10:49:42', '2026-11-24 11:24:04', '2026-11-24 12:09:42'),
(6, 4, 3, 'Washer', 2, 'Completed', '2026-11-24 10:49:42', '2026-11-24 11:24:13', '2026-11-24 12:09:42'),
(7, 5, 4, 'Washer', 3, 'Completed', '2026-11-24 10:49:42', '2026-11-24 16:53:54', '2026-11-25 16:24:51'),
(8, 6, 3, 'Washer', 4, 'Completed', '2026-11-24 10:49:42', '2026-11-24 16:54:19', '2026-11-25 16:24:51'),
(11, 3, 2, 'Dryer', 3, 'Completed', '2026-11-24 12:09:42', '2026-11-24 16:54:49', '2026-11-25 16:24:51'),
(12, 4, 1, 'Dryer', 4, 'Completed', '2026-11-24 12:09:42', '2026-11-24 16:54:53', '2026-11-25 16:24:51'),
(13, 5, 2, 'Dryer', 5, 'Completed', '2026-11-25 16:24:51', '2026-11-27 13:17:29', '2026-11-27 17:46:55'),
(14, 6, 2, 'Dryer', 6, 'Completed', '2026-11-25 16:24:51', '2026-11-27 18:10:45', '2026-11-27 19:09:12'),
(16, 7, 1, 'Dryer', 7, 'Completed', '2026-11-27 13:17:19', '2026-11-27 18:10:53', '2026-11-27 19:09:12'),
(18, 16, 4, 'Washer', NULL, 'Completed', '2026-11-27 19:50:25', '2026-11-27 19:50:48', '2026-11-27 20:35:51'),
(19, 17, 4, 'Washer', NULL, 'Completed', '2026-11-27 20:36:24', '2026-11-27 20:36:28', '2026-11-29 19:32:49'),
(20, 17, 2, 'Dryer', NULL, 'Completed', '2026-11-27 20:36:24', '2026-11-29 19:41:49', '2026-11-30 09:26:01'),
(21, 18, 4, 'Washer', NULL, 'Completed', '2026-11-29 19:43:05', '2026-11-29 19:55:46', '2026-11-30 09:26:01'),
(22, 19, 4, 'Washer', 5, 'Completed', '2026-11-30 09:26:01', '2026-12-01 09:36:42', '2026-12-01 12:57:01'),
(23, 22, 3, 'Washer', NULL, 'Completed', '2026-12-01 09:37:17', '2026-12-01 09:37:47', '2026-12-01 12:57:02');

-- --------------------------------------------------------

--
-- Table structure for table `machine`
--

CREATE TABLE `machine` (
  `id` int(11) NOT NULL,
  `mcode` varchar(100) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `capacity` varchar(100) DEFAULT NULL,
  `status` varchar(100) DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `machine`
--

INSERT INTO `machine` (`id`, `mcode`, `name`, `type`, `capacity`, `status`) VALUES
(1, 'D-04', 'Dryer 04', 'dryer', '8kg', 'Available'),
(2, 'D-04', 'Dryer 04', 'dryer', '8kg', 'Available'),
(3, 'W-04', 'Washer 04', 'washer', '10kg', 'Available'),
(4, 'W-05', 'Washer 05', 'washer', '10kg', 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `machine_sessions`
--

CREATE TABLE `machine_sessions` (
  `id` int(11) NOT NULL,
  `machine_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `process_type` varchar(50) DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `duration` int(11) DEFAULT NULL,
  `started_at` datetime DEFAULT current_timestamp(),
  `completed_at` datetime DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Running'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `machine_sessions`
--

INSERT INTO `machine_sessions` (`id`, `machine_id`, `order_id`, `process_type`, `customer_name`, `duration`, `started_at`, `completed_at`, `status`) VALUES
(1, 3, NULL, NULL, 'Test Customer', 1, '2026-11-17 21:03:58', '2026-11-17 21:05:12', 'Completed'),
(2, 3, NULL, NULL, 'Test Customer', 5, '2026-11-17 21:41:23', '2026-11-17 21:47:12', 'Completed'),
(3, 3, 13, 'Wash', 'dale', 45, '2026-11-22 16:59:15', '2026-11-22 16:59:41', 'Completed'),
(4, 3, 12, 'Wash', 'dale', 45, '2026-11-22 16:59:48', '2026-11-22 18:37:57', 'Completed'),
(5, 2, 14, 'Dry', 'dale', 45, '2026-11-22 17:01:55', '2026-11-22 18:37:58', 'Completed'),
(6, 3, 11, 'Wash', 'dale', 45, '2026-11-22 18:38:17', '2026-11-24 10:12:44', 'Completed'),
(7, 4, 1, 'Wash', 'dale', 45, '2026-11-24 10:06:41', '2026-11-24 11:00:48', 'Completed'),
(8, 3, 2, 'Wash', 'dale', 45, '2026-11-24 10:14:46', '2026-11-24 11:00:48', 'Completed'),
(9, 4, 3, 'Wash', 'dale', 45, '2026-11-24 11:24:04', '2026-11-24 12:09:42', 'Completed'),
(10, 3, 4, 'Wash', 'dale', 45, '2026-11-24 11:24:13', '2026-11-24 12:09:42', 'Completed'),
(11, 2, 1, 'Dry', 'dale', 45, '2026-11-24 11:24:16', '2026-11-24 12:09:42', 'Completed'),
(12, 1, 2, 'Dry', 'dale', 45, '2026-11-24 11:25:04', '2026-11-24 12:10:42', 'Completed'),
(13, 4, 5, 'Wash', 'dale', 45, '2026-11-24 16:53:54', '2026-11-25 16:24:51', 'Completed'),
(14, 3, 6, 'Wash', 'dale', 45, '2026-11-24 16:54:19', '2026-11-25 16:24:51', 'Completed'),
(15, 2, 3, 'Dry', 'dale', 45, '2026-11-24 16:54:49', '2026-11-25 16:24:51', 'Completed'),
(16, 1, 4, 'Dry', 'dale', 45, '2026-11-24 16:54:53', '2026-11-25 16:24:51', 'Completed'),
(17, 4, 7, 'Wash', 'dale morales', 45, '2026-11-27 12:17:29', '2026-11-27 13:17:19', 'Completed'),
(18, 2, 5, 'Dry', 'dale morales', 45, '2026-11-27 13:17:29', '2026-11-27 17:46:54', 'Completed'),
(19, 2, 6, 'Dry', 'dale morales', 45, '2026-11-27 18:10:45', '2026-11-27 19:09:12', 'Completed'),
(20, 1, 7, 'Dry', 'dale morales', 45, '2026-11-27 18:10:53', '2026-11-27 19:09:12', 'Completed'),
(21, 4, 16, 'Wash', 'dale morales', 45, '2026-11-27 19:50:48', '2026-11-27 20:35:51', 'Completed'),
(22, 4, 17, 'Wash', 'dale morales', 45, '2026-11-27 20:36:28', '2026-11-29 19:32:49', 'Completed'),
(23, 2, 17, 'Dry', 'dale morales', 45, '2026-11-29 19:41:49', '2026-11-30 09:26:01', 'Completed'),
(24, 4, 18, 'Wash', 'nino esguerra', 45, '2026-11-29 19:55:46', '2026-11-30 09:26:01', 'Completed'),
(25, 4, 19, 'Wash', 'nino esguerra', 45, '2026-12-01 09:36:42', '2026-12-01 12:57:01', 'Completed'),
(26, 3, 22, 'Wash', 'dale morales', 45, '2026-12-01 09:37:47', '2026-12-01 12:57:02', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `maintenance`
--

CREATE TABLE `maintenance` (
  `id` int(11) NOT NULL,
  `machine_id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `scheduled_date` date NOT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `done` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `maintenance`
--

INSERT INTO `maintenance` (`id`, `machine_id`, `type`, `scheduled_date`, `notes`, `done`, `created_at`) VALUES
(1, 1, 'Tub Clean', '2026-11-28', '', 0, '2026-11-27 17:46:30');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `order_type` varchar(30) NOT NULL DEFAULT 'regular',
  `order_code` varchar(100) DEFAULT NULL,
  `pick_up` date DEFAULT NULL,
  `o_status` varchar(100) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `paid` decimal(10,2) DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `order_type`, `order_code`, `pick_up`, `o_status`, `total`, `paid`, `notes`) VALUES
(3, 3, 'regular', 'ORD-20261117082128-452', '2026-11-17', 'completed', 100.00, 0.00, 'may stain'),
(4, 3, 'regular', 'ORD-20261117082632-227', '2026-11-17', 'completed', 100.00, 0.00, 'may stain'),
(5, 3, 'regular', 'ORD-20261117083608-458', '2026-11-16', 'completed', 100.00, 0.00, 'may stain to'),
(6, 3, 'regular', 'ORD-20261117122008-425', '2026-11-17', 'completed', 250.00, 0.00, 'delicate fabric'),
(7, 3, 'regular', 'ORD-20261117130305-649', '2026-11-16', 'completed', 150.00, 0.00, 'malinis dapat ang white'),
(8, 3, 'regular', 'ORD-20261117130837-386', '2026-11-18', 'pending', 50.00, 50.00, ''),
(9, 3, 'regular', 'ORD-20261117130917-995', '2026-11-18', 'pending', 50.00, 50.00, ''),
(11, 3, 'regular', 'ORD-20261121141410-236', '2026-11-02', 'completed', 20.00, 20.00, ''),
(12, 3, 'regular', 'ORD-20261121142221-962', '2026-11-22', 'completed', 20.00, 20.00, ''),
(13, 3, 'regular', 'ORD-20261121143008-136', '2026-11-22', 'completed', 20.00, 20.00, ''),
(16, 3, 'regular', 'ORD-20261127195025-528', '2026-11-16', 'completed', 20.00, 20.00, ''),
(17, 3, 'regular', 'ORD-20261127203624-683', '2026-11-28', 'completed', 110.00, 110.00, ''),
(18, 4, 'regular', 'ORD-20261129194305-562', '2026-11-29', 'completed', 30.00, 30.00, ''),
(19, 4, 'self-service', 'ORD-20261129201543-532', '2026-11-30', 'completed', 55.00, 0.00, ''),
(20, 3, 'regular', 'ORD-20261130084017-983', '2026-12-01', 'pending', 170.00, 0.00, ''),
(21, 5, 'regular', 'ORD-20261130153044-336', '2026-12-01', 'pending', 160.00, 50.00, ''),
(22, 3, 'regular', 'ORD-20261201093717-441', '2026-12-02', 'completed', 30.00, 0.00, 'wala akong concern');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `services_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `services_id`, `qty`, `price`, `total`) VALUES
(3, 3, 1, 1, 100, 100.00),
(4, 4, 1, 1, 100, 100.00),
(5, 5, 1, 1, 100, 100.00),
(6, 6, 2, 1, 150, 150.00),
(7, 6, 1, 1, 100, 100.00),
(8, 7, 1, 1, 100, 100.00),
(12, 11, 7, 1, 20, 20.00),
(13, 12, 7, 1, 20, 20.00),
(14, 13, 7, 1, 20, 20.00),
(17, 16, 7, 1, 20, 20.00),
(18, 17, 1, 1, 100, 100.00),
(19, 17, 9, 1, 10, 10.00),
(20, 18, 7, 1, 20, 20.00),
(21, 18, 9, 1, 10, 10.00),
(22, 20, 2, 1, 150, 150.00),
(23, 20, 11, 1, 20, 20.00),
(24, 21, 2, 1, 150, 150.00),
(25, 21, 9, 1, 10, 10.00),
(26, 22, 7, 1, 20, 20.00),
(27, 22, 9, 1, 10, 10.00);

-- --------------------------------------------------------

--
-- Table structure for table `order_products`
--

CREATE TABLE `order_products` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_products`
--

INSERT INTO `order_products` (`id`, `order_id`, `product_id`, `qty`, `price`, `total`) VALUES
(3, 19, 3, 1, 25.00, 25.00),
(4, 19, 8, 1, 30.00, 30.00);

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `balance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `change_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `payment_method` varchar(50) DEFAULT 'Cash',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`id`, `order_id`, `amount_paid`, `balance`, `change_amount`, `payment_method`, `created_at`) VALUES
(2, 11, 20.00, 0.00, 0.00, 'Cash', '2026-11-21 14:14:10'),
(3, 12, 20.00, 0.00, 0.00, 'Cash', '2026-11-21 14:22:21'),
(4, 13, 20.00, 0.00, 0.00, 'Cash', '2026-11-21 14:30:08'),
(6, 9, 50.00, 0.00, 0.00, 'Cash', '2026-11-24 10:39:29'),
(7, 8, 50.00, 0.00, 0.00, 'Cash', '2026-11-24 10:39:41'),
(9, 16, 20.00, 0.00, 0.00, 'Cash', '2026-11-27 19:50:25'),
(10, 17, 110.00, 0.00, 0.00, 'Cash', '2026-11-27 20:36:24'),
(11, 18, 30.00, 0.00, 0.00, 'Cash', '2026-11-29 19:43:05'),
(12, 21, 50.00, 110.00, 0.00, 'Cash', '2026-11-30 15:30:44');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `type` varchar(100) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL,
  `unit` varchar(100) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `type`, `price`, `description`, `unit`, `category`) VALUES
(1, 'service ni nino', 100, 'magaling humilot ng ano', 'kg', 'Wash and Dry'),
(2, 'kainamang bango at linis', 150, 'sobra sa bango', 'kg', NULL),
(7, 'service na mag papabango', 20, 'hays nako', '7kg', 'Wash'),
(8, 'Extra Dry', 50, 'awdawq', '7kg', 'Dry'),
(9, 'extra fabric', 10, 'sobra sa bango', '', 'Add-ons'),
(11, 'hays', 20, '', '', 'Add-ons'),
(12, 'malupitang linis', 400, 'color safe, fabric conditioner included', '10kg', 'Wash and Dry');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_log`
--

CREATE TABLE `transaction_log` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `machine_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` varchar(100) NOT NULL DEFAULT 'staff'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`) VALUES
(1, 'dale', 'dalemorales709@gmail.com', '2b26b2b5b2ed23768b585bc80352f282', 'admin'),
(2, 'nino', 'ninoesguerra@gmail.com', '6b6ed714bbf04a11070c2687ac776420', 'staff');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `laundry_queue`
--
ALTER TABLE `laundry_queue`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `machine_id` (`machine_id`);

--
-- Indexes for table `machine`
--
ALTER TABLE `machine`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `machine_sessions`
--
ALTER TABLE `machine_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `machine_id` (`machine_id`);

--
-- Indexes for table `maintenance`
--
ALTER TABLE `maintenance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `machine_id` (`machine_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_orders` (`customer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_items` (`order_id`),
  ADD KEY `fk_order_items_s` (`services_id`);

--
-- Indexes for table `order_products`
--
ALTER TABLE `order_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaction_log`
--
ALTER TABLE `transaction_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user` (`user_id`),
  ADD KEY `fk_customer` (`customer_id`),
  ADD KEY `fk_machine` (`machine_id`),
  ADD KEY `fk_order` (`order_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `laundry_queue`
--
ALTER TABLE `laundry_queue`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `machine`
--
ALTER TABLE `machine`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `machine_sessions`
--
ALTER TABLE `machine_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `maintenance`
--
ALTER TABLE `maintenance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `order_products`
--
ALTER TABLE `order_products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `transaction_log`
--
ALTER TABLE `transaction_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `laundry_queue`
--
ALTER TABLE `laundry_queue`
  ADD CONSTRAINT `laundry_queue_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `laundry_queue_ibfk_2` FOREIGN KEY (`machine_id`) REFERENCES `machine` (`id`);

--
-- Constraints for table `machine_sessions`
--
ALTER TABLE `machine_sessions`
  ADD CONSTRAINT `machine_sessions_ibfk_1` FOREIGN KEY (`machine_id`) REFERENCES `machine` (`id`);

--
-- Constraints for table `maintenance`
--
ALTER TABLE `maintenance`
  ADD CONSTRAINT `maintenance_ibfk_1` FOREIGN KEY (`machine_id`) REFERENCES `machine` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_order_items_s` FOREIGN KEY (`services_id`) REFERENCES `services` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transaction_log`
--
ALTER TABLE `transaction_log`
  ADD CONSTRAINT `fk_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_machine` FOREIGN KEY (`machine_id`) REFERENCES `machine` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
