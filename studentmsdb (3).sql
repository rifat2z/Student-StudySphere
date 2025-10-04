-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 18, 2025 at 06:07 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.0.19

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `studentmsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `ID` int(10) NOT NULL,
  `AdminName` varchar(120) DEFAULT NULL,
  `UserName` varchar(120) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Password` varchar(200) DEFAULT NULL,
  `AdminRegdate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`ID`, `AdminName`, `UserName`, `MobileNumber`, `Email`, `Password`, `AdminRegdate`) VALUES
(1, 'ADMIN', 'admin', 1404293135, 'admin@gmail.com', '21232f297a57a5a743894a0e4a801fc3', '2025-01-01 04:36:52');

-- --------------------------------------------------------

--
-- Table structure for table `tblclass`
--

CREATE TABLE `tblclass` (
  `ID` int(5) NOT NULL,
  `ClassName` varchar(50) DEFAULT NULL,
  `Section` varchar(20) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblclass`
--

INSERT INTO `tblclass` (`ID`, `ClassName`, `Section`, `CreationDate`) VALUES
(1, 'CSE', 'A', '2025-01-01 04:42:14'),
(2, 'BBA', 'B', '2025-01-01 04:42:14'),
(3, 'EEE', 'C', '2025-01-01 04:42:14'),
(4, '6', 'A', '2025-01-01 04:42:14'),
(5, '7', 'B', '2025-01-01 04:42:14'),
(6, '11', 'C', '2025-01-01 04:42:14'),
(7, '11', 'D', '2025-01-01 04:42:14'),
(8, '12', 'A', '2025-01-01 04:42:14');

-- --------------------------------------------------------

--
-- Table structure for table `tblhomework`
--

