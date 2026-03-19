-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 26, 2024 at 01:51 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `restaurant`
--

-- --------------------------------------------------------

--
-- Table structure for table `continuesbooking`
--

CREATE TABLE `continuesbooking` (
  `bookingID` varchar(30) NOT NULL,
  `tableType` varchar(100) NOT NULL,
  `tableNo` int(20) NOT NULL,
  `startDate` varchar(100) NOT NULL,
  `endDate` varchar(100) NOT NULL,
  `noOfDays` varchar(20) NOT NULL,
  `time` varchar(20) NOT NULL,
  `paymentType` varchar(20) NOT NULL,
  `noOfPeople` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `continuesbooking`
--

INSERT INTO `continuesbooking` (`bookingID`, `tableType`, `tableNo`, `startDate`, `endDate`, `noOfDays`, `time`, `paymentType`, `noOfPeople`) VALUES
('987', 'Standard Table', 1, '15 May 2024', '18 May 2024', '3', '8.00-9.00 AM', 'Full Payment', ''),
('717492099', 'Outside Table', 7, '14 May 2024', '19 May 2024', '5', '16.00-17.00 PM', 'Full Payment', ''),
('20016590077604', 'Outside Table', 5, '17 May 2024', '20 May 2024', '3', '14.00-15.00 PM', 'Full Payment', ''),
('20016590077611', 'Counter Seating Table', 10, '17 May 2024', '21 May 2024', '4', '8.00-9.00 AM', 'Full Payment', ''),
('20016590077613', 'standard', 3, '21-05-2024', '24-05-2024', '3', '17.00-19.00 PM', 'full payment', '5');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `name` varchar(50) NOT NULL,
  `nic` varchar(12) NOT NULL,
  `phoneNo` int(15) NOT NULL,
  `email` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`name`, `nic`, `phoneNo`, `email`) VALUES
