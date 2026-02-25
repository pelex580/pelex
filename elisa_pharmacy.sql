-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 24, 2026 at 02:57 PM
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
-- Database: `elisa_pharmacy`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'admin', '$2y$10$z62k1hvAbLKUU4YzaDLI4.nNnMZeFqddWbuFnZRzc62Bh4etHRnUG', '2026-02-23 14:48:21');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT 1,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `session_id`, `product_id`, `quantity`, `added_at`) VALUES
(1, '4uagtuvjschvin1ma3agtabt75', 2, 1, '2026-02-23 14:48:57'),
(2, '4uagtuvjschvin1ma3agtabt75', 3, 1, '2026-02-23 14:49:00');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_email` varchar(255) DEFAULT NULL,
  `customer_phone` varchar(20) DEFAULT NULL,
  `customer_address` text DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` varchar(50) DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `session_id`, `user_email`, `customer_name`, `customer_email`, `customer_phone`, `customer_address`, `total_amount`, `status`, `created_at`) VALUES
(1, 'oggfmhn1vqskuhnb4kkai7kvnm', 'elisankurunziza@gmail.com', 'pelex', 'elisankurunziza@gmail.com', '0739999999', 'kgl', 9.49, 'completed', '2026-02-23 17:12:46'),
(2, 'c6c6hamlmmr6e8v0g5el388rae', 'elisankurunziza@gmail.com', 'elisa', 'elisankurunziza@gmail.com', '0788888888', 'kny', 6.79, 'completed', '2026-02-24 09:21:57'),
(3, 'fcoje87ts0rsm5vdiv44hcanja', NULL, 'Muneza Alli', 'munezaalli95@gmail.com', '0754234321', '123tabagwe', 9.49, 'completed', '2026-02-24 13:29:32'),
(4, 'fcoje87ts0rsm5vdiv44hcanja', 'elisankurunziza@gmail.com', 'elisa pelex', 'elisankurunziza@gmail.com', '0738303125', 'kgl', 26.26, 'completed', '2026-02-24 13:36:28'),
(5, 'fcoje87ts0rsm5vdiv44hcanja', 'elisankurunziza@gmail.com', 'elisa game', 'elisankurunziza@gmail.com', '0788888888', '123', 42.54, 'completed', '2026-02-24 13:39:07');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `quantity`, `price`) VALUES
(1, 1, 2, 'Allergy Relief Tablets', 1, 9.49),
(2, 2, 4, 'Ibuprofen 200mg', 1, 6.79),
(3, 3, 2, 'Allergy Relief Tablets', 1, 9.49),
(4, 4, 2, 'Allergy Relief Tablets', 1, 9.49),
(5, 4, 3, 'Alcohol-Based Sanitizer', 2, 4.99),
(6, 4, 4, 'Ibuprofen 200mg', 1, 6.79),
(7, 5, 4, 'Ibuprofen 200mg', 2, 6.79),
(8, 5, 3, 'Alcohol-Based Sanitizer', 2, 4.99),
(9, 5, 2, 'Allergy Relief Tablets', 2, 9.49);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `image`, `category`, `stock`, `created_at`) VALUES
(1, 'Vitamin D3 5000 IU', 'High-strength vitamin D supplement for bone health', 12.99, 'vitamin-d.png', 'Supplements', 50, '2026-02-23 14:48:21'),
(2, 'Allergy Relief Tablets', 'Fast-acting allergy relief for seasonal allergies', 9.49, 'allergy.png', 'Medications', 30, '2026-02-23 14:48:21'),
(3, 'Alcohol-Based Sanitizer', '70% alcohol hand sanitizer, kills 99.9% of germs', 4.99, 'sanitizer.png', 'Hygiene', 100, '2026-02-23 14:48:21'),
(4, 'Ibuprofen 200mg', 'Pain relief and fever reducer, 50 tablets', 6.79, 'ibuprofen.png', 'Medications', 40, '2026-02-23 14:48:21'),
(5, 'Multivitamin Daily', 'Complete daily multivitamin with essential nutrients', 15.99, 'multivitamin.png', 'Supplements', 60, '2026-02-23 14:48:21'),
(6, 'Digital Thermometer', 'Accurate digital thermometer with quick reading', 8.99, 'thermometer.png', 'Medical Devices', 25, '2026-02-23 14:48:21'),
(7, 'First Aid Kit', 'Complete first aid kit with 50+ items', 19.99, 'first-aid.png', 'Emergency', 20, '2026-02-23 14:48:21'),
(8, 'Face Masks (50pk)', 'Disposable face masks, 3-ply protection', 14.99, 'masks.png', 'Hygiene', 80, '2026-02-23 14:48:21'),
(9, 'Blood Pressure Monitor', 'Automatic digital blood pressure monitor', 29.99, 'bp-monitor.png', 'Medical Devices', 15, '2026-02-23 14:48:21'),
(10, 'Cough Syrup', 'Soothing cough syrup for dry and wet coughs', 7.49, 'cough-syrup.png', 'Medications', 35, '2026-02-23 14:48:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
