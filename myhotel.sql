-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2024 at 05:59 PM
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
-- Database: `myhotel`
--

-- --------------------------------------------------------

--
-- Table structure for table `guest`
--

CREATE TABLE `guest` (
  `guestId` int(11) NOT NULL,
  `fn` varchar(64) NOT NULL,
  `sn` varchar(64) NOT NULL,
  `email` varchar(64) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `address1` varchar(64) NOT NULL,
  `city` varchar(64) NOT NULL,
  `country` enum('Afghanistan','Albania','Algeria','Andorra','Angola','Antigua & Deps','Argentina','Armenia','Australia','Austria','Azerbaijan','Bahamas','Bahrain','Bangladesh','Barbados','Belarus','Belgium','Belize','Benin','Bermuda','Bhutan','Bolivia','Bosnia Herzegovina','Botswana','Brazil','Brunei','Bulgaria','Burkina','Burundi','Cambodia','Cameroon','Canada','Cape Verde','Central African Rep','Chad','Chile','China','Colombia','Comoros','Congo','Congo (Democratic Rep)','Costa Rica','Croatia','Cuba','Cyprus','Czech Republic','Denmark','Djibouti','Dominica','Dominican Republic','East Timor','Ecuador','Egypt','El Salvador','Equatorial Guinea','Eritrea','Estonia','Eswatini','Ethiopia','Fiji','Finland','France','Gabon','Gambia','Georgia','Germany','Ghana','Greece','Grenada','Guatemala','Guinea','Guinea-Bissau','Guyana','Haiti','Honduras','Hungary','Iceland','India','Indonesia','Iran','Iraq','Ireland (Republic)','Israel','Italy','Ivory Coast','Jamaica','Japan','Jordan','Kazakhstan','Kenya','Kiribati','Korea North','Korea South','Kosovo','Kuwait','Kyrgyzstan','Laos','Latvia','Lebanon','Lesotho','Liberia','Libya','Liechtenstein','Lithuania','Luxembourg','Macedonia','Madagascar','Malawi','Malaysia','Maldives','Mali','Malta','Marshall Islands','Mauritania','Mauritius','Mexico','Micronesia','Moldova','Monaco','Mongolia','Montenegro','Morocco','Mozambique','Myanmar','Namibia','Nauru','Nepal','Netherlands','New Zealand','Nicaragua','Niger','Nigeria','Norway','Oman','Pakistan','Palau','Palestine','Panama','Papua New Guinea','Paraguay','Peru','Philippines','Poland','Portugal','Qatar','Romania','Russian Federation','Rwanda','St Kitts & Nevis','St Lucia','Saint Vincent & the Grenadines','Samoa','San Marino','Sao Tome & Principe','Saudi Arabia','Senegal','Serbia','Seychelles','Sierra Leone','Singapore','Slovakia','Slovenia','Solomon Islands','Somalia','South Africa','South Sudan','Spain','Sri Lanka','Sudan','Suriname','Sweden','Switzerland','Syria','Taiwan','Tajikistan','Tanzania','Thailand','Togo','Tonga','Trinidad & Tobago','Tunisia','Turkey','Turkmenistan','Tuvalu','Uganda','Ukraine','United Arab Emirates','United Kingdom','United States','Uruguay','Uzbekistan','Vanuatu','Vatican City','Venezuela','Vietnam','Yemen','Zambia','Zimbabwe') NOT NULL,
  `checkIn` datetime NOT NULL,
  `checkOut` datetime NOT NULL,
  `night` int(11) NOT NULL,
  `room` enum('Queen Room','King Room','Deluxe King Room','Ezra Suite','Penthouse Suite') NOT NULL,
  `roomOption` enum('Room Only','Room & Breakfast','','') NOT NULL,
  `totalPrice` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guest`
--

INSERT INTO `guest` (`guestId`, `fn`, `sn`, `email`, `phone`, `address1`, `city`, `country`, `checkIn`, `checkOut`, `night`, `room`, `roomOption`, `totalPrice`) VALUES
(34, 'chen', 'geronimo', 'chen.geronimo@mail.com', '1236753456', '18 The Oak', 'Towneast, Dublin 24', '', '2024-11-20 00:00:00', '2024-11-30 00:00:00', 10, 'Ezra Suite', 'Room & Breakfast', 13200),
(35, 'chen', 'geronimo', 'c.g@mail.com', '1236753456', '18 The Oak', 'Dublin', '', '2024-11-28 00:00:00', '2024-11-30 00:00:00', 2, 'Ezra Suite', 'Room & Breakfast', 2640),
(36, 'Mauricio', 'Lozano Martinez', 'mau@gitol.com', '3481250947', 'Hidalgo 21', 'San Ignacio Cerro Gordo', 'Mexico', '2024-11-25 00:00:00', '2027-09-20 00:00:00', 1029, 'Ezra Suite', 'Room & Breakfast', 1358280),
(37, 'Mag', 'Doyle', 'mag.d@mail.com', '0123456789', '8 The Hill, Milbrook Road', 'Dublin 13', '', '2024-11-13 00:00:00', '2024-11-15 00:00:00', 2, 'King Room', 'Room Only', 1340),
(38, 'Peter', 'Michaels', 'pm@mail.com', '0897654556', '14 The Green ', 'Dublin 13', '', '2024-11-21 00:00:00', '2024-11-23 00:00:00', 2, 'King Room', 'Room Only', 1340),
(39, 'John', 'Blogs', 'j.b@mail.com', '0567863456', '24 The Wood', 'Sunset Road', 'Belgium', '2024-11-23 00:00:00', '2024-11-24 00:00:00', 1, 'King Room', 'Room & Breakfast', 730),
(40, 'John', 'Blogs', 'j.b@mail.com', '0567863456', '24 The Wood', 'Sunset Road', 'Belgium', '2024-11-23 00:00:00', '2024-11-24 00:00:00', 1, 'King Room', 'Room & Breakfast', 730),
(41, 'Karl', 'Norris', 'k.nor@mail.com', '0873645447', '28 The Wood', 'Dublin 24', '', '2024-11-21 00:00:00', '2024-11-24 00:00:00', 3, 'Deluxe King Room', 'Room Only', 25500),
(42, 'Karl', 'Norris', 'k.nor@mail.com', '0873645447', '28 The Wood', 'Dublin 24', '', '2024-11-21 00:00:00', '2024-11-24 00:00:00', 3, 'Deluxe King Room', 'Room Only', 25500),
(43, 'Karl', 'Norris', 'k.nor@mail.com', '0873645447', '28 The Wood', 'Dublin 24', '', '2024-11-21 00:00:00', '2024-11-24 00:00:00', 3, 'Deluxe King Room', 'Room Only', 25500),
(44, 'Brian', 'Knowles', 'bk@mail.com', '1922738346', '17 Sunny St', 'Dublin 20', '', '2024-11-23 00:00:00', '2024-11-30 00:00:00', 7, 'Queen Room', 'Room Only', 3920),
(45, 'Brian', 'Knowles', 'bk@mail.com', '1922738346', '17 Sunny St', 'Dublin 20', '', '2024-11-23 00:00:00', '2024-11-30 00:00:00', 7, 'Queen Room', 'Room Only', 3920),
(46, 'Fred', 'Sully', 'fs@mail.com', '0234567891', '20 The View', 'Towneast, Dublin 24', '', '2024-11-29 00:00:00', '2024-11-30 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(47, 'Fred', 'Sully', 'fs@mail.com', '0234567891', '20 The View', 'Towneast, Dublin 24', '', '2024-11-29 00:00:00', '2024-11-30 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(48, 'chen', 'geronimo', 'chen.geronimo@mail.com', '083-883-93', '18 The Oak', 'Sunset Road', 'Austria', '2024-11-15 00:00:00', '2024-11-27 00:00:00', 12, 'King Room', 'Room Only', 8040),
(49, 'chen', 'geronimo', 'chenylle.geronimo@gmail.com', '1236753456', '24 The Wood', 'Cork', '', '2024-11-19 00:00:00', '2024-11-21 00:00:00', 2, 'King Room', 'Room Only', 1340),
(50, 'Patrick', 'Byrne', 'p.byrne@mail.com', '0897643564', '17 Rose Lane', 'Seattle', 'United States', '2024-11-21 00:00:00', '2024-11-24 00:00:00', 3, 'Ezra Suite', 'Room Only', 3600),
(51, 'Patrick', 'Byrne', 'p.byrne@mail.com', '0897643564', '17 Rose Lane', 'Seattle', 'United States', '2024-11-21 00:00:00', '2024-11-24 00:00:00', 3, 'Ezra Suite', 'Room Only', 3600),
(52, 'Martin', 'Dunne', 'martin.dunne@mail.com', '0769548734', '21 The Wood', 'California', 'United States', '2024-11-20 00:00:00', '2024-11-21 00:00:00', 1, 'Penthouse Suite', 'Room & Breakfast', 5740),
(53, 'Martin', 'Dunne', 'martin.dunne@mail.com', '0769548734', '21 The Wood', 'California', 'United States', '2024-11-20 00:00:00', '2024-11-21 00:00:00', 1, 'Penthouse Suite', 'Room & Breakfast', 5740),
(54, 'Mauricio', 'surname', 'm.doyle@mail.com', '3481250947', 'Hidalgo 21', 'San Ignacio Cerro Gordo', 'Mexico', '2024-12-03 00:00:00', '2024-12-06 00:00:00', 3, 'Queen Room', 'Room Only', 1680),
(55, 'Mauricio', 'Lozano Martinez', 'mauritio.mk@gmail.com', '3481250947', 'Hidalgo 21', 'San Ignacio Cerro Gordo', 'Mexico', '2024-11-20 00:00:00', '2024-11-29 00:00:00', 9, 'Deluxe King Room', 'Room & Breakfast', 77580),
(56, 'Michael', 'Kors', 'm.kors@mail.com', 'wesd', '18 The Oak', 'Sunset Road', 'Belgium', '2024-11-21 00:00:00', '2024-11-22 00:00:00', 1, 'King Room', 'Room Only', 670),
(57, 'chen', 'geronimo', '23233', '1236753456', '24 The Wood', 'Towneast, Dublin 24', '', '2024-11-21 00:00:00', '2024-11-22 00:00:00', 1, 'King Room', 'Room Only', 670),
(58, 'Lucas', 'Crawford', 'l.c@mail.com', '0827364567', '19 The Branch ', 'Seattle', 'United States', '2024-11-26 00:00:00', '2024-11-27 00:00:00', 1, 'Deluxe King Room', 'Room Only', 850),
(59, 'Lucas', 'Crafword', 'l.c@mail.com', '0827364567', '19 The Branch ', 'Seattle', 'United States', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Ezra Suite', 'Room & Breakfast', 1320),
(60, 'chen', 'geronimo', 'chenylle.geronimo@gmail.com', '+353838839', '14 The Green ', 'Cork', 'Belarus', '2024-11-28 00:00:00', '2024-11-30 00:00:00', 2, 'Deluxe King Room', 'Room Only', 1700),
(61, 'John', 'Doyle', 'j.d@mail.com', '0875434567', '18 The Oak', 'Towneast, Dublin 24', '', '2024-11-28 00:00:00', '2024-11-30 00:00:00', 2, 'King Room', 'Room Only', 1340),
(62, 'Jason', 'Browne', 'j.browne@mail.com', '+shdfhsdfl', '8 The Hill, Milbrook Road', 'Cork', 'Bhutan', '2024-11-27 00:00:00', '2024-11-29 00:00:00', 2, 'King Room', 'Room & Breakfast', 1460),
(63, 'Jason', 'Browne', 'j.browne@mail.com', '+shdfhsdfl', '8 The Hill, Milbrook Road', 'Cork', 'Bhutan', '2024-11-27 00:00:00', '2024-11-29 00:00:00', 2, 'King Room', 'Room & Breakfast', 1460),
(64, 'Mauricio', 'Lozano Martinez', 'mauritio.mk@gmail.com', '+523481259', 'Hidalgo 21', 'San Ignacio Cerro Gordo ', 'Mexico', '2024-11-27 00:00:00', '2024-11-28 00:00:00', 1, 'Ezra Suite', 'Room Only', 1200),
(65, 'Lloyd', 'Dunne', 'l.d@mail.com', '+087543723', '17 The Green ', 'Dublin 13', '', '2024-11-26 00:00:00', '2024-11-28 00:00:00', 2, 'Queen Room', 'Room & Breakfast', 1240),
(66, 'Lloyd', 'Dunne', 'l.d@mail.com', '+087543723', '17 The Green ', 'Dublin 13', '', '2024-11-26 00:00:00', '2024-11-28 00:00:00', 2, 'Queen Room', 'Room & Breakfast', 1240),
(67, 'Joe', 'Williams', 'j.w@mail.com', '+083647567', '12 Lansdowne Rd', 'Dublin 14', '', '2024-11-26 00:00:00', '2024-11-27 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(68, 'Josh', 'Brien', 'j.brien@mail.com', '+084657844', '19 The Rd', 'Cork', '', '2024-11-29 00:00:00', '2024-11-30 00:00:00', 1, 'King Room', 'Room & Breakfast', 730),
(69, 'Josh', 'Brien', 'j.brien@mail.com', '+084657844', '19 The Rd', 'Cork', '', '2024-11-29 00:00:00', '2024-11-30 00:00:00', 1, 'King Room', 'Room & Breakfast', 730),
(70, 'Mauricio', 'Lozano Martinez', 'mauritio.mk@gmail.com', '0863452345', '14 The Green ', 'Sunset Road', 'Belgium', '2024-11-27 00:00:00', '2024-11-28 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(71, 'Mauricio', 'Lozano Martinez', 'mauritio.mk@gmail.com', '0863452345', '14 The Green ', 'Sunset Road', 'Belgium', '2024-11-27 00:00:00', '2024-11-28 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(72, 'Mauricio', 'Lozano Martinez', 'mauritio.mk@gmail.com', '0863452345', '14 The Green ', 'Sunset Road', 'Belgium', '2024-11-27 00:00:00', '2024-11-28 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(73, 'Kelsey', 'Duncan', 'k.duncan@mail.com', '+353847346', '2735 U.S. 34, Oswego', 'Illinois', 'United States', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Penthouse Suite', 'Room & Breakfast', 5740),
(74, 'Kelsey', 'Duncan', 'k.duncan@mail.com', '+353847346', '2735 U.S. 34, Oswego', 'Illinois', 'United States', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Penthouse Suite', 'Room & Breakfast', 5740),
(75, 'Kelsey', 'Duncan', 'k.duncan@mail.com', '+353847346', '2735 U.S. 34, Oswego', 'Illinois', 'United States', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Penthouse Suite', 'Room & Breakfast', 5740),
(76, 'Kelsey', 'Duncan', 'k.duncan@mail.com', '+353847346', '2735 U.S. 34, Oswego', 'Illinois', 'United States', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Penthouse Suite', 'Room & Breakfast', 5740),
(77, 'Kelsey', 'Duncan', 'k.duncan@mail.com', '+353847346', '2735 U.S. 34, Oswego', 'Illinois', 'United States', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Penthouse Suite', 'Room & Breakfast', 5740),
(78, 'Conor', 'Mcphillips', 'conormcphillips129@gmail.com', '0879332423', '148 Kimmage Road', 'Dublin', '', '2025-01-25 00:00:00', '2025-01-28 00:00:00', 3, 'King Room', 'Room & Breakfast', 2190),
(79, 'Richard', 'Yap', 'r.yap@mail.com', '0872563762', '24 Greenwood, Love Lane', 'Dublin 02', '', '2024-11-27 00:00:00', '2024-11-29 00:00:00', 2, 'King Room', 'Room Only', 1340),
(80, 'Richard', 'Yap', 'r.yap@mail.com', '0872563762', '24 Greenwood, Love Lane', 'Dublin 02', '', '2024-11-27 00:00:00', '2024-11-29 00:00:00', 2, 'King Room', 'Room Only', 1340),
(81, 'Brian', 'Richards', 'b.r@mail.com', '+353863563', '10 Mayfair ', 'Limerick', '', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Queen Room', 'Room & Breakfast', 620),
(82, 'Brian', 'Richards', 'b.r@mail.com', '+353863563', '10 Mayfair ', 'Limerick', '', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Queen Room', 'Room & Breakfast', 620),
(83, 'Brian', 'Richards', 'b.r@mail.com', '+353863563', '10 Mayfair ', 'Limerick', '', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Queen Room', 'Room & Breakfast', 620),
(84, 'kusdfliw', 'ksdjflkdj', 'sdhfv@akgsdfkhsb.com', '2477487297', 'djfhkds', 'hfkjsdbflkjan', 'Bahrain', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Deluxe King Room', 'Room Only', 850),
(85, 'kusdfliw', 'ksdjflkdj', 'sdhfv@akgsdfkhsb.com', '2477487297', 'djfhkds', 'hfkjsdbflkjan', 'Bahrain', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Deluxe King Room', 'Room Only', 850),
(86, 'Brian', 'Michaels', 'm.doyle@mail.com', '0832748920', '8 The Hill, Milbrook Road', 'Sunset Road', 'Belgium', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(87, 'Brian', 'Michaels', 'm.doyle@mail.com', '0832748920', '8 The Hill, Milbrook Road', 'Sunset Road', 'Belgium', '2024-11-28 00:00:00', '2024-11-29 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(88, 'Patrick', 'Doyle', 'l.c@mail.com', '0863452345', '8 The Hill, Milbrook Road', 'San Ignacio Cerro Gordo', 'Azerbaijan', '2024-12-06 00:00:00', '2024-12-07 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(89, 'Patrick', 'Doyle', 'l.c@mail.com', '0863452345', '8 The Hill, Milbrook Road', 'San Ignacio Cerro Gordo', 'Azerbaijan', '2024-12-06 00:00:00', '2024-12-07 00:00:00', 1, 'Queen Room', 'Room Only', 560),
(90, 'Brian', 'Dunne', 'm.doyle@mail.com', '1236753456', '14 The Green ', 'Dublin 13', 'Belgium', '2024-11-29 00:00:00', '2024-11-30 00:00:00', 1, 'King Room', 'Room Only', 670),
(91, 'Jerry', 'Tomlinson', 'j.t@mail.com', '+353835674', '14 The Green ', 'Dublin 13', '', '2024-12-11 00:00:00', '2024-12-13 00:00:00', 2, 'Deluxe King Room', 'Room & Breakfast', 1820);

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `memId` int(11) NOT NULL,
  `email` varchar(64) NOT NULL,
  `password` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `member`
--

INSERT INTO `member` (`memId`, `email`, `password`) VALUES
(1, 'chen.geronimo@mail.com', 'a1a8887793acfc199182a649e905daab'),
(2, 'p.byrne@mail.com', '23d45b337ff85d0a326a79082f7c6f50'),
(3, 'martin.dunne@mail.com', '23d45b337ff85d0a326a79082f7c6f50'),
(4, 'mauritio.mk@gmail.com', 'e3d0cd173a3342f1d2119cc5bce5d1d4'),
(5, 'l.c@mail.com', '127507e9739eced520b0edb1d84f54de'),
(6, 'conormcphillips129@gmail.com', '23d45b337ff85d0a326a79082f7c6f50'),
(7, 'j.t@mail.com', '217d0c01cb73e12104bb6567f5b3ae37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `guest`
--
ALTER TABLE `guest`
  ADD PRIMARY KEY (`guestId`);

--
-- Indexes for table `member`
--
ALTER TABLE `member`
  ADD PRIMARY KEY (`memId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `guest`
--
ALTER TABLE `guest`
  MODIFY `guestId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `member`
--
ALTER TABLE `member`
  MODIFY `memId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
