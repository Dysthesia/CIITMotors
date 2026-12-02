-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 06:00 PM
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
-- Database: `ciitmotoshop`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `require_order_item` (IN `p_type` VARCHAR(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci, IN `p_id` INT)  READS SQL DATA BEGIN
    DECLARE found_id INT DEFAULT NULL;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET found_id = NULL;

    IF p_type = 'Motorcycle' THEN
        SELECT motorcycle_id INTO found_id
        FROM `motorcyles` WHERE motorcycle_id = p_id LOCK IN SHARE MODE;
    ELSEIF p_type = 'Product' THEN
        SELECT product_id INTO found_id
        FROM `products` WHERE product_id = p_id LOCK IN SHARE MODE;
    ELSE
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Use Motorcycle or Product for orders.item_type.';
    END IF;

    IF found_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Order item_id does not exist in the selected catalog.';
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `require_unreferenced_item` (IN `p_type` VARCHAR(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci, IN `p_id` INT)  READS SQL DATA BEGIN
    DECLARE found_order INT DEFAULT NULL;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET found_order = NULL;

    SELECT order_id INTO found_order
    FROM `orders` WHERE item_type = p_type AND item_id = p_id
    LIMIT 1 LOCK IN SHARE MODE;

    IF found_order IS NOT NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'An order uses this item. Its record and ID must be retained.';
    END IF;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `first_name`, `last_name`, `email`, `phone`, `address`) VALUES
(1, 'Wally', 'Bayola', 'oldbutbold@example.com', '09XX-676-7316', 'Brgy. Kamuning, Quezon City'),
(2, 'Sang-hyeok \"Faker\"', 'Lee', 'unkillabledemonking@example.com', '09XX-482-7316', 'Brgy. Poblacion, Makati City'),
(3, 'Sung', 'Jin Woo', 'sung.jinwoo@example.com', '09XX-615-2843', 'Brgy. Kapitolyo, Pasig City'),
(4, 'Song', 'Kang', 'song.kang@example.com', '09XX-734-1905', 'Brgy. Barangka Ilaya, Mandaluyong City'),
(5, 'Lee', 'So-hee', 'lee.sohee@example.com', '09XX-263-8571', 'Brgy. Bagumbayan, Quezon City'),
(6, 'David', 'Martinez', 'david.martinez@example.com', '09XX-591-4038', 'Brgy. Concepcion Uno, Marikina City'),
(7, 'Mio Maely', 'Khalifa', 'mio.khalifa@example.com', '09XX-846-2157', 'Brgy. San Isidro, Cainta, Rizal'),
(8, 'Johnny', 'Makasalanan', 'johnny.makasalanan@example.com', '09XX-372-6894', 'Brgy. Ugong, Pasig City'),
(9, 'Xander', 'Ford', 'xander.ford@example.com', '09XX-958-3206', 'Brgy. San Roque, Marikina City'),
(10, 'Bhic', 'Shouto', 'bhic.shouto@example.com', '09XX-427-5168', 'Brgy. Cubao, Quezon City'),
(11, 'Dixon', 'Mayas', 'dixon.mayas@example.com', '09XX-683-9425', 'Brgy. San Juan, Taytay, Rizal'),
(12, 'Luke Ben', 'Dover', 'lukeben.dover@example.com', '09XX-315-7682', 'Brgy. Malamig, Mandaluyong City'),
(13, 'Sokkani', 'Gaddhik', 'gaddhik.sokkani132@gmail.com', '09XX-874-2310', 'Brgy. Rosario, Pasig City'),
(14, 'Mary Grace', 'Piattos', 'marygrace.piattos@example.com', '09XX-526-8941', 'Brgy. Holy Spirit, Quezon City'),
(15, 'Jack', 'Ohle', 'jack.ohle@example.com', '09XX-741-3659', 'Brgy. Pio del Pilar, Makati City'),
(16, 'Alexis', 'Texxas', 'alexis.texxas@example.com', '09XX-298-4507', 'Brgy. Sto. Niño, Marikina City'),
(17, 'Tiana', 'Trump', 'tiana.trump@example.com', '09XX-632-1784', 'Brgy. Mauway, Mandaluyong City'),
(18, 'Gia', 'Paige', 'gia.paige@example.com', '09XX-459-8236', 'Brgy. Manggahan, Pasig City'),
(19, 'Asta', 'La Vista', 'asta.lavista@example.com', '09XX-817-6042', 'Brgy. Loyola Heights, Quezon City'),
(20, 'Abdhul', 'Jaljalani', 'abdhul.jaljalani@example.com', '09XX-354-9728', 'Brgy. San Andres, Cainta, Rizal'),
(21, 'Cynthia', 'Villar', 'cynthia.villar@example.com', '09XX-692-5314', 'Brgy. San Antonio, Pasig City'),
(22, 'Bing-Bong', 'Markos', 'bingbong.markos@example.com', '09XX-248-7163', 'Brgy. Plainview, Mandaluyong City'),
(23, 'Kiko', 'Mattos', 'kiko.mattos@example.com', '09XX-573-0846', 'Brgy. Marikina Heights, Marikina City'),
(24, 'Rene', 'Butterfly', 'rene.butterfly@example.com', '09XX-936-4521', 'Brgy. San Lorenzo, Makati City'),
(25, 'Baron', 'Geisler', 'baron.geisler@example.com', '09XX-481-6973', 'Brgy. Pinagbuhatan, Pasig City'),
(26, 'Elvis', 'Presley', 'elvis.presley@example.com', '09XX-725-3108', 'Brgy. Teachers Village East, Quezon City'),
(27, 'Juan', 'Karlos', 'juan.karlos@example.com', '09XX-369-8452', 'Brgy. Dolores, Taytay, Rizal'),
(28, 'Arthur James', 'Nery', 'arthurjames.nery@example.com', '09XX-854-2067', 'Brgy. Addition Hills, Mandaluyong City'),
(29, 'Michael', 'Jayson', 'michael.jayson@example.com', '09XX-217-5934', 'Brgy. Kalumpang, Marikina City'),
(30, 'Drake', 'Scott', 'drake.scott@example.com', '09XX-648-1725', 'Brgy. Palatiw, Pasig City'),
(31, 'Travis', 'Millaflor', 'travis.millaflor@example.com', '09XX-792-4680', 'Brgy. San Jose, Antipolo City'),
(32, 'Kodak', 'Azul', 'kodak.azul@example.com', '09XX-435-8219', 'Brgy. Project 6, Quezon City'),
(33, 'Hell', 'Merry', 'hell.merry@example.com', '09XX-582-3476', 'Brgy. Santa Lucia, Pasig City');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `hire_date` date DEFAULT NULL,
  `job_title` varchar(100) DEFAULT NULL,
  `salary` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `first_name`, `last_name`, `email`, `phone`, `hire_date`, `job_title`, `salary`) VALUES
