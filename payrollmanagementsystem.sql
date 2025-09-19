-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 19, 2025 at 09:20 AM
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
-- Database: `payrollmanagementsystem`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `employeesID` int(25) NOT NULL,
  `date` varchar(25) NOT NULL,
  `TimeIn` varchar(25) NOT NULL,
  `TimeOut` varchar(20) NOT NULL,
  `late` varchar(25) NOT NULL,
  `Overtime` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`employeesID`, `date`, `TimeIn`, `TimeOut`, `late`, `Overtime`) VALUES
(123, '01312006', '2', '5', '1', '2'),
(124, '01412006', '5', '7', '8', '9');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `departmentID` int(25) NOT NULL,
  `name1` varchar(25) NOT NULL,
  `deptHead` varchar(25) NOT NULL,
  `OfficeLocation` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`departmentID`, `name1`, `deptHead`, `OfficeLocation`) VALUES
(12345, 'secret124', 'msSusuie', 'fourthfloor'),
(12546, 'hello12', 'msBobi', 'groudfloor');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employeesID` int(25) NOT NULL,
  `name` varchar(25) NOT NULL,
  `lastname` varchar(25) NOT NULL,
  `department` varchar(20) NOT NULL,
  `position` varchar(25) NOT NULL,
  `email` varchar(15) NOT NULL,
  `Username` varchar(25) NOT NULL,
  `Password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employeesID`, `name`, `lastname`, `department`, `position`, `email`, `Username`, `Password`) VALUES
(123, 'unknown2', 'ladran', 'secret34', 'Secretary', 'jo@gmail.com', 'jojo', 'kaka'),
(124, 'Faye', 'villaruel', 'unknown123', 'president', 'faye@gmail.com', 'fayefaye', 'faye123');

-- --------------------------------------------------------

--
-- Table structure for table `payroll`
--

CREATE TABLE `payroll` (
  `payrollID` int(11) NOT NULL,
  `employeesID` int(11) NOT NULL,
  `salaryID` int(11) NOT NULL,
  `payPeriodStart` int(11) NOT NULL,
  `payPeriodEnd` int(11) NOT NULL,
  `netPay` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll`
--

INSERT INTO `payroll` (`payrollID`, `employeesID`, `salaryID`, `payPeriodStart`, `payPeriodEnd`, `netPay`) VALUES
(2020, 123, 1, 1, 2, 56),
(2021, 124, 2, 2, 3, 8);

-- --------------------------------------------------------

--
-- Table structure for table `salaries`
--

CREATE TABLE `salaries` (
  `salaryID` int(25) NOT NULL,
  `salary` varchar(25) NOT NULL,
  `amountIncentives` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `salaries`
--

INSERT INTO `salaries` (`salaryID`, `salary`, `amountIncentives`) VALUES
(1, '200k', '200'),
(2, '300k', '123');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD UNIQUE KEY `employeesID` (`employeesID`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employeesID`);

--
-- Indexes for table `payroll`
--
ALTER TABLE `payroll`
  ADD UNIQUE KEY `employeesID` (`employeesID`,`salaryID`),
  ADD KEY `salaryID` (`salaryID`);

--
-- Indexes for table `salaries`
--
ALTER TABLE `salaries`
  ADD PRIMARY KEY (`salaryID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employeesID` int(25) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

--
-- AUTO_INCREMENT for table `salaries`
--
ALTER TABLE `salaries`
  MODIFY `salaryID` int(25) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`employeesID`) REFERENCES `payroll` (`employeesID`);

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`employeesID`) REFERENCES `attendance` (`employeesID`),
  ADD CONSTRAINT `employees_ibfk_2` FOREIGN KEY (`employeesID`) REFERENCES `payroll` (`employeesID`);

--
-- Constraints for table `payroll`
--
ALTER TABLE `payroll`
  ADD CONSTRAINT `payroll_ibfk_1` FOREIGN KEY (`salaryID`) REFERENCES `salaries` (`salaryID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