CREATE TABLE `tblhomework` (
  `id` int(11) NOT NULL,
  `homeworkTitle` mediumtext DEFAULT NULL,
  `classId` int(11) DEFAULT NULL,
  `homeworkDescription` longtext DEFAULT NULL,
  `homeworkFile` longtext DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp(),
  `lastDateofSubmission` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblhomework`
--

INSERT INTO `tblhomework` (`id`, `homeworkTitle`, `classId`, `homeworkDescription`, `homeworkFile`, `postingDate`, `lastDateofSubmission`) VALUES
(5, 'Project Report And Presentation', 1, 'Make the Project Report And Presentation 19-02-2025.........', NULL, '2025-02-16 15:06:47', '2025-02-19'),
(6, 'RRR', 1, '01-07-2025', NULL, '2025-07-01 03:02:06', '2025-07-01'),
(7, 'TEST 04-07-2025', 1, 'Testing ', NULL, '2025-07-04 17:16:55', '2025-07-07'),
(8, 'Test 02', 1, 'test', NULL, '2025-07-04 17:37:59', '2025-07-07'),
(9, 'tanzim', 1, 'sadasdasdasdsad', NULL, '2025-07-09 15:34:06', '2025-07-16'),
(11, 'New homework test', 1, 'asdasdasdasdasdas', '7f7d02b58f84a4f557bb98b3752f7299.pdf', '2025-07-09 16:08:34', '2025-07-12'),
(12, '14', 1, 'hjghjhjhgjhjghjgh', 'ee93f933f25f84003d7c704a939b55bc.pdf', '2025-07-14 16:25:27', '2025-07-24');

-- --------------------------------------------------------

--
-- Table structure for table `tblnotice`
--

CREATE TABLE `tblnotice` (
  `ID` int(5) NOT NULL,
  `NoticeTitle` mediumtext DEFAULT NULL,
  `ClassId` int(10) DEFAULT NULL,
  `NoticeMsg` mediumtext DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblnotice`
--

INSERT INTO `tblnotice` (`ID`, `NoticeTitle`, `ClassId`, `NoticeMsg`, `CreationDate`) VALUES
(9, 'PROJECT OR THESIS WORK', 1, 'PROJECT OR THESIS WORK ON 07/01/2025', '2025-07-01 17:14:17');

-- --------------------------------------------------------

--
-- Table structure for table `tblpage`
--

CREATE TABLE `tblpage` (
  `ID` int(10) NOT NULL,
  `PageType` varchar(200) DEFAULT NULL,
  `PageTitle` mediumtext DEFAULT NULL,
  `PageDescription` mediumtext DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `MobileNumber` varchar(250) DEFAULT NULL,
  `UpdationDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblpage`
--

INSERT INTO `tblpage` (`ID`, `PageType`, `PageTitle`, `PageDescription`, `Email`, `MobileNumber`, `UpdationDate`) VALUES
(1, 'aboutus', 'About Us', '<div style=\"text-align: start;\"><font color=\"#7b8898\" face=\"Mercury SSm A, Mercury SSm B, Georgia, Times, Times New Roman, Microsoft YaHei New, Microsoft Yahei, ????, ??, SimSun, STXihei, ????, serif\"><span style=\"font-size: 26px;\">A Project By Rifat Student StudySphere</span></font></div>', NULL, NULL, NULL),
(2, 'contactus', 'Contact Us', 'Bogura', 'rifathossenpub19@gmail.com', '01404293135', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblpublicnotice`
--

CREATE TABLE `tblpublicnotice` (
  `ID` int(5) NOT NULL,
  `NoticeTitle` varchar(200) DEFAULT NULL,
  `NoticeMessage` mediumtext DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblpublicnotice`
--

INSERT INTO `tblpublicnotice` (`ID`, `NoticeTitle`, `NoticeMessage`, `CreationDate`) VALUES
(3, '19th Batch Defence Date', '07-01-2025', '2025-01-04 04:14:32');

-- --------------------------------------------------------

--
-- Table structure for table `tblstudent`
--

CREATE TABLE `tblstudent` (
  `ID` int(10) NOT NULL,
  `StudentName` varchar(200) DEFAULT NULL,
  `StudentEmail` varchar(200) DEFAULT NULL,
  `StudentClass` varchar(100) DEFAULT NULL,
  `Gender` varchar(50) DEFAULT NULL,
  `DOB` date DEFAULT NULL,
  `StuID` varchar(200) DEFAULT NULL,
  `FatherName` mediumtext DEFAULT NULL,
  `MotherName` mediumtext DEFAULT NULL,
  `ContactNumber` varchar(200) DEFAULT NULL,
  `AltenateNumber` varchar(200) DEFAULT NULL,
  `Address` mediumtext DEFAULT NULL,
  `UserName` varchar(200) DEFAULT NULL,
  `Password` varchar(200) DEFAULT NULL,
  `permission` int(11) DEFAULT NULL,
  `Image` varchar(200) DEFAULT NULL,
  `DateofAdmission` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblstudent`
--

INSERT INTO `tblstudent` (`ID`, `StudentName`, `StudentEmail`, `StudentClass`, `Gender`, `DOB`, `StuID`, `FatherName`, `MotherName`, `ContactNumber`, `AltenateNumber`, `Address`, `UserName`, `Password`, `permission`, `Image`, `DateofAdmission`) VALUES
(7, 'RIFAT', 'asdfdsa@gmail.com', '1', 'Male', '2000-01-01', '01921206009', 'sadfjio', 'IUDFAa', '1404293135', '159466664', 'Bogura', 'Rifat', '2c6ecd935a2727c9abfef3fb836595b7', 1, '4efdd2f969559e8b1c92e99f32ded48e1739552540.jpg', '2025-02-14 17:02:20'),
(8, 'RIFAT2', 'ghujg@gmail.com', '3', 'Male', '2000-01-02', '019212026009991', 'gfdcg', 'yfykjnjk', '156541564', '6456523', 'bogura', 'Rifat2', '2c6ecd935a2727c9abfef3fb836595b7', 0, '3fb5ed13afe8714a7e5d13ee506003dd1739635825.jpg', '2025-02-15 16:10:26'),
(9, 'RAHAT', 'rahat@gmail.com', '1', 'Male', '2002-08-01', '01921206001', 'Md Hasan Ali', 'Mst Hamida Begum', '1454369757', '4589766568', 'Bogura', 'rahat', 'b08cfab3c550a8f6630d9469203f3079', 0, 'a22a794c036c06431e632f9d5e2e298f1751741732.jpg', '2025-07-05 18:55:32'),
(13, 'Zayan', 'Zayan@gmail.com', '5', 'Male', '2025-07-08', '456', 'newstd', 'newstd', '1774137135', '177413754', 'ssad', 'zayan', '81dc9bdb52d04dc20036dbd8313ed055', 0, '108f418eced30d411e02985dd3bda6661751990106.png', '2025-07-08 15:55:06'),
(14, 'ayat ', 'aytat@gmail.com', '1', 'Female', '2025-07-09', '654', 'tanzim ', 'jesmin', '1774137135', '1774137135', 'sadasdasdasd', 'ayat', '81dc9bdb52d04dc20036dbd8313ed055', 1, 'a9ae2e3c1694a9f48f616ecb9e67edbc1752166460.png', '2025-07-10 16:44:07'),
(15, 'zayat', 'jobsite771@gmail.com', '6', 'Female', '2025-07-03', '654217', 'yhut', 'ojtfd', '0177000000', '0177000000', 'dasds', 'adomin', '578c524510002c92554ea26617d20f33', 0, '695e721f70b78df420fa4759739fb1931752508492.jpg', '2025-07-14 15:54:52'),
(18, 'Tonima', 'rifatcoc99@gmail.com', '1', 'Male', '2025-07-17', '6578', 'sifatf', 'jesmin', '01774137135', '0177413754', 'dasdasdasd', 'tonima', '8a3002f9e7ce71a52f2532a1d81635e5', 1, 'f259861bf53ab768ad419945465342de1752854357.jpg', '2025-07-18 15:59:17'),
(19, 'Towsif', 'rifatcoc99@gmail.com', '1', 'Male', '2025-07-15', '7458', 'titu', 'jesmin', '01774137135', '01774137135', 'Zora Zaider Para, Shajahanpur,Ranirhat, Bogura', 'towsif', 'a7eacb2aa0600303dd7f0b383a813978', 1, 'f259861bf53ab768ad419945465342de1752854496.jpg', '2025-07-18 16:01:36');

-- --------------------------------------------------------

--
-- Table structure for table `tbluploadedhomeworks`
--

CREATE TABLE `tbluploadedhomeworks` (
  `id` int(11) NOT NULL,
  `homeworkId` int(11) DEFAULT NULL,
  `studentId` int(11) DEFAULT NULL,
  `homeworkDescription` longtext DEFAULT NULL,
  `homeworkFile` varchar(255) DEFAULT NULL,
  `postinDate` timestamp NULL DEFAULT current_timestamp(),
  `adminRemark` mediumtext DEFAULT NULL,
  `adminRemarkDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbluploadedhomeworks`
--

INSERT INTO `tbluploadedhomeworks` (`id`, `homeworkId`, `studentId`, `homeworkDescription`, `homeworkFile`, `postinDate`, `adminRemark`, `adminRemarkDate`) VALUES
(1, 2, 4, 'upload', '869d2b4df212b9b55402b8fca8e28870.pdf', '2025-01-01 05:47:45', 'ok', '2025-01-01 09:44:36'),
(2, 4, 6, 'Done', 'a375fcfbcac4b897b4574fbd4003467d.pdf', '2025-01-04 04:13:46', NULL, NULL),
(3, 5, 7, 'MD RIFAT HOSSEN (ID:01921206009) Batch: 19th', '3414fe72d2dda3ee7bf2e763d1f0de3adocx', '2025-02-16 15:41:55', '9', '2025-02-16 15:43:37'),
(4, 7, 7, 'Here is my Assignment Or Work ', '94ada39d11070b05b0f13556fda01bff.pdf', '2025-07-04 17:18:49', '8', '2025-07-04 17:20:24'),
(5, 8, 7, 'here is my assignment ', '78b35047af35bc59b07f210a0f17b8e4.pdf', '2025-07-04 17:38:43', '9', '2025-07-04 17:39:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblclass`
--
ALTER TABLE `tblclass`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblhomework`
--
ALTER TABLE `tblhomework`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblnotice`
--
ALTER TABLE `tblnotice`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblpage`
--
ALTER TABLE `tblpage`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblpublicnotice`
--
ALTER TABLE `tblpublicnotice`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblstudent`
--
ALTER TABLE `tblstudent`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tbluploadedhomeworks`
--
ALTER TABLE `tbluploadedhomeworks`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblclass`
--
ALTER TABLE `tblclass`
  MODIFY `ID` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tblhomework`
--
ALTER TABLE `tblhomework`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tblnotice`
--
ALTER TABLE `tblnotice`
  MODIFY `ID` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tblpage`
--
ALTER TABLE `tblpage`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblpublicnotice`
--
ALTER TABLE `tblpublicnotice`
  MODIFY `ID` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblstudent`
--
ALTER TABLE `tblstudent`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `tbluploadedhomeworks`
--
ALTER TABLE `tbluploadedhomeworks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
