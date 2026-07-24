-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 24, 2026 at 05:45 AM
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
-- Database: `shs_sms`
--

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `course_ID` int(11) NOT NULL,
  `course_name` varchar(30) DEFAULT NULL,
  `course_desc` varchar(30) DEFAULT NULL,
  `sy` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`course_ID`, `course_name`, `course_desc`, `sy`) VALUES
(1, 'tech_pro', 'CP_java', 2026),
(2, 'tech_pro', 'CP_java', 2026);

-- --------------------------------------------------------

--
-- Table structure for table `instructor`
--

CREATE TABLE `instructor` (
  `ins_ID` int(11) NOT NULL,
  `fname` varchar(225) DEFAULT NULL,
  `lname` varchar(225) DEFAULT NULL,
  `gender` enum('M','F') DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `ins_email` varchar(20) DEFAULT NULL,
  `ins_pass` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `instructor`
--

INSERT INTO `instructor` (`ins_ID`, `fname`, `lname`, `gender`, `age`, `ins_email`, `ins_pass`) VALUES
(1, 'PHILLIP JOHN', 'BELO', 'M', 30, 'phillipbelo@gmail.co', 'belo1234'),
(2, 'JESSA GAY', 'TAGMA', 'F', 30, 'jessatagma@gmail.com', 'jessa1234');

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `sched_ID` int(11) NOT NULL,
  `subj_ID` int(11) DEFAULT NULL,
  `ins_ID` int(11) DEFAULT NULL,
  `course_ID` int(11) DEFAULT NULL,
  `stud_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`sched_ID`, `subj_ID`, `ins_ID`, `course_ID`, `stud_ID`) VALUES
(1, 1, 1, 1, 1),
(2, 2, 2, 2, 2);

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `stud_ID` int(11) NOT NULL,
  `fname` varchar(225) DEFAULT NULL,
  `lname` varchar(225) DEFAULT NULL,
  `gender` enum('M','F') DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `stud_email` varchar(20) DEFAULT NULL,
  `stud_pass` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`stud_ID`, `fname`, `lname`, `gender`, `age`, `stud_email`, `stud_pass`) VALUES
(1, 'Bhen Anthony', 'Hinlayagan', 'M', 17, 'bhen.hinlayagan12@gm', 'bhen1234'),
(2, 'Angel', 'Abne', 'F', 17, 'angel.abne@gmail.com', 'abne1234');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subj_ID` int(11) NOT NULL,
  `subj_name` varchar(30) DEFAULT NULL,
  `course_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subj_ID`, `subj_name`, `course_ID`) VALUES
(1, 'CP_JAVA', 1),
(2, 'CP_JAVA', 2);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `trans_ID` int(11) NOT NULL,
  `trans_name` varchar(50) DEFAULT NULL,
  `stud_ID` int(11) DEFAULT NULL,
  `trans_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`trans_ID`, `trans_name`, `stud_ID`, `trans_date`) VALUES
(1, 'transactions1', 1, '0000-00-00'),
(2, 'transactions2', 2, '0000-00-00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`course_ID`);

--
-- Indexes for table `instructor`
--
ALTER TABLE `instructor`
  ADD PRIMARY KEY (`ins_ID`),
  ADD UNIQUE KEY `ins_email` (`ins_email`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`sched_ID`),
  ADD KEY `subj_ID` (`subj_ID`),
  ADD KEY `ins_ID` (`ins_ID`),
  ADD KEY `course_ID` (`course_ID`),
  ADD KEY `stud_ID` (`stud_ID`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`stud_ID`),
  ADD UNIQUE KEY `stud_email` (`stud_email`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subj_ID`),
  ADD KEY `course_ID` (`course_ID`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`trans_ID`),
  ADD KEY `stud_ID` (`stud_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `course_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `instructor`
--
ALTER TABLE `instructor`
  MODIFY `ins_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `sched_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `stud_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `subj_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `trans_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_ibfk_1` FOREIGN KEY (`subj_ID`) REFERENCES `subjects` (`subj_ID`),
  ADD CONSTRAINT `schedules_ibfk_2` FOREIGN KEY (`ins_ID`) REFERENCES `instructor` (`ins_ID`),
  ADD CONSTRAINT `schedules_ibfk_3` FOREIGN KEY (`course_ID`) REFERENCES `course` (`course_ID`),
  ADD CONSTRAINT `schedules_ibfk_4` FOREIGN KEY (`stud_ID`) REFERENCES `student` (`stud_ID`);

--
-- Constraints for table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `subjects_ibfk_1` FOREIGN KEY (`course_ID`) REFERENCES `course` (`course_ID`);

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`stud_ID`) REFERENCES `student` (`stud_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
