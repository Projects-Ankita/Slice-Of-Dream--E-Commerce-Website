-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 21, 2022 at 08:52 PM
-- Server version: 10.4.22-MariaDB
-- PHP Version: 8.1.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cakeshop_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `image` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `password`, `image`) VALUES
(1, 'dhanya', '1234', 'PicsJoin_20222239308667.jpg'),
(2, 'swapna', '5678', 'WhatsApp Image 2022-07-20 at 8.33.09 PM.jpeg'),
(3, 'gouri', '2468', 'WhatsApp Image 2022-07-20 at 8.32.03 PM.jpeg'),
(4, 'tattwadarshee', '1357', 'WhatsApp Image 2022-07-20 at 8.33.38 PM.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `pid` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(11) NOT NULL,
  `weight` varchar(10) NOT NULL,
  `image` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `type` varchar(20) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `type`, `image`) VALUES
(1, 'chocolate', 'flavor', '1. Chocolate Drip Cake.jpg'),
(2, 'strawberry', 'flavor', '1. Rosette Cake.jpg'),
(3, 'butterscotch', 'flavor', '1. butterscotch nuts cake.jpg'),
(4, 'vanilla', 'flavor', '26. Vanilla Cream Cake.jpg'),
(5, 'red velvet', 'flavor', '6. Red Velvet Heart Cake.jpg'),
(6, 'pineapple', 'flavor', '1. delicious pineapple cake.jpg'),
(7, 'oreo', 'flavor', '7. choco oreo cake.jpg'),
(8, 'mango', 'flavor', '1. Mango Rose Cake.jpg'),
(9, 'theme cakes', 'type', 'IMG_20211009_1149.jpg'),
(10, 'fusion cakes', 'type', '1. motichoor ladu cake.jpg'),
(11, 'dry cakes', 'type', '29. Marble Cake.jpg'),
(12, 'jar cakes', 'type', 'IMG_20210828_212444.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `number` bigint(50) NOT NULL,
  `message` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `user_id`, `name`, `email`, `number`, `message`) VALUES
(8, 0, 'Dhanya', 'dhanyatr.divya@gmail.com', 8984841058, 'sdfghjkl');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `sender_number` bigint(50) NOT NULL,
  `receiver_number` bigint(50) NOT NULL,
  `method` varchar(50) NOT NULL,
  `address` varchar(500) NOT NULL,
  `delivery_date` date NOT NULL,
  `delivery_time` varchar(20) NOT NULL,
  `message` varchar(50) NOT NULL,
  `total_products` varchar(1000) NOT NULL,
  `total_price` int(100) NOT NULL,
  `placed_on` date NOT NULL DEFAULT current_timestamp(),
  `payment_status` varchar(20) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `name`, `sender_number`, `receiver_number`, `method`, `address`, `delivery_date`, `delivery_time`, `message`, `total_products`, `total_price`, `placed_on`, `payment_status`) VALUES
(14, 1, 'Dhanya T.R.', 2147483647, 2147483647, 'cash on delivery', 'C/O Khirod Chandra Pattnaik, Professor Para, Lane before Bishakha Hospital', '2022-07-23', '3pm to 6pm', 'happy bday sanu', 'chocolate cake with roses(500gm) , chocolate drip cake(1kg) , ', 1125, '2022-07-21', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `cid` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `details` varchar(500) NOT NULL,
  `price1` int(11) NOT NULL,
  `price2` int(11) NOT NULL,
  `price3` int(11) NOT NULL,
  `image` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `cid`, `name`, `details`, `price1`, `price2`, `price3`, `image`) VALUES
(1, 1, 'chocolate drip cake', 'The spongy texture combined with the dark melting chocolate will make your spirits go round and round. The extra creamy taste will cross the heights of smoothness and will leave you amazed. Garnish with choco chips is a deal maker.', 400, 550, 700, '1. Chocolate Drip Cake.jpg'),
(2, 1, 'chocolate cake with roses', 'Each bite of this Chocolate Cake will take you further into its velvety abyss. Adorned with hand-crafted cream roses, dark chocolate glaze, and shaped as a heart, this cake is pure lusciousness!', 425, 575, 750, '2. Chocolate Cake with Roses1.jpg'),
(3, 1, 'chocolate chevron cake', 'It&#39;s an iconic cake that has the magical power to uplift the mood of the receiver. It is the perfect epitome of beauty and deliciousness. With its spongy base and delicious chocolate coating, this tempting chocolate cake is a drool-worthy treat for every occasion or celebration.', 375, 525, 675, '3. Chocolate Chevron Cake.jpg'),
(4, 1, 'chocolate cream cake', 'A super delicious chocolate cake garnished with luscious chocolate frosting is just what you need to make any celebration grand and memorable. It is baked with love to satisfy your taste buds and delight you.', 350, 500, 650, '4. Chocolate Cream Cake.jpg'),
(5, 1, 'cherry choco chip cake', 'This mouth-watering creamy chocolate cake can turn any occasion into a joyous one. It has been enlivened with chocolate chips, and studded with cherry toppings. This Cherry Choco Chip Cake is moist and delicious and makes a really fun presentation!', 400, 550, 700, '5. Cherry Choco Chip Cake.jpg'),
(6, 1, 'chocolate overload cake', 'Two layers of chocolate cake with a rich and luscious dark chocolate ganache. Homemade chocolates topping the cake along with some classic Indian chocolates. If you are a chocolate lover, then this is your dream cake!', 425, 575, 750, '6. Chocolate Overload Cake.jpg'),
(7, 1, 'with love cake', 'Supremely delicious, this heart-shaped chocolate cake will turn any occasion into a grand one. The pretty decoration on the cake will undoubtedly steal the heart of the one you present this cake.', 375, 525, 675, '7. With Love Cake.jpg'),
(8, 1, 'chocolate rose cake', 'Each bite of this Chocolate Cake will take you further into its velvety abyss. Adorned with hand-crafted cream roses and dark chocolate glaze, this cake is pure lusciousness!', 400, 550, 700, '8. Chocolate Rose Cake.jpg'),
(9, 1, 'kitkat cake', 'There has to be enough room in your stomach to get through this delicious cake that is truly a delight from heaven. A chocolate cake guarded with a boundary of Kitkats slowing your way to the real deal. And all topped up with colourful gems giving the contrasting colour but complementing chocolate taste.', 550, 725, 900, '9. Kitkat Cake.png'),
(10, 1, 'chocochip cake', 'This supremely delicious Choco Chip Cake is covered with buttery smooth white cream. It is garnished with plenty of crunchy dark choco chips that make this cake absolutely mouth-watering. This will surely make any celebration grand and cheerful.', 425, 575, 750, '10. Chocochip Cake.jpg'),
(11, 1, 'chocolate glaze cake', 'What better way to celebrate a special moment than with a rich chocolate cake, garnished with mouth watering dark chocolate ganache and some crunchy dark choco chips. Melt the hearts of your dear ones with this delightful chocolate cake.', 450, 625, 800, '11. Chocolate Glaze Cake.jpg'),
(12, 1, 'double heart cake', 'The double heart cake will be the perfect token of love and best wishes to your dear ones. This delicious cake is covered with rich and smooth dark chocolate ganache which makes it absolutely delectable in taste.', 400, 550, 700, '12. Double Heart Cake.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(1, 'dhanya', 'dhanyatr.divya@gmail.com', '2001');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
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
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
