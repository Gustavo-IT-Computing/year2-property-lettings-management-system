-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Apr 30, 2024 at 05:03 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `s3092598`
--

-- --------------------------------------------------------

--
-- Table structure for table `featured_properties`
--

CREATE TABLE `featured_properties` (
  `id` int(11) NOT NULL,
  `property_name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `featured_properties`
--

INSERT INTO `featured_properties` (`id`, `property_name`, `description`, `price`) VALUES
(1, '123 Sesame Street, Dublin 12', 'Modern 2-bedroom apartment located in the heart of Dublin. Ideal for professionals.\r\n            ', '1,400,000'),
(2, '4 Neverland Road, Dublin 15', 'Luxurious 4-bedroom house with a large garden in a serene suburb. Perfect for families.\r\n          ', '2,200,000'),
(3, '190 Jurassic Park, Dublin 6w', 'Charming 3-bedroom cottage by the sea. Great for vacation stays or small families.\r\n                ', '900,000');

-- --------------------------------------------------------

--
-- Table structure for table `inventory_details`
--

CREATE TABLE `inventory_details` (
  `id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `condition` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory_details`
--

INSERT INTO `inventory_details` (`id`, `property_id`, `item_name`, `quantity`, `condition`, `created_at`, `updated_at`) VALUES
(5, 9, 'Microwave', 1, 'Old', '2024-04-25 01:45:20', '2024-04-25 03:10:04'),
(7, 2, 'Table', 1, 'Used', '2024-04-27 07:30:00', '2024-04-27 07:30:00'),
(8, 3, 'Chair', 4, 'Good', '2024-04-28 08:15:00', '2024-04-28 08:15:00'),
(14, 1, 'Fridge', 1, 'Old', '2024-04-30 02:03:15', '2024-04-30 02:03:15'),
(16, 12, 'Couch', 2, 'Brand New', '2024-04-30 14:23:36', '2024-04-30 14:23:36');

-- --------------------------------------------------------

--
-- Table structure for table `landlord`
--

CREATE TABLE `landlord` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `commission_rate` decimal(5,2) DEFAULT NULL,
  `management_fee` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `landlord`
--

INSERT INTO `landlord` (`id`, `username`, `password`, `email`, `commission_rate`, `management_fee`) VALUES
(1, 'chloe_sami', 'password123', 'chloe@gmail.com', 12.50, 5.00),
(2, 'jane_smith', 'secret456', 'jane.smith@gmail.com', 15.00, 6.00),
(3, 'mike_wilson', 'pass1234', 'mike.wilson@hotmail.com', 10.00, 7.50),
(4, 'john_doe', 'password123', 'john@gmail.com', 10.00, 5.00),
(5, 'jade_adam', 'letmein', 'jade@hotmail.com', 8.00, 4.00),
(6, 'babi_mendes', '12345678', 'babi@hotmail.com', 10.00, 12.50);

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `name`, `email`, `phone`, `message`, `created_at`) VALUES
(1, 'Gustavo Andrade Carvalho', 'gustavoandcarvalho@hotmail.com', '0831310328', 'Thanks', '2024-04-22 19:48:58'),
(2, 'Leonardo', 'leocorrea@gmail.com', '0813283456', 'Hello', '2024-04-23 22:46:51'),
(3, 'Christian', 'christianribeiro@gmail.com', '0830000000', 'Hello, I have a lot of problems', '2024-04-29 13:15:30'),
(4, 'Raquel', 'raquelmorelim@hotmail.com', '0832345690', 'Very bad service', '2024-04-29 13:17:01'),
(5, 'gustavo', 'gustavoandcarvalho@hotmail.com', '0831320328', 'ahhaah', '2024-04-29 13:25:48');

-- --------------------------------------------------------

--
-- Table structure for table `properties`
--

CREATE TABLE `properties` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `location` varchar(255) NOT NULL,
  `rental_price` decimal(10,2) NOT NULL,
  `bedrooms` int(11) DEFAULT NULL,
  `tenancy_length` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `eircode` varchar(10) DEFAULT NULL,
  `inventory_details_id` int(11) DEFAULT 1,
  `landlord_id` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `properties`
--

INSERT INTO `properties` (`id`, `title`, `location`, `rental_price`, `bedrooms`, `tenancy_length`, `description`, `photo_path`, `eircode`, `inventory_details_id`, `landlord_id`) VALUES
(1, 'Apartment', 'Dublin City Centre', 1500.00, 2, 12, 'Modern apartment in the heart of the city', 'apartment.jpg', 'D01ABC', 5, 1),
(2, 'House', 'Suburban Area', 2000.00, 3, 24, 'Spacious family home with a garden', 'house.jpg', 'D02XYZ', 6, 2),
(3, 'Apartment', 'Dublin City Centre', 1500.00, 2, 12, 'Modern apartment in the heart of the city', 'apartment.jpg', 'D01 ABC', 5, 1),
(5, 'Apartment', 'Dublin Docklands', 1800.00, 1, 12, 'Modern apartment with waterfront views', 'docklands_apartment.jpg', 'D02Z567', 6, 2),
(6, 'House', 'Dublin City Centre', 2500.00, 4, 24, 'Classic Victorian townhouse', 'victorian_house.jpg', 'D04Y43', 7, 1),
(7, 'Studio', 'Dublin Southside', 1000.00, 1, 6, 'Cozy studio apartment', 'studio.jpg', 'D05X65', 5, 3),
(8, 'Apartment', 'Dublin Northside', 1600.00, 2, 12, 'Bright and airy apartment', 'northside_apartment.jpg', 'D06X89', 6, 4),
(42, 'Apartment', 'Dundrum', 1500.00, 1, 3, 'Hi', 'barcaxreal.jpg', 'D12H978', 1, 1),
(43, 'Apartment', 'Dublin City Centre', 1500.00, 2, 12, 'Modern apartment in the heart of the city', 'apartment.jpg', 'D01ABC', 5, 1),
(44, 'Apartment', 'Dublin City Centre', 1500.00, 2, 12, 'Modern apartment in the heart of the city', 'apartment.jpg', 'D01ABC', 5, 1),
(45, 'Apartment', 'Dublin Docklands', 1800.00, 1, 12, 'Modern apartment with waterfront views', 'docklands_apartment.jpg', 'D01B456', 6, 2);

-- --------------------------------------------------------

--
-- Table structure for table `tenancy_accounts`
--

CREATE TABLE `tenancy_accounts` (
  `id` int(11) NOT NULL,
  `rental_fee` decimal(10,2) NOT NULL,
  `tenancy_length` int(11) NOT NULL,
  `tenancy_agreement` text DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `amount_paid` decimal(10,2) NOT NULL,
  `tenure` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tenancy_accounts`
--

INSERT INTO `tenancy_accounts` (`id`, `rental_fee`, `tenancy_length`, `tenancy_agreement`, `start_date`, `end_date`, `amount_paid`, `tenure`) VALUES
(1, 2000.00, 12, 'Standard Lease Agreement', '2024-01-01', '2024-12-31', 10000.00, '1 year'),
(2, 1500.00, 6, 'Short-term Rental Agreement', '2024-03-15', '2024-09-15', 4500.00, '6 months'),
(3, 1800.00, 9, 'Long-term Rental Agreement', '2024-02-10', '2024-11-10', 16200.00, '9 months'),
(4, 2200.00, 12, 'Standard Lease Agreement', '2024-04-20', '2025-04-20', 27400.00, '1 year');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `service_name` varchar(255) NOT NULL,
  `parent_name` varchar(255) NOT NULL,
  `comment` text NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `service_name`, `parent_name`, `comment`, `date`) VALUES