('thenil', '20013470398', 769177423, 'chama@gmail.com'),
('nethara', '20013470987', 756789876, 'netha@gmail.com'),
('amasha', '200165900776', 718619497, 'ama@gmail.com'),
('dilhara', '717492099', 718619496, 'suwi@gmail.com'),
('binadi', '789076567', 76890654, 'bina@gmail.com'),
('dilki', '997865434', 760740450, 'dil@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

CREATE TABLE `login` (
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`username`, `password`) VALUES
('amsha', '200165900776'),
('binadi', '789076567'),
('dilhara', '717492099'),
('dilki', '997865434'),
('nethara', '20013470987'),
('thenil', 'thenil');

-- --------------------------------------------------------

--
-- Table structure for table `onedaybooking`
--

CREATE TABLE `onedaybooking` (
  `bookingID` varchar(50) NOT NULL,
  `tableType` varchar(50) NOT NULL,
  `tableNo` int(20) NOT NULL,
  `date` varchar(20) NOT NULL,
  `time` varchar(20) NOT NULL,
  `paymentType` varchar(40) NOT NULL,
  `noOfPeople` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `onedaybooking`
--

INSERT INTO `onedaybooking` (`bookingID`, `tableType`, `tableNo`, `date`, `time`, `paymentType`, `noOfPeople`) VALUES
('20016590077603', 'Standard Table', 1, '17-05-2024', '8.00-9.00 AM', 'Full Payment', ''),
('20016590077608', 'standard', 2, '22-05-2024', '12-13', 'full', '6'),
('20016590077609', 'Outside Table', 5, '23-05-2024', '12.00-13.00 PM', 'Full Payment', ''),
('20016590077680', 'Standard Table', 1, '27-05-2024', '14.00-15.00 PM', 'Full Payment', '4'),
('456789', 'Standard Table', 1, '26-05-2024', '8.00-9.00 AM', 'Full Payment', '3'),
('717492099', 'Counter Seating Table', 9, '19-05-2024', '15.00-16.00 PM', 'Half Payment', ''),
('9876543', 'Standard Table', 1, '17-05-2024', '8.00-9.00 AM', 'Full Payment', ''),
('996785624', 'outside table', 5, '20-05-2024', '13.00-14.00 PM', 'Full Payment', '');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `paymentID` int(20) NOT NULL,
  `paymentMethod` varchar(20) NOT NULL,
  `total` varchar(20) NOT NULL,
  `tableNo` varchar(20) NOT NULL,
  `no` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`paymentID`, `paymentMethod`, `total`, `tableNo`, `no`) VALUES
(1, 'Bank', '1000.0', '', ''),
(2, 'Credit Card', '2000.0', '', ''),
(3, 'Bank', '5000.0', '', ''),
(4, 'Bank', '1000.0', '5', '4'),
(5, 'Bank', '4000.0', '10', '10'),
(6, 'Bank', '2000.0', '5', '4'),
(7, 'Bank', '4000.0', '10', '9'),
(8, 'Bank', '5000.0', '5', '4'),
(9, 'Bank', '5000.0', '1', '3');

-- --------------------------------------------------------

--
-- Table structure for table `specificbooking`
--

CREATE TABLE `specificbooking` (
  `bookingID` varchar(30) NOT NULL,
  `tableType` varchar(50) NOT NULL,
  `tableNo` int(20) NOT NULL,
  `startDate` varchar(100) NOT NULL,
  `endDate` varchar(100) NOT NULL,
  `day` varchar(100) NOT NULL,
  `noOfDays` varchar(20) NOT NULL,
  `time` varchar(20) NOT NULL,
  `paymentType` varchar(20) NOT NULL,
  `noOfPeople` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `specificbooking`
--

INSERT INTO `specificbooking` (`bookingID`, `tableType`, `tableNo`, `startDate`, `endDate`, `day`, `noOfDays`, `time`, `paymentType`, `noOfPeople`) VALUES
('20016590077602', 'Counter Seating Table', 6, '12 May 2024', '12 Jun 2024', 'Tuesday', '5', '14.00-15.00 PM', 'Full Payment', ''),
('717492099', 'Standard Table', 2, '15 May 2024', '14 Jun 2024', 'Monday', '5', '13.00-14.00 PM', 'Full Payment', ''),
('20016590077615', 'outside table', 5, '22-05-2024', '23-06-2024', 'Saturday', '5', '12.00-13.00 PM', 'Full payment', '2'),
('345678', 'Standard Table', 1, '7 May 2024', '22 May 2024', 'select', '3', '14.00-15.00 PM', 'Full Payment', '7'),
('9087', 'Standard Table', 1, '9 May 2024', '17 May 2024', 'select', '2', '8.00-9.00 AM', 'Full Payment', '9'),
('3456', 'Outside Table', 1, '8 May 2024', '8 Jun 2024', 'Friday', '5', '8.00-9.00 AM', 'Full Payment', '6');

-- --------------------------------------------------------

--
-- Table structure for table `tables`
--

CREATE TABLE `tables` (
  `tableNo` int(50) NOT NULL,
  `tableType` varchar(30) NOT NULL,
  `tableCode` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tables`
--

INSERT INTO `tables` (`tableNo`, `tableType`, `tableCode`) VALUES
(1, 'standard', 's-01'),
(2, 'Standard Table', 's-02'),
(3, 'Standard Table', 's-03'),
(4, 'Standard Table', 's-04'),
(5, 'Outside Table', '0-01'),
(6, 'Outside Table', '0-02'),
(7, 'Outside Table', 'o-03'),
(8, 'Counter Seating Table', 'c-01'),
(9, 'Counter Seating Table', 'c-02'),
(10, 'Counter Seating Table', 'c-03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`nic`);

--
-- Indexes for table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `onedaybooking`
--
ALTER TABLE `onedaybooking`
  ADD PRIMARY KEY (`bookingID`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`paymentID`);

--
-- Indexes for table `tables`
--
ALTER TABLE `tables`
  ADD PRIMARY KEY (`tableNo`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `paymentID` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tables`
--
ALTER TABLE `tables`
  MODIFY `tableNo` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
