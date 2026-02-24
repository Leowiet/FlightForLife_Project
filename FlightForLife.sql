-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Feb 24, 2026 at 12:58 PM
-- Server version: 12.2.2-MariaDB
-- PHP Version: 8.5.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `FlightForLife`
--

-- --------------------------------------------------------

--
-- Table structure for table `Account`
--

CREATE TABLE `Account` (
  `accountID` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Account`
--

INSERT INTO `Account` (`accountID`, `name`, `password`, `email`) VALUES
(1, 'Somchai Jaidee', 'pass1234', 'somchai.j@email.com'),
(2, 'Nattapong K.', 'abc@2025', 'nattapong95@gmail.com'),
(3, 'Pimchanok Love', 'pim123456', 'pim.love99@hotmail.com'),
(4, 'Test User', 'testpass', 'test@flightforlife.com');

-- --------------------------------------------------------

--
-- Table structure for table `Airlines`
--

CREATE TABLE `Airlines` (
  `airlineID` int(11) NOT NULL,
  `airlineName` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Airlines`
--

INSERT INTO `Airlines` (`airlineID`, `airlineName`) VALUES
(1, 'Thai Airways International'),
(2, 'Bangkok Airways'),
(3, 'Emirates'),
(4, 'Singapore Airlines'),
(5, 'Qatar Airways'),
(6, 'AirAsia');

-- --------------------------------------------------------

--
-- Table structure for table `Airports`
--

CREATE TABLE `Airports` (
  `airportID` int(11) NOT NULL,
  `airportName` varchar(150) NOT NULL,
  `city` int(11) NOT NULL,
  `country` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Airports`
--

INSERT INTO `Airports` (`airportID`, `airportName`, `city`, `country`) VALUES
(1, 'Suvarnabhumi Airport', 1, 1),
(2, 'Don Mueang International', 1, 1),
(3, 'Chiang Mai International', 2, 1),
(4, 'Phuket International', 3, 1),
(5, 'Singapore Changi Airport', 4, 2),
(6, 'Kuala Lumpur International', 5, 3),
(7, 'Dubai International', 6, 4),
(8, 'Suvarnabhumi Airport', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `Booking`
--

CREATE TABLE `Booking` (
  `bookingID` int(11) NOT NULL,
  `triptypeID` int(11) NOT NULL,
  `bookingDate` date NOT NULL,
  `totalprice` double NOT NULL,
  `bookingstatusID` int(11) NOT NULL,
  `passengerID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Booking&Routes`
--

CREATE TABLE `Booking&Routes` (
  `B&R_ID` int(11) NOT NULL,
  `bookingID` int(11) NOT NULL,
  `routesID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `BookingStatus`
--

CREATE TABLE `BookingStatus` (
  `bookingStatusID` int(11) NOT NULL,
  `bookingstatusName` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `BookingStatus`
--

INSERT INTO `BookingStatus` (`bookingStatusID`, `bookingstatusName`) VALUES
(1, 'Pending'),
(2, 'Confirmed'),
(3, 'Checked-in'),
(4, 'Boarded'),
(5, 'Cancelled'),
(6, 'No-show');

-- --------------------------------------------------------

--
-- Table structure for table `Flight`
--

CREATE TABLE `Flight` (
  `flightID` int(11) NOT NULL,
  `flightNumber` varchar(50) NOT NULL,
  `totalSeat` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Flight`
--

INSERT INTO `Flight` (`flightID`, `flightNumber`, `totalSeat`) VALUES
(1, 'TG401', 180),
(2, 'TG403', 180),
(3, 'FD312', 180),
(4, 'EK385', 280),
(5, 'SQ972', 285),
(6, 'QR837', 281);

-- --------------------------------------------------------

--
-- Table structure for table `FlightSeats`
--

CREATE TABLE `FlightSeats` (
  `flightSeatsID` int(11) NOT NULL,
  `flightID` int(11) NOT NULL,
  `seatClassID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `GeneralPrice`
--

CREATE TABLE `GeneralPrice` (
  `generalPriceID` int(11) NOT NULL,
  `airlineID` int(11) NOT NULL,
  `seatClassID` int(11) NOT NULL,
  `price` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `GeneralPrice`
--

INSERT INTO `GeneralPrice` (`generalPriceID`, `airlineID`, `seatClassID`, `price`) VALUES
(1, 1, 1, 3200),
(2, 1, 3, 18500),
(3, 6, 1, 1450),
(4, 3, 1, 9800),
(5, 3, 3, 52000),
(6, 5, 1, 8500);

-- --------------------------------------------------------

--
-- Table structure for table `LuggageWeight`
--

CREATE TABLE `LuggageWeight` (
  `luggageWeightID` int(11) NOT NULL,
  `airlineID` int(11) NOT NULL,
  `min_kg` double NOT NULL,
  `max_kg` double NOT NULL,
  `percentage_price` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `LuggageWeight`
--

INSERT INTO `LuggageWeight` (`luggageWeightID`, `airlineID`, `min_kg`, `max_kg`, `percentage_price`) VALUES
(1, 1, 0, 23, 0),
(2, 1, 24, 30, 1.4),
(3, 1, 31, 40, 2.2),
(4, 2, 0, 20, 0),
(5, 2, 21, 30, 1.6),
(6, 2, 31, 40, 2.5),
(7, 3, 0, 35, 0),
(8, 3, 36, 40, 1.3),
(9, 3, 41, 50, 1.8),
(10, 4, 0, 30, 0),
(11, 4, 31, 40, 1.45),
(12, 4, 41, 50, 2.1),
(13, 5, 0, 25, 0),
(14, 5, 26, 35, 1.5),
(15, 5, 36, 45, 2),
(16, 6, 0, 0, 0),
(17, 6, 1, 10, 1),
(18, 6, 11, 20, 1.8),
(19, 6, 21, 30, 3),
(20, 6, 31, 40, 4.5);

-- --------------------------------------------------------

--
-- Table structure for table `Passenger`
--

CREATE TABLE `Passenger` (
  `passengerID` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `passportID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Passenger`
--

INSERT INTO `Passenger` (`passengerID`, `name`, `phone`, `email`, `passportID`) VALUES
(1, 'Somchai Jaidee', '812345678', 'somchai.j@email.com', 1),
(2, 'Nattapong Khamchai', '898765432', 'natta.kham@gmail.com', 2),
(3, 'Aisyah Binti Rahman', '60126668899', 'aisyah.r@ymail.com', 3),
(4, 'Mohammed Al Mansoori', '971501234567', 'm.almansoori@outlook.com', 4);

-- --------------------------------------------------------

--
-- Table structure for table `Passport`
--

CREATE TABLE `Passport` (
  `passportID` int(11) NOT NULL,
  `passportNumber` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Passport`
--

INSERT INTO `Passport` (`passportID`, `passportNumber`) VALUES
(1, 'AB1234567'),
(2, 'TH9876543'),
(3, 'SG11223344'),
(4, 'AE55667788');

-- --------------------------------------------------------

--
-- Table structure for table `Payment`
--

CREATE TABLE `Payment` (
  `paymentID` int(11) NOT NULL,
  `paymentMethodID` int(11) NOT NULL,
  `paymentstatusID` int(11) NOT NULL,
  `paymentDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `PaymentMethod`
--

CREATE TABLE `PaymentMethod` (
  `paymentMethodID` int(11) NOT NULL,
  `paymentMethodName` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `PaymentMethod`
--

INSERT INTO `PaymentMethod` (`paymentMethodID`, `paymentMethodName`) VALUES
(1, 'Credit Card'),
(2, 'Debit Card'),
(3, 'Bank Transfer'),
(4, 'PromptPay'),
(5, 'PayPal'),
(6, 'Cash at Airport');

-- --------------------------------------------------------

--
-- Table structure for table `PaymentStatus`
--

CREATE TABLE `PaymentStatus` (
  `paymentStatusID` int(11) NOT NULL,
  `paymentstatus` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `PaymentStatus`
--

INSERT INTO `PaymentStatus` (`paymentStatusID`, `paymentstatus`) VALUES
(1, 'Pending'),
(2, 'Completed'),
(3, 'Failed'),
(4, 'Refunded'),
(5, 'Partially Refunded');

-- --------------------------------------------------------

--
-- Table structure for table `Routes`
--

CREATE TABLE `Routes` (
  `routesID` int(11) NOT NULL,
  `departureAirport` int(11) NOT NULL,
  `arrivalAirport` int(11) NOT NULL,
  `flightID` int(11) NOT NULL,
  `departDateTime` datetime NOT NULL,
  `arrivalDateTime` datetime NOT NULL,
  `airlineID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Routes`
--

INSERT INTO `Routes` (`routesID`, `departureAirport`, `arrivalAirport`, `flightID`, `departDateTime`, `arrivalDateTime`, `airlineID`) VALUES
(1, 1, 3, 1, '2026-03-15 08:20:00', '2026-03-15 09:45:00', 1),
(2, 3, 1, 2, '2026-03-18 10:15:00', '2026-03-18 11:40:00', 1),
(3, 1, 4, 3, '2026-03-20 06:10:00', '2026-03-20 07:35:00', 6),
(4, 1, 7, 4, '2026-04-05 02:40:00', '2026-04-05 06:15:00', 3),
(5, 1, 5, 5, '2026-04-10 09:05:00', '2026-04-10 15:10:00', 5);

-- --------------------------------------------------------

--
-- Table structure for table `SeatClass`
--

CREATE TABLE `SeatClass` (
  `seatClassID` int(11) NOT NULL,
  `className` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `SeatClass`
--

INSERT INTO `SeatClass` (`seatClassID`, `className`) VALUES
(1, 'Economy'),
(2, 'Premium Economy'),
(3, 'Business'),
(4, 'First');

-- --------------------------------------------------------

--
-- Table structure for table `TripType`
--

CREATE TABLE `TripType` (
  `triptypeID` int(11) NOT NULL,
  `triptypeName` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `TripType`
--

INSERT INTO `TripType` (`triptypeID`, `triptypeName`) VALUES
(1, 'One Way'),
(2, 'Round Trip'),
(3, 'Multi-City');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Account`
--
ALTER TABLE `Account`
  ADD PRIMARY KEY (`accountID`);

--
-- Indexes for table `Airlines`
--
ALTER TABLE `Airlines`
  ADD PRIMARY KEY (`airlineID`);

--
-- Indexes for table `Airports`
--
ALTER TABLE `Airports`
  ADD PRIMARY KEY (`airportID`);

--
-- Indexes for table `Booking`
--
ALTER TABLE `Booking`
  ADD PRIMARY KEY (`bookingID`);

--
-- Indexes for table `Booking&Routes`
--
ALTER TABLE `Booking&Routes`
  ADD PRIMARY KEY (`B&R_ID`);

--
-- Indexes for table `BookingStatus`
--
ALTER TABLE `BookingStatus`
  ADD PRIMARY KEY (`bookingStatusID`);

--
-- Indexes for table `Flight`
--
ALTER TABLE `Flight`
  ADD PRIMARY KEY (`flightID`);

--
-- Indexes for table `FlightSeats`
--
ALTER TABLE `FlightSeats`
  ADD PRIMARY KEY (`flightSeatsID`);

--
-- Indexes for table `GeneralPrice`
--
ALTER TABLE `GeneralPrice`
  ADD PRIMARY KEY (`generalPriceID`);

--
-- Indexes for table `LuggageWeight`
--
ALTER TABLE `LuggageWeight`
  ADD PRIMARY KEY (`luggageWeightID`);

--
-- Indexes for table `Passenger`
--
ALTER TABLE `Passenger`
  ADD PRIMARY KEY (`passengerID`);

--
-- Indexes for table `Passport`
--
ALTER TABLE `Passport`
  ADD PRIMARY KEY (`passportID`);

--
-- Indexes for table `Payment`
--
ALTER TABLE `Payment`
  ADD PRIMARY KEY (`paymentID`);

--
-- Indexes for table `PaymentMethod`
--
ALTER TABLE `PaymentMethod`
  ADD PRIMARY KEY (`paymentMethodID`);

--
-- Indexes for table `PaymentStatus`
--
ALTER TABLE `PaymentStatus`
  ADD PRIMARY KEY (`paymentStatusID`);

--
-- Indexes for table `Routes`
--
ALTER TABLE `Routes`
  ADD PRIMARY KEY (`routesID`);

--
-- Indexes for table `SeatClass`
--
ALTER TABLE `SeatClass`
  ADD PRIMARY KEY (`seatClassID`);

--
-- Indexes for table `TripType`
--
ALTER TABLE `TripType`
  ADD PRIMARY KEY (`triptypeID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Account`
--
ALTER TABLE `Account`
  MODIFY `accountID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Airlines`
--
ALTER TABLE `Airlines`
  MODIFY `airlineID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `Airports`
--
ALTER TABLE `Airports`
  MODIFY `airportID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `Booking&Routes`
--
ALTER TABLE `Booking&Routes`
  MODIFY `B&R_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `BookingStatus`
--
ALTER TABLE `BookingStatus`
  MODIFY `bookingStatusID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `Flight`
--
ALTER TABLE `Flight`
  MODIFY `flightID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `FlightSeats`
--
ALTER TABLE `FlightSeats`
  MODIFY `flightSeatsID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `GeneralPrice`
--
ALTER TABLE `GeneralPrice`
  MODIFY `generalPriceID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `LuggageWeight`
--
ALTER TABLE `LuggageWeight`
  MODIFY `luggageWeightID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `Passenger`
--
ALTER TABLE `Passenger`
  MODIFY `passengerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Passport`
--
ALTER TABLE `Passport`
  MODIFY `passportID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Payment`
--
ALTER TABLE `Payment`
  MODIFY `paymentID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `PaymentMethod`
--
ALTER TABLE `PaymentMethod`
  MODIFY `paymentMethodID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `PaymentStatus`
--
ALTER TABLE `PaymentStatus`
  MODIFY `paymentStatusID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `Routes`
--
ALTER TABLE `Routes`
  MODIFY `routesID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `SeatClass`
--
ALTER TABLE `SeatClass`
  MODIFY `seatClassID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `TripType`
--
ALTER TABLE `TripType`
  MODIFY `triptypeID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