(1, 'John Jeboei', 'Derit', 'derit.johnjeboei@example.com', '09XX-432-1316', '2026-08-28', 'Business Owner', 55000.00),
(2, 'Elyjah', 'Andres', 'andres.elyjah@example.com', '09XX-464-7543', '2026-08-29', 'Database Administrator', 45000.00),
(3, 'Benedict', 'Maghacot', 'maghacot.ben@example.com', '09XX-615-8657', '2026-08-30', 'Inventory Manager', 35000.00),
(4, 'Jam', 'Tobias', 'tobias.jam@example.com', '09XX-764-2578', '2026-09-04', 'Motorcycle Mechanic', 28000.00),
(5, 'Samantha', 'Sanchez', 'sanchez.sam@example.com', '09XX-123-7771', '2026-09-09', 'Cashier', 21000.00),
(6, 'Taro', 'Sakamoto', 'sakamotodays123@example.com', '09XX-364-2246', '2026-10-01', 'Inventory Clerk', 22000.00),
(7, 'Brylle Elmo', 'Deligero', 'bobthegoat@example.com', '09XX-811-2467', '2026-10-02', 'Motorcycle Detailer', 20500.00),
(8, 'Rigel', 'Salinas', 'wooji6767@example.com', '09XX-353-6294', '2026-10-14', 'Sanitary Engineer', 32000.00),
(9, 'Arthur', 'Mangulabnan', 'mangulabnanarthur12@example.com', '09XX-255-5638', '2026-10-15', 'Security Guard', 21500.00);