(1, 'Cleaning Service', 'John Doe', 'Great service! Highly recommended.', '2024-04-25'),
(2, 'Gardening Service', 'Jane Smith', 'Professional and efficient.', '2024-04-24'),
(3, 'Painting Service', 'David Johnson', 'Excellent workmanship.', '2024-04-23'),
(4, 'Property Management Services', 'John', 'We are very satisfied with the property management.', '2024-04-25'),
(5, 'Real Estate Investment Consultation', 'Sarah', 'The investment consultation was informative and helpful.', '2024-04-26'),
(6, 'Home Renovation Services', 'Michael', 'Our home renovation turned out beautifully. The team did an amazing job.', '2024-04-27');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `role`) VALUES
(1, 'garreth@gmail.com', '123', 'Admin'),
(2, 'landlord@gmail.com', '123', 'Landlord'),
(3, 'gustavoandcarvalho@hotmail.com', '123', 'Admin'),
(4, 'gugu@hotmail.com', '$2y$10$2Gh5QKX9roiaYUdeWryXxOPd35rEO3.pawT0PZRsOLOV2VUyhAXta', 'Tenant'),
(5, 'hello@gmail.com', '$2y$10$JkCXxDfn9DXSSOQrQn6e4O8iG1fbmGK6TnzIaYMSJmBhKhgM4F8Ay', 'Admin'),
(6, 'raquel@gmail.com', '$2y$10$qqciOu5XyGqwles.NHJuG.eKW2.Zr2p4RMen6t7eHP.vVSGwgwxqG', 'Admin'),
(7, 'gabriel@gmail.com', '$2y$10$Sfj7f631Mh8KIzcWSMR4EeWF31.113L/WkZvGHPjhCsDFL4cH82NK', 'Landlord'),
(8, 'haha@gmail.com', '$2y$10$9PhgmJODSeDmV.bxBF9ENeY8nwWtEfqM48KFPBVMRQjvAqAP2LbKK', 'Admin'),
(9, 'hello@hotmail.com', '$2y$10$0KiQiizsZUKz7VlMDqkbxOi/R6.jNskgyvGR2vwuNlBt3b9Y8PDH6', 'Admin'),
(11, 'abcd@gmail.com', '$2y$10$VtlUJ0u0.rwB1DS2wdIeBOLD7r6IyTxYi4q9MqmzsZWTS2EkPnOyW', 'Landlord'),
(13, 'laura@hotmail.com', '$2y$10$24RLRv83/mEvP.1Z3v0QIu7Y23lX//Sn91eabV1bN.1nVW3lY00Ta', 'Tenant');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `featured_properties`
--
ALTER TABLE `featured_properties`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inventory_details`
--
ALTER TABLE `inventory_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_property_id` (`property_id`);

--
-- Indexes for table `landlord`
--
ALTER TABLE `landlord`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `properties`
--
ALTER TABLE `properties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_properties_landlord_id` (`landlord_id`),
  ADD KEY `fk_properties_inventory_details_id` (`inventory_details_id`);

--
-- Indexes for table `tenancy_accounts`
--
ALTER TABLE `tenancy_accounts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `featured_properties`
--
ALTER TABLE `featured_properties`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `inventory_details`
--
ALTER TABLE `inventory_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `landlord`
--
ALTER TABLE `landlord`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `properties`
--
ALTER TABLE `properties`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `tenancy_accounts`
--
ALTER TABLE `tenancy_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `inventory_details`
--
ALTER TABLE `inventory_details`
  ADD CONSTRAINT `FK_property_id` FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`);

--
-- Constraints for table `properties`
--
ALTER TABLE `properties`
  ADD CONSTRAINT `fk_properties_landlord_id` FOREIGN KEY (`landlord_id`) REFERENCES `landlord` (`id`),
  ADD CONSTRAINT `properties_ibfk_2` FOREIGN KEY (`landlord_id`) REFERENCES `landlord` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