-- --------------------------------------------------------

--
-- Table structure for table `motorcyles`
--

CREATE TABLE `motorcyles` (
  `motorcycle_id` int(11) NOT NULL,
  `brand` varchar(50) NOT NULL,
  `model` varchar(100) NOT NULL,
  `model_year` year(4) DEFAULT NULL,
  `displacement_cc` int(11) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `quantity` int(11) DEFAULT 0,
  `cost` decimal(12,2) DEFAULT NULL,
  `price` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `motorcyles`
--

INSERT INTO `motorcyles` (`motorcycle_id`, `brand`, `model`, `model_year`, `displacement_cc`, `category`, `quantity`, `cost`, `price`) VALUES
(1, 'YAMAHA', 'Mio i125', '2025', 125, 'Scooter', 3, 62200.00, 81900.00),
(2, 'YAMAHA', 'Mio Fazzio', '2025', 125, 'Scooter', 1, 73900.00, 84900.00),
(3, 'YAMAHA', 'Mio Gear S', '2026', 125, 'Scooter', 4, 57300.00, 93900.00),
(4, 'YAMAHA', 'Mio Gravis', '2025', 125, 'Scooter', 4, 72100.00, 75900.00),
(5, 'YAMAHA', 'Lexi', '2025', 155, 'Scooter', 5, 64900.00, 99900.00),
(6, 'YAMAHA', 'Nmax STD', '2026', 155, 'Scooter', 4, 145000.00, 155900.00),
(7, 'YAMAHA', 'Nmax TechMax', '2026', 155, 'Scooter', 2, 153400.00, 178400.00),
(8, 'YAMAHA', 'Xmax', '2026', 300, 'Scooter', 1, 283000.00, 311000.00),
(9, 'YAMAHA', 'Aerox', '2025', 155, 'Scooter', 4, 121800.00, 133900.00),
(10, 'YAMAHA', 'Sniper', '2026', 155, 'Underbone', 5, 93200.00, 125900.00),
(11, 'YAMAHA', 'Yzf-R15m', '2026', 155, 'Sport', 2, 146900.00, 204000.00),
(12, 'YAMAHA', 'Yzf-R3', '2026', 300, 'Sport', 3, 206300.00, 299000.00),
(13, 'YAMAHA', 'Mt-15', '2026', 155, 'Naked', 1, 120600.00, 180000.00),
(14, 'YAMAHA', 'Xsr-155', '2025', 155, 'Naked', 2, 123800.00, 182000.00),
(15, 'YAMAHA', 'Mt-03', '2026', 300, 'Naked', 0, 205200.00, 289000.00),
(16, 'YAMAHA', 'Wr155r', '2025', 155, 'Offroad', 1, 128400.00, 180900.00),
(17, 'YAMAHA', 'Ytx', '2025', 125, 'Standard', 8, 48600.00, 57900.00),
(18, 'YAMAHA', 'Mt-07', '2026', 689, 'HyperNaked', 1, 414200.00, 499000.00),
(19, 'YAMAHA', 'Mt-09', '2026', 889, 'HyperNaked', 1, 519400.00, 799000.00),
(20, 'YAMAHA', 'Mt-10', '2026', 998, 'HyperNaked', 1, 912200.00, 1099000.00),
(21, 'YAMAHA', 'Xsr700', '2025', 689, 'HyperNaked', 1, 361900.00, 489000.00),
(22, 'YAMAHA', 'Xsr900', '2026', 889, 'HyperNaked', 0, 656100.00, 729000.00),
(23, 'YAMAHA', 'Tmax Techmax', '2026', 562, 'SportScooter', 0, 670000.00, 859000.00),
(24, 'YAMAHA', 'Yzf-r7', '2026', 689, 'SuperSport', 1, 406600.00, 598000.00),
(25, 'YAMAHA', 'Yzf-r9', '2026', 890, 'SuperSport', 1, 638300.00, 899000.00),
(26, 'YAMAHA', 'Yzf-r1m', '2026', 998, 'SuperSport', 1, 1403200.00, 1799000.00),
(27, 'HONDA', 'NAVi', '2026', 125, 'Scooter', 5, 38900.00, 59000.00),
(28, 'HONDA', 'Beat', '2026', 125, 'Scooter', 3, 56600.00, 72500.00),
(29, 'HONDA', 'Click125 STD', '2026', 125, 'Scooter', 8, 78800.00, 83000.00),
(30, 'HONDA', 'Click125 Street', '2026', 125, 'Scooter', 7, 74700.00, 90000.00),
(31, 'HONDA', 'Click125 Smart', '2026', 125, 'Scooter', 8, 66700.00, 87700.00),
(32, 'HONDA', 'Giorno', '2026', 125, 'Scooter', 1, 75300.00, 106000.00),
(33, 'HONDA', 'Click160', '2026', 160, 'Scooter', 4, 96800.00, 110000.00),
(34, 'HONDA', 'Pcx160 Roadsync', '2026', 160, 'Scooter', 0, 142000.00, 156000.00),
(35, 'HONDA', 'Pcx160 Standard', '2026', 160, 'Scooter', 4, 100500.00, 134000.00),
(36, 'HONDA', 'Adv160 Abs', '2026', 160, 'Scooter', 1, 102500.00, 168000.00),
(37, 'HONDA', 'Adv350', '2026', 289, 'Scooter', 0, 207700.00, 310000.00),
(38, 'HONDA', 'Wave RSX Drum', '2026', 110, 'Underbone', 4, 51000.00, 63000.00),
(39, 'HONDA', 'Wave RSX Disc', '2026', 110, 'Underbone', 7, 48100.00, 65000.00),
(40, 'HONDA', 'Xrm125 DSX', '2026', 125, 'Underbone', 2, 66100.00, 76000.00),
(41, 'HONDA', 'Xrm125 DSX', '2026', 125, 'Underbone', 7, 48600.00, 72500.00),
(42, 'HONDA', 'Winner X Standard', '2026', 155, 'Underbone', 1, 76900.00, 124000.00),
(43, 'HONDA', 'Winner X ABS Premium', '2026', 155, 'Underbone', 1, 89700.00, 130000.00),
(44, 'HONDA', 'Winner X ABS Racing', '2026', 155, 'Underbone', 2, 120100.00, 132000.00),
(45, 'HONDA', 'CBR150R', '2026', 155, 'Sport', 3, 127600.00, 185000.00),
(46, 'HONDA', 'TMX125 Alpha', '2026', 125, 'Standard', 7, 36100.00, 57300.00),
(47, 'HONDA', 'TMX Supremo', '2026', 149, 'Standard', 2, 70000.00, 79500.00),
(48, 'HONDA', 'Xr150L', '2026', 155, 'Offroad', 5, 77800.00, 98500.00),
(49, 'HONDA', 'Crfl150L', '2026', 155, 'Offroad', 1, 122200.00, 149000.00),
(50, 'HONDA', 'Crf300L', '2026', 300, 'Offroad', 0, 188400.00, 273000.00),
(51, 'HONDA', 'Crf300 Rally', '2026', 300, 'Offroad', 0, 201500.00, 310000.00),
(52, 'HONDA', 'Crf250R', '2026', 250, 'Offroad', 1, 408000.00, 480000.00),
(53, 'HONDA', 'Crf250RX', '2026', 250, 'Offroad', 0, 424500.00, 477000.00),
(54, 'HONDA', 'Crf450R', '2026', 450, 'Offroad', 0, 357500.00, 550000.00),
(55, 'HONDA', 'X-ADV', '2026', 750, 'Scooter', 1, 586500.00, 850000.00),
(56, 'HONDA', 'Crf1100L Africa Twin', '2026', 1100, 'Offroad', 0, 649400.00, 955000.00),
(57, 'HONDA', 'CB650R', '2026', 650, 'HyperNaked', 1, 399000.00, 525000.00),
(58, 'HONDA', 'CB1000 Hornet', '2026', 1000, 'HyperNaked', 1, 472500.00, 750000.00),
(59, 'HONDA', 'CBR500R', '2026', 500, 'SuperSport', 0, 380000.00, 400000.00),
(60, 'HONDA', 'CBR650R', '2026', 650, 'SuperSport', 2, 432900.00, 555000.00),
(61, 'HONDA', 'CBR1000RR-R FIREBLADE SP', '2026', 1000, 'SuperSport', 1, 1395000.00, 1500000.00),
(62, 'KAWASAKI', 'Brusky125', '2026', 125, 'Scooter', 5, 70500.00, 75000.00),
(63, 'KAWASAKI', 'CT125', '2026', 125, 'Standard', 5, 43700.00, 62400.00),
(64, 'KAWASAKI', 'BARAKO III', '2026', 175, 'Standard', 3, 72400.00, 105000.00),
(65, 'KAWASAKI', 'Ninja zx-25r', '2026', 250, 'Sport', 0, 284200.00, 406000.00),
(66, 'KAWASAKI', 'Ninja zx4rr', '2026', 400, 'SuperSport', 1, 373700.00, 505000.00),
(67, 'KAWASAKI', 'Ninja 500', '2026', 451, 'SuperSport', 2, 212300.00, 353800.00),
(68, 'KAWASAKI', 'Ninja zx-6r', '2026', 636, 'SuperSport', 1, 583800.00, 720800.00),
(69, 'KAWASAKI', 'Ninja zx-10r', '2026', 1000, 'SuperSport', 1, 978300.00, 1029800.00),
(70, 'SUZUKI', 'Burgman Street', '2026', 125, 'Scooter', 3, 80400.00, 86500.00),
(71, 'SUZUKI', 'Raider', '2026', 150, 'Underbone', 5, 96200.00, 130000.00),
(72, 'SUZUKI', 'Raider Pro', '2026', 150, 'Underbone', 0, 121500.00, 146400.00),
(73, 'SUZUKI', 'Smash Fi', '2026', 113, 'Underbone', 3, 50600.00, 73400.00),
(74, 'SUZUKI', 'Smash Carb', '2026', 109, 'Underbone', 1, 61800.00, 69400.00),
(75, 'SUZUKI', 'Gixxer 155', '2026', 155, 'Naked', 4, 66000.00, 106400.00),
(76, 'SUZUKI', 'Gixxer SF 155', '2026', 155, 'Sport', 1, 78300.00, 116900.00),
(77, 'SUZUKI', 'Gixxer 250', '2026', 250, 'Naked', 3, 150000.00, 182900.00),
(78, 'SUZUKI', 'Gixxer SF 250', '2026', 250, 'Sport', 2, 152400.00, 192900.00),
(79, 'SUZUKI', 'GSX-8R', '2026', 800, 'SuperSport', 0, 629100.00, 699000.00),
(80, 'SUZUKI', 'GSX-S1000GT', '2026', 1000, 'SuperSport', 0, 698900.00, 842000.00),
(81, 'RUSI', 'Macho 125', '2026', 125, 'Standard', 2, 31400.00, 42500.00),
(82, 'RUSI', 'Macho 150', '2026', 150, 'Standard', 8, 33300.00, 45000.00),
(83, 'RUSI', 'Macho 175', '2026', 175, 'Standard', 2, 35400.00, 48500.00),
(84, 'RUSI', 'Rush 125', '2026', 125, 'Scooter', 4, 31800.00, 49000.00),
(85, 'RUSI', 'Gala 125', '2026', 125, 'Scooter', 6, 43700.00, 46000.00);

--
-- Triggers `motorcyles`
--
DELIMITER $$
CREATE TRIGGER `motorcyles_check_delete` BEFORE DELETE ON `motorcyles` FOR EACH ROW CALL `require_unreferenced_item`('Motorcycle', OLD.motorcycle_id)
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `motorcyles_check_id_update` BEFORE UPDATE ON `motorcyles` FOR EACH ROW BEGIN
    IF NEW.motorcycle_id <> OLD.motorcycle_id THEN
        CALL `require_unreferenced_item`('Motorcycle', OLD.motorcycle_id);
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `item_type` varchar(30) NOT NULL,
  `item_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `order_date` date NOT NULL,
  `status` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `employee_id`, `item_type`, `item_id`, `quantity`, `unit_price`, `order_date`, `status`) VALUES
(1, 14, 5, 'Product', 18, 2, 132.00, '2026-11-16', 'Sold'),
(2, 3, 2, 'Motorcycle', 29, 1, 83000.00, '2026-11-17', 'Sold'),
(3, 27, 4, 'Product', 7, 2, 324.00, '2026-11-17', 'Sold'),
(4, 8, 6, 'Motorcycle', 62, 1, 75000.00, '2026-11-18', 'Cancelled'),
(5, 19, 5, 'Product', 34, 1, 8940.00, '2026-11-19', 'Sold'),
(6, 1, 1, 'Motorcycle', 17, 1, 57900.00, '2026-11-20', 'Sold'),
(7, 31, 4, 'Product', 12, 3, 75.60, '2026-11-20', 'Sold'),
(8, 12, 2, 'Product', 44, 1, 6936.00, '2026-11-21', 'Cancelled'),
(9, 24, 6, 'Motorcycle', 85, 1, 46000.00, '2026-11-21', 'Sold'),
(10, 6, 5, 'Product', 3, 1, 396.00, '2026-11-22', 'Sold'),
(11, 33, 1, 'Motorcycle', 10, 1, 125900.00, '2026-11-23', 'Sold'),
(12, 14, 4, 'Product', 26, 2, 492.00, '2026-11-23', 'Sold'),
(13, 21, 2, 'Motorcycle', 37, 1, 310000.00, '2026-11-24', 'Cancelled'),
(14, 4, 5, 'Product', 41, 1, 42000.00, '2026-11-25', 'Sold'),
(15, 29, 6, 'Product', 15, 2, 186.00, '2026-11-26', 'Sold'),
(16, 17, 2, 'Motorcycle', 70, 1, 86500.00, '2026-11-27', 'Sold'),
(17, 9, 4, 'Product', 1, 2, 552.00, '2026-11-27', 'Sold'),
(18, 26, 1, 'Motorcycle', 46, 1, 57300.00, '2026-11-28', 'Sold'),
(19, 3, 5, 'Product', 22, 1, 540.00, '2026-11-29', 'Sold'),
(20, 11, 6, 'Motorcycle', 6, 1, 155900.00, '2026-11-30', 'Pending'),
(21, 22, 2, 'Product', 38, 1, 3594.00, '2026-12-01', 'Cancelled'),
(22, 7, 4, 'Product', 9, 3, 60.00, '2026-12-01', 'Pending'),
(23, 30, 1, 'Motorcycle', 1, 1, 81900.00, '2026-12-02', 'Pending'),
(24, 16, 5, 'Product', 18, 1, 132.00, '2026-12-02', 'Sold'),
(25, 25, 6, 'Motorcycle', 67, 1, 353800.00, '2026-12-02', 'Pending');

--
-- Triggers `orders`
--
DELIMITER $$
CREATE TRIGGER `orders_check_item_insert` BEFORE INSERT ON `orders` FOR EACH ROW CALL `require_order_item`(NEW.item_type, NEW.item_id)
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `orders_check_item_update` BEFORE UPDATE ON `orders` FOR EACH ROW BEGIN
    IF NEW.item_type <> OLD.item_type OR NEW.item_id <> OLD.item_id THEN
        CALL `require_order_item`(NEW.item_type, NEW.item_id);
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `brand` varchar(50) NOT NULL,
  `variant` varchar(30) DEFAULT NULL,
  `net_volume` varchar(30) DEFAULT NULL,
  `quantity` int(11) DEFAULT 0,
  `cost` decimal(12,2) DEFAULT NULL,
  `price` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `category`, `brand`, `variant`, `net_volume`, `quantity`, `cost`, `price`) VALUES
(1, 'Scooter Power LE MB 4T', 'Engine Oil', 'MOTUL', '5w-40', '1000ml', 9, 460.00, NULL),
(2, 'Scooter Power LE MB 4T', 'Engine Oil', 'MOTUL', '5w-40', '800ml', 1, 390.00, NULL),
(3, 'Scooter LE MB 4T', 'Engine Oil', 'MOTUL', '10w-40', '1000ml', 3, 330.00, NULL),
(4, 'Scooter LE MB 4T', 'Engine Oil', 'MOTUL', '10w-40', '800ml', 4, 270.00, NULL),
(5, 'Scooter Gear 80w-90', 'Transmission Oil', 'MOTUL', '80w-90', '120ml', 30, 60.00, NULL),
(6, 'Scooter Gear 80w-90', 'Transmission Oil', 'MOTUL', '80w-90', '150ml', 31, 70.00, NULL),
(7, 'Yamalube BlueCore 4T', 'Engine Oil', 'YAMAHA', '10w-40', '1000ml', 7, 270.00, NULL),
(8, 'Yamalube BlueCore 4T', 'Engine Oil', 'YAMAHA', '10w-40', '800ml', 0, 220.00, NULL),
(9, 'Yamalube Gear', 'Transmission Oil', 'YAMAHA', '10w-40', '100ml', 13, 50.00, NULL),
(10, 'Pro Honda', 'Engine Oil', 'HONDA', '10w-30', '1000ml', 2, 315.00, NULL),
(11, 'Amsoil Synthetic', 'Brake Fluid', 'AMSOIL', 'dot 3 & 4', '355ml', 4, 650.00, NULL),
(12, 'Brake Fluid', 'Brake Fluid', 'PRESTONE', 'dot 3', '150ml', 10, 63.00, NULL),
(13, 'Brake Fluid', 'Brake Fluid', 'MOTOTEK', 'dot 3', '150ml', 4, 66.00, NULL),
(14, 'Motocool Expert', 'Coolant', 'MOTUL', 'yellow', '1000ml', 1, 622.00, NULL),
(15, 'Coolant', 'Coolant', 'PRESTONE', 'yellow', '500ml', 4, 155.00, NULL),
(16, 'Advance AX7', 'Engine Oil', 'SHELL', '10w-40', '800ml', 2, 200.00, NULL),
(17, 'Long Life', 'Coolant', 'SHELL', 'green', '1000ml', 6, 920.00, NULL),
(18, 'Super Coolant', 'Coolant', 'PETRON', 'green', '1000ml', 6, 110.00, NULL),
(19, 'Super Coolant', 'Coolant', 'PETRON', 'pink', '1000ml', 3, 110.00, NULL),
(20, 'Super Coolant', 'Coolant', 'KOBY', 'green', '1000ml', 1, 135.00, NULL),
(21, '7100', 'Engine Oil', 'MOTUL', '10w-40', '1000ml', 2, 800.00, NULL),
(22, 'Advance Ultra 4T', 'Engine Oil', 'SHELL', '10w-40', '1000ml', 5, 450.00, NULL),
(23, 'Long Ride', 'Engine Oil', 'SHELL', '10w-40', '1000ml', 5, 450.00, NULL),
(24, 'Advance AX5', 'Engine Oil', 'SHELL', '15w-40', '1000ml', 1, 265.00, NULL),
(25, 'Sprint SR800', 'Engine Oil', 'PETRON', '10w-40', '1000ml', 2, 430.00, NULL),
(26, '4T Rider #9', 'Engine Oil', 'S-OIL SEVEN', '10w-40', '1000ml', 8, 410.00, NULL),
(27, '4T Rider #9', 'Engine Oil', 'S-OIL SEVEN', '10w-40', '800ml', 5, 365.00, NULL),
(28, 'Delo Gold', 'Engine Oil', 'CALTEX', '15w-40', '1000ml', 3, 340.00, NULL),
(29, 'Delo Gold', 'Engine Oil', 'CALTEX', '15w40', '800ml', 3, 295.00, NULL),
(30, 'Havoline SuperMatic 4T', 'Engine Oil', 'CALTEX', '10w-40', '800ml', 2, 295.00, NULL),
(31, 'Havoline SuperMatic 4T', 'Engine Oil', 'CALTEX', '10w-40', '1000ml', 2, 340.00, NULL),
(32, 'K5R', 'Helmet', 'NHK', 'fullface', NULL, 2, 2995.00, NULL),
(33, 'S1GP PRO', 'Helmet', 'NHK', 'openface', NULL, 1, 2795.00, NULL),
(34, 'FF818 STORM III', 'Helmet', 'LS2', 'fullface', NULL, 1, 7450.00, NULL),
(35, 'VERSO II', 'Helmet', 'LS2', 'openface', NULL, 1, 7450.00, NULL),
(36, 'FF908 STROBE II', 'Helmet', 'LS2', 'modular', NULL, 0, 5780.00, NULL),
(37, 'Recon 2.0', 'Helmet', 'SPYDER', 'fullface', NULL, 1, 3995.00, NULL),
(38, 'Fuel v2', 'Helmet', 'SPYDER', 'openface', NULL, 1, 2995.00, NULL),
(39, 'Arrow 2.0', 'Helmet', 'SPYDER', 'modular', NULL, 1, 4195.00, NULL),
(40, 'X-FIFTEEN', 'Helmet', 'SHOEI', 'fullface', NULL, 1, 35500.00, NULL),
(41, 'RX7X', 'Helmet', 'ARAI', 'fullface', NULL, 0, 35000.00, NULL),
(42, 'TT REVO', 'Helmet', 'KYT', 'fullface', NULL, 3, 6499.00, NULL),
(43, 'TTR JET', 'Helmet', 'KYT', 'openface', NULL, 0, 4795.00, NULL),
(44, 'TT COURSE', 'Helmet', 'KYT', 'fullface', NULL, 0, 5780.00, NULL);

--
-- Triggers `products`
--
DELIMITER $$
CREATE TRIGGER `products_check_delete` BEFORE DELETE ON `products` FOR EACH ROW CALL `require_unreferenced_item`('Product', OLD.product_id)
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `products_check_id_update` BEFORE UPDATE ON `products` FOR EACH ROW BEGIN
    IF NEW.product_id <> OLD.product_id THEN
        CALL `require_unreferenced_item`('Product', OLD.product_id);
    END IF;
END
$$
DELIMITER ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `motorcyles`
--
ALTER TABLE `motorcyles`
  ADD PRIMARY KEY (`motorcycle_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `idx_orders_employee` (`employee_id`),
  ADD KEY `idx_orders_item` (`item_type`,`item_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `motorcyles`
--
ALTER TABLE `motorcyles`
  MODIFY `motorcycle_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `fk_orders_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
