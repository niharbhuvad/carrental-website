-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 21, 2026 at 03:11 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `carrental`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `UserName` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `updationDate` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `UserName`, `Password`, `updationDate`) VALUES
(1, 'admin', '5c428d8875d2948607f3e3fe134d71b4', '2017-06-18 12:22:38');

-- --------------------------------------------------------

--
-- Table structure for table `tblbooking`
--

CREATE TABLE `tblbooking` (
  `id` int(11) NOT NULL,
  `userEmail` varchar(100) DEFAULT NULL,
  `VehicleId` int(11) DEFAULT NULL,
  `FromDate` varchar(20) DEFAULT NULL,
  `ToDate` varchar(20) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `Status` int(11) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblbooking`
--

INSERT INTO `tblbooking` (`id`, `userEmail`, `VehicleId`, `FromDate`, `ToDate`, `message`, `Status`, `PostingDate`) VALUES
(5, 'nihar9@gmail.com', 6, '21/02/2026', '23/02/2026', 'vsdv', 0, '2026-02-21 12:42:58'),
(6, 'nihar9@gmail.com', 8, '23/02/2026', '24/02/2026', 'csass', 1, '2026-02-21 13:30:50'),
(7, 'nihar9@gmail.com', 8, '26/02/2026', '27/02/2026', 'sdvsd', 0, '2026-02-21 13:33:26');

-- --------------------------------------------------------

--
-- Table structure for table `tblbrands`
--

CREATE TABLE `tblbrands` (
  `id` int(11) NOT NULL,
  `BrandName` varchar(120) NOT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblbrands`
--

INSERT INTO `tblbrands` (`id`, `BrandName`, `CreationDate`, `UpdationDate`) VALUES
(1, 'Maruti', '2017-06-18 16:24:34', '2017-06-19 06:42:23'),
(2, 'BMW', '2017-06-18 16:24:50', NULL),
(3, 'Audi', '2017-06-18 16:25:03', NULL),
(4, 'Nissan', '2017-06-18 16:25:13', NULL),
(5, 'Toyota', '2017-06-18 16:25:24', NULL),
(7, 'Marutiu', '2017-06-19 06:22:13', NULL),
(8, 'Suzuki', '2026-02-21 11:31:07', NULL),
(9, 'Hyundai', '2026-02-21 12:06:38', NULL),
(10, 'Tata', '2026-02-21 12:14:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblcontactusinfo`
--

CREATE TABLE `tblcontactusinfo` (
  `id` int(11) NOT NULL,
  `Address` tinytext DEFAULT NULL,
  `EmailId` varchar(255) DEFAULT NULL,
  `ContactNo` char(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblcontactusinfo`
--

INSERT INTO `tblcontactusinfo` (`id`, `Address`, `EmailId`, `ContactNo`) VALUES
(1, 'Pune, Chinchwad																								', 'admin@gmail.com', '8585233222');

-- --------------------------------------------------------

--
-- Table structure for table `tblcontactusquery`
--

CREATE TABLE `tblcontactusquery` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `EmailId` varchar(120) DEFAULT NULL,
  `ContactNumber` char(11) DEFAULT NULL,
  `Message` longtext DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblcontactusquery`
--

INSERT INTO `tblcontactusquery` (`id`, `name`, `EmailId`, `ContactNumber`, `Message`, `PostingDate`, `status`) VALUES
(2, 'Nihar Bhuvad', 'nihar9@gmail.com', '521524602', 'Rented the Swift for a weekend trip in Mumbai. The car was extremely fuel-efficient and very easy to park in tight spots. The pickup process was smooth. Highly recommended for city travel!', '2026-02-21 12:56:05', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblpages`
--

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL,
  `PageName` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT '',
  `detail` longtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblpages`
--

INSERT INTO `tblpages` (`id`, `PageName`, `type`, `detail`) VALUES
(1, 'Terms and Conditions', 'terms', '										<div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_i|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_i\" data-hveid=\"CAEIBBAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_j\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">TERMS AND CONDITIONS</span><span jsuid=\"ZlWfDd_k\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;ZlWfDd_k|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"ZlWfDd_l,ZlWfDd_m\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=ZlWfDd_k/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"ZlWfDd_m\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"9bf6befb-c841-48f9-81f7-abad970319b3\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;ZlWfDd_k|S9kKve;mouseenter:&amp;ZlWfDd_k|sbHm2b;mouseleave:&amp;ZlWfDd_k|Tx5Rb\" data-wiz-attrbind=\"disabled=ZlWfDd_k/C5gNJc;aria-label=ZlWfDd_k/bOjMyf;class=ZlWfDd_k/UpSNec\" data-ved=\"2ahUKEwjikL6C3eqSAxU5XWwGHYIFMygQye0OegYIAQgEEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_n|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_n\" data-hveid=\"CAEIBRAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_o\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">1. Rental Agreement</span><br jscontroller=\"Gy8rfb\" jsuid=\"ZlWfDd_p\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">By booking a vehicle with [Your Brand Name], you agree to follow all the rules and regulations mentioned in this document. The rental contract begins when you pick up the keys and ends when the vehicle is returned and inspected.<span jsuid=\"ZlWfDd_q\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;ZlWfDd_q|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"ZlWfDd_r,ZlWfDd_s\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=ZlWfDd_q/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"ZlWfDd_s\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"e66b91dc-e1d8-434b-a658-cb67497d4549\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;ZlWfDd_q|S9kKve;mouseenter:&amp;ZlWfDd_q|sbHm2b;mouseleave:&amp;ZlWfDd_q|Tx5Rb\" data-wiz-attrbind=\"disabled=ZlWfDd_q/C5gNJc;aria-label=ZlWfDd_q/bOjMyf;class=ZlWfDd_q/UpSNec\" data-ved=\"2ahUKEwjikL6C3eqSAxU5XWwGHYIFMygQye0OegYIAQgFEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_t|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_t\" data-hveid=\"CAEIBhAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_u\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">2. Driver Requirements</span><br jscontroller=\"Gy8rfb\" jsuid=\"ZlWfDd_v\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">The primary driver must be at least 21 years old and possess a valid, original Driver’s License. Renters under the age of 25 may be required to pay an additional \"Young Driver\" insurance surcharge.<span jsuid=\"ZlWfDd_w\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;ZlWfDd_w|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"ZlWfDd_x,ZlWfDd_y\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=ZlWfDd_w/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"ZlWfDd_y\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"9d54811a-af31-4074-91a7-18d23017cc8f\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;ZlWfDd_w|S9kKve;mouseenter:&amp;ZlWfDd_w|sbHm2b;mouseleave:&amp;ZlWfDd_w|Tx5Rb\" data-wiz-attrbind=\"disabled=ZlWfDd_w/C5gNJc;aria-label=ZlWfDd_w/bOjMyf;class=ZlWfDd_w/UpSNec\" data-ved=\"2ahUKEwjikL6C3eqSAxU5XWwGHYIFMygQye0OegYIAQgGEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_z|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_z\" data-hveid=\"CAEIBxAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_10\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">3. Payment and Security Deposit</span><br jscontroller=\"Gy8rfb\" jsuid=\"ZlWfDd_11\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">A security deposit is required for all rentals. This amount is blocked on your credit card and will be released within 7-10 business days after the car is returned in its original condition.<span jsuid=\"ZlWfDd_12\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;ZlWfDd_12|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"ZlWfDd_13,ZlWfDd_14\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=ZlWfDd_12/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"ZlWfDd_14\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"66edae36-8793-4bbf-aa52-7b2997019eb1\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;ZlWfDd_12|S9kKve;mouseenter:&amp;ZlWfDd_12|sbHm2b;mouseleave:&amp;ZlWfDd_12|Tx5Rb\" data-wiz-attrbind=\"disabled=ZlWfDd_12/C5gNJc;aria-label=ZlWfDd_12/bOjMyf;class=ZlWfDd_12/UpSNec\" data-ved=\"2ahUKEwjikL6C3eqSAxU5XWwGHYIFMygQye0OegYIAQgHEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_15|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_15\" data-hveid=\"CAEICBAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_16\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">4. Fuel Policy</span><br jscontroller=\"Gy8rfb\" jsuid=\"ZlWfDd_17\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">All vehicles are provided with a full tank of fuel. The renter must return the vehicle with a full tank. If the car is returned with less fuel, a refueling service charge plus the cost of fuel will be applied.<span jsuid=\"ZlWfDd_18\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;ZlWfDd_18|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"ZlWfDd_19,ZlWfDd_1a\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=ZlWfDd_18/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"ZlWfDd_1a\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"9637b2af-b9eb-4904-bb09-e7f67835fd17\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;ZlWfDd_18|S9kKve;mouseenter:&amp;ZlWfDd_18|sbHm2b;mouseleave:&amp;ZlWfDd_18|Tx5Rb\" data-wiz-attrbind=\"disabled=ZlWfDd_18/C5gNJc;aria-label=ZlWfDd_18/bOjMyf;class=ZlWfDd_18/UpSNec\" data-ved=\"2ahUKEwjikL6C3eqSAxU5XWwGHYIFMygQye0OegYIAQgIEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_1b|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_1b\" data-hveid=\"CAEICRAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_1c\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">5. Vehicle Usage</span><br jscontroller=\"Gy8rfb\" jsuid=\"ZlWfDd_1d\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">The rental car must only be driven on paved roads. Off-roading, racing, or using the vehicle for commercial delivery or towing is strictly prohibited and will void your insurance.<span jsuid=\"ZlWfDd_1e\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;ZlWfDd_1e|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"ZlWfDd_1f,ZlWfDd_1g\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=ZlWfDd_1e/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"ZlWfDd_1g\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"bf7a6638-1d6a-4dcb-a99c-30fd255414b3\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;ZlWfDd_1e|S9kKve;mouseenter:&amp;ZlWfDd_1e|sbHm2b;mouseleave:&amp;ZlWfDd_1e|Tx5Rb\" data-wiz-attrbind=\"disabled=ZlWfDd_1e/C5gNJc;aria-label=ZlWfDd_1e/bOjMyf;class=ZlWfDd_1e/UpSNec\" data-ved=\"2ahUKEwjikL6C3eqSAxU5XWwGHYIFMygQye0OegYIAQgJEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_1h|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_1h\" data-hveid=\"CAEIChAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_1i\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">6. Damage and Accidents</span><br jscontroller=\"Gy8rfb\" jsuid=\"ZlWfDd_1j\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">In case of an accident or mechanical breakdown, the renter must notify [Your Brand Name] immediately. Do not attempt to repair the vehicle yourself or through an unauthorized mechanic.<span jsuid=\"ZlWfDd_1k\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;ZlWfDd_1k|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"ZlWfDd_1l,ZlWfDd_1m\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=ZlWfDd_1k/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"ZlWfDd_1m\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"e5cd73a4-341f-4fe0-9c40-aa284b744e5a\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;ZlWfDd_1k|S9kKve;mouseenter:&amp;ZlWfDd_1k|sbHm2b;mouseleave:&amp;ZlWfDd_1k|Tx5Rb\" data-wiz-attrbind=\"disabled=ZlWfDd_1k/C5gNJc;aria-label=ZlWfDd_1k/bOjMyf;class=ZlWfDd_1k/UpSNec\" data-ved=\"2ahUKEwjikL6C3eqSAxU5XWwGHYIFMygQye0OegYIAQgKEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_1n|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_1n\" data-hveid=\"CAEICxAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_1o\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">7. Late Returns</span><br jscontroller=\"Gy8rfb\" jsuid=\"ZlWfDd_1p\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">A grace period of 59 minutes is allowed for returns. Beyond this, a full extra day’s rental fee will be charged to the customer’s account.<span jsuid=\"ZlWfDd_1q\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;ZlWfDd_1q|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"ZlWfDd_1r,ZlWfDd_1s\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=ZlWfDd_1q/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"ZlWfDd_1s\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"3af2bf2c-1bb4-43df-92a4-cab4b74ff611\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;ZlWfDd_1q|S9kKve;mouseenter:&amp;ZlWfDd_1q|sbHm2b;mouseleave:&amp;ZlWfDd_1q|Tx5Rb\" data-wiz-attrbind=\"disabled=ZlWfDd_1q/C5gNJc;aria-label=ZlWfDd_1q/bOjMyf;class=ZlWfDd_1q/UpSNec\" data-ved=\"2ahUKEwjikL6C3eqSAxU5XWwGHYIFMygQye0OegYIAQgLEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_1t|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_1t\" data-hveid=\"CAEIDBAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_1u\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">8. Prohibited Items</span><br jscontroller=\"Gy8rfb\" jsuid=\"ZlWfDd_1v\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">Smoking and transporting pets (without a carrier) inside the vehicle are strictly prohibited. A professional cleaning fee will be charged if this rule is violated.<span jsuid=\"ZlWfDd_1w\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;ZlWfDd_1w|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"ZlWfDd_1x,ZlWfDd_1y\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=ZlWfDd_1w/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"ZlWfDd_1y\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"8b83d029-ba36-43a4-9d72-0be43a8cc913\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;ZlWfDd_1w|S9kKve;mouseenter:&amp;ZlWfDd_1w|sbHm2b;mouseleave:&amp;ZlWfDd_1w|Tx5Rb\" data-wiz-attrbind=\"disabled=ZlWfDd_1w/C5gNJc;aria-label=ZlWfDd_1w/bOjMyf;class=ZlWfDd_1w/UpSNec\" data-ved=\"2ahUKEwjikL6C3eqSAxU5XWwGHYIFMygQye0OegYIAQgMEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;ZlWfDd_1z|npT2md\" jscontroller=\"zcfIf\" jsuid=\"ZlWfDd_1z\" data-hveid=\"CAEIDRAA\" data-complete=\"true\" data-processed=\"true\" aria-owns=\"action-menu-parent-container\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"ZlWfDd_20\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">Last Updated:</span>&nbsp;February 2026</div>\r\n										'),
(2, 'Privacy Policy', 'privacy', '																																								<blockquote style=\"margin: 0 0 0 40px; border: none; padding: 0px;\"><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;dUwrwc_n|npT2md\" jscontroller=\"zcfIf\" jsuid=\"dUwrwc_n\" data-hveid=\"CAEIBRAA\" data-complete=\"true\" data-processed=\"true\" style=\"text-align: center; font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); background-color: rgb(16, 18, 24);\"><h5><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;yRo5Cf_i|npT2md\" jscontroller=\"zcfIf\" jsuid=\"yRo5Cf_i\" data-hveid=\"CAEIBBAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; text-align: start;\"><pre style=\"line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px;\"><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;yRo5Cf_i|npT2md\" jscontroller=\"zcfIf\" jsuid=\"yRo5Cf_i\" data-hveid=\"CAEIBBAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); white-space: normal; background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"yRo5Cf_j\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">PRIVACY POLICY</span><span jsuid=\"yRo5Cf_k\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;yRo5Cf_k|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"yRo5Cf_l,yRo5Cf_m\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=yRo5Cf_k/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"yRo5Cf_m\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"7ae2d981-25ec-4be8-81de-a3fb28e73006\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;yRo5Cf_k|S9kKve;mouseenter:&amp;yRo5Cf_k|sbHm2b;mouseleave:&amp;yRo5Cf_k|Tx5Rb\" data-wiz-attrbind=\"disabled=yRo5Cf_k/C5gNJc;aria-label=yRo5Cf_k/bOjMyf;class=yRo5Cf_k/UpSNec\" data-ved=\"2ahUKEwiMx5Xl3OqSAxU1XWwGHeA2E2EQye0OegYIAQgEEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;yRo5Cf_n|npT2md\" jscontroller=\"zcfIf\" jsuid=\"yRo5Cf_n\" data-hveid=\"CAEIBRAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); white-space: normal; background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"yRo5Cf_o\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">1. Our Commitment</span><br jscontroller=\"Gy8rfb\" jsuid=\"yRo5Cf_p\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">At [Your Brand Name], your privacy is our top priority. This policy explains how we collect, use, and protect your personal information when you use our car rental services.<span jsuid=\"yRo5Cf_q\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;yRo5Cf_q|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"yRo5Cf_r,yRo5Cf_s\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=yRo5Cf_q/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"yRo5Cf_s\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"14c0bd1e-f293-4b48-a905-b812cdbf5554\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;yRo5Cf_q|S9kKve;mouseenter:&amp;yRo5Cf_q|sbHm2b;mouseleave:&amp;yRo5Cf_q|Tx5Rb\" data-wiz-attrbind=\"disabled=yRo5Cf_q/C5gNJc;aria-label=yRo5Cf_q/bOjMyf;class=yRo5Cf_q/UpSNec\" data-ved=\"2ahUKEwiMx5Xl3OqSAxU1XWwGHeA2E2EQye0OegYIAQgFEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;yRo5Cf_t|npT2md\" jscontroller=\"zcfIf\" jsuid=\"yRo5Cf_t\" data-hveid=\"CAEIBhAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); white-space: normal; background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"yRo5Cf_u\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">2. Information We Collect</span><br jscontroller=\"Gy8rfb\" jsuid=\"yRo5Cf_v\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">We collect basic information such as your Name, Email Address, Phone Number, and Driver’s License details. This information is required to verify your identity and process your vehicle booking.<span jsuid=\"yRo5Cf_w\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;yRo5Cf_w|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"yRo5Cf_x,yRo5Cf_y\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=yRo5Cf_w/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"yRo5Cf_y\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"c181a3ed-c73a-4541-8498-bb4587cad321\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;yRo5Cf_w|S9kKve;mouseenter:&amp;yRo5Cf_w|sbHm2b;mouseleave:&amp;yRo5Cf_w|Tx5Rb\" data-wiz-attrbind=\"disabled=yRo5Cf_w/C5gNJc;aria-label=yRo5Cf_w/bOjMyf;class=yRo5Cf_w/UpSNec\" data-ved=\"2ahUKEwiMx5Xl3OqSAxU1XWwGHeA2E2EQye0OegYIAQgGEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;yRo5Cf_z|npT2md\" jscontroller=\"zcfIf\" jsuid=\"yRo5Cf_z\" data-hveid=\"CAEIBxAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); white-space: normal; background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"yRo5Cf_10\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">3. How We Use Your Data</span><br jscontroller=\"Gy8rfb\" jsuid=\"yRo5Cf_11\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">Your data is used strictly for managing your reservations, sending booking confirmations, and ensuring the safety of our vehicles. We do not sell your personal information to third parties.<span jsuid=\"yRo5Cf_12\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;yRo5Cf_12|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"yRo5Cf_13,yRo5Cf_14\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=yRo5Cf_12/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"yRo5Cf_14\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"e81e521a-966c-402a-ae78-66e4070ac8dd\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;yRo5Cf_12|S9kKve;mouseenter:&amp;yRo5Cf_12|sbHm2b;mouseleave:&amp;yRo5Cf_12|Tx5Rb\" data-wiz-attrbind=\"disabled=yRo5Cf_12/C5gNJc;aria-label=yRo5Cf_12/bOjMyf;class=yRo5Cf_12/UpSNec\" data-ved=\"2ahUKEwiMx5Xl3OqSAxU1XWwGHeA2E2EQye0OegYIAQgHEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;yRo5Cf_15|npT2md\" jscontroller=\"zcfIf\" jsuid=\"yRo5Cf_15\" data-hveid=\"CAEICBAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); white-space: normal; background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"yRo5Cf_16\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">4. Data Security</span><br jscontroller=\"Gy8rfb\" jsuid=\"yRo5Cf_17\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">We use secure database management systems to ensure that your personal details are protected from unauthorized access. Payment transactions are processed through encrypted secure gateways.<span jsuid=\"yRo5Cf_18\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;yRo5Cf_18|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"yRo5Cf_19,yRo5Cf_1a\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=yRo5Cf_18/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"yRo5Cf_1a\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"49ede13a-72e4-4b00-84aa-3a9f32f1d474\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;yRo5Cf_18|S9kKve;mouseenter:&amp;yRo5Cf_18|sbHm2b;mouseleave:&amp;yRo5Cf_18|Tx5Rb\" data-wiz-attrbind=\"disabled=yRo5Cf_18/C5gNJc;aria-label=yRo5Cf_18/bOjMyf;class=yRo5Cf_18/UpSNec\" data-ved=\"2ahUKEwiMx5Xl3OqSAxU1XWwGHeA2E2EQye0OegYIAQgIEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;yRo5Cf_1b|npT2md\" jscontroller=\"zcfIf\" jsuid=\"yRo5Cf_1b\" data-hveid=\"CAEICRAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); white-space: normal; background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"yRo5Cf_1c\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">5. Third-Party Sharing</span><br jscontroller=\"Gy8rfb\" jsuid=\"yRo5Cf_1d\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">We only share your information with trusted partners, such as insurance providers or government authorities, when it is legally required or necessary to fulfill your rental agreement.<span jsuid=\"yRo5Cf_1e\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;yRo5Cf_1e|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"yRo5Cf_1f,yRo5Cf_1g\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=yRo5Cf_1e/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"yRo5Cf_1g\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"6f419816-61f1-4cca-be32-41dd69fe6419\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;yRo5Cf_1e|S9kKve;mouseenter:&amp;yRo5Cf_1e|sbHm2b;mouseleave:&amp;yRo5Cf_1e|Tx5Rb\" data-wiz-attrbind=\"disabled=yRo5Cf_1e/C5gNJc;aria-label=yRo5Cf_1e/bOjMyf;class=yRo5Cf_1e/UpSNec\" data-ved=\"2ahUKEwiMx5Xl3OqSAxU1XWwGHeA2E2EQye0OegYIAQgJEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;yRo5Cf_1h|npT2md\" jscontroller=\"zcfIf\" jsuid=\"yRo5Cf_1h\" data-hveid=\"CAEIChAA\" data-complete=\"true\" data-processed=\"true\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); white-space: normal; background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"yRo5Cf_1i\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">6. Your Rights</span><br jscontroller=\"Gy8rfb\" jsuid=\"yRo5Cf_1j\" data-serialized-params=\"[]\" data-complete=\"true\" data-processed=\"true\">You have the right to request a copy of the data we hold about you or ask for its deletion at any time by contacting our support team.<span jsuid=\"yRo5Cf_1k\" class=\"txxDge notranslate\" jsaction=\"rcuQ6b:&amp;yRo5Cf_1k|npT2md\" jscontroller=\"udAs2b\" data-wiz-uids=\"yRo5Cf_1l,yRo5Cf_1m\" data-complete=\"true\" data-processed=\"true\" style=\"visibility: hidden;\"><span class=\"vKEkVd\" data-animation-atomic=\"\" data-wiz-attrbind=\"class=yRo5Cf_1k/TKHnVd\" data-sae=\"\" style=\"text-wrap-mode: nowrap; position: relative;\"><span aria-hidden=\"true\"></span><button jsuid=\"yRo5Cf_1m\" tabindex=\"0\" data-amic=\"true\" data-icl-uuid=\"b565c89c-87aa-4c0e-8782-e0615a8f38fc\" aria-label=\"View related links\" class=\"rBl3me\" jsaction=\"click:&amp;yRo5Cf_1k|S9kKve;mouseenter:&amp;yRo5Cf_1k|sbHm2b;mouseleave:&amp;yRo5Cf_1k|Tx5Rb\" data-wiz-attrbind=\"disabled=yRo5Cf_1k/C5gNJc;aria-label=yRo5Cf_1k/bOjMyf;class=yRo5Cf_1k/UpSNec\" data-ved=\"2ahUKEwiMx5Xl3OqSAxU1XWwGHeA2E2EQye0OegYIAQgKEAE\" style=\"margin-right: 6px; background-color: rgb(51, 52, 56); border-width: initial; border-style: none; border-color: initial; border-radius: 10px; height: 20px; padding: 0px; width: 20px; outline: 0px;\"><span class=\"wiMplc ofC0Ud\" style=\"color: rgb(173, 175, 184); display: inline-block; transform: rotate(135deg);\"><svg style=\"margin-top: 3px;\" fill=\"currentColor\" width=\"12px\" height=\"12px\" focusable=\"false\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\"><path d=\"M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H7c-2.76 0-5 2.24-5 5s2.24 5 5 5h4v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1zM8 13h8v-2H8v2zm9-6h-4v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1h-4V17h4c2.76 0 5-2.24 5-5s-2.24-5-5-5z\"></path></svg></span></button></span></span></div><div class=\"Y3BBE\" data-sfc-cp=\"\" jsaction=\"rcuQ6b:&amp;yRo5Cf_1n|npT2md\" jscontroller=\"zcfIf\" jsuid=\"yRo5Cf_1n\" data-hveid=\"CAEICxAA\" data-complete=\"true\" data-processed=\"true\" aria-owns=\"action-menu-parent-container\" style=\"font-family: &quot;Google Sans&quot;, Arial, sans-serif; font-size: 16px; line-height: 24px; overflow-wrap: break-word; margin-block: 12px 16px; color: rgb(230, 232, 240); white-space: normal; background-color: rgb(16, 18, 24);\"><span class=\"Yjhzub\" jscontroller=\"zYmgkd\" jsuid=\"yRo5Cf_1o\" data-complete=\"true\" data-processed=\"true\" style=\"font-weight: 700;\">Last Updated:</span>&nbsp;February 2026</div></pre></div></h5></div></blockquote>\r\n										\r\n										\r\n										\r\n										'),
(3, 'About Us ', 'aboutus', '<span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; text-align: justify;\">Welcome to Car Rental, where we redefine the journey, not just the destination. Founded with a vision to make premium mobility accessible to everyone, we have grown from a local startup into a leading car rental platform trusted by thousands of travelers.\r\nOur Mission\r\nOur mission is simple: To provide a seamless, transparent, and high-quality car rental experience. Whether you’re a business professional needing a sleek sedan, a family heading on a road trip, or an adventurer seeking rugged terrains, we ensure you have the perfect keys in your hand.\r\nWhy Choose Us?\r\nDiverse Fleet: From eco-friendly hatchbacks to high-performance luxury SUVs, our fleet is curated to meet every need and budget.\r\nSafety First: Every vehicle in our inventory undergoes a rigorous 50-point safety inspection before every rental.\r\nTransparent Pricing: What you see is what you pay. No hidden fees, no last-minute \"insurance surprises.\"\r\n24/7 Support: Our dedicated customer assistance team is available around the clock to ensure your journey stays on track.</span>'),
(11, 'FAQs', 'faqs', '<div style=\"font-family: \'Open Sans\', Arial, sans-serif; font-size: 14px; line-height: 1.6; text-align: justify; color: #000;\">\r\n\r\n  <p><strong>1. What documents do I need to rent a car?</strong><br>\r\n  To pick up your vehicle, you must present a valid Driver’s License, a government-issued ID or Passport, and a Credit Card in the primary driver\'s name for the security deposit.</p>\r\n\r\n  <p><strong>2. Is there a minimum age requirement?</strong><br>\r\n  Yes, the standard minimum age is 21 years. Renters under 25 may be subject to a \"Young Driver Surcharge\" and may be restricted from renting luxury or performance categories like the BMW M5-R.</p>\r\n\r\n  <p><strong>3. How does the fuel policy work?</strong><br>\r\n  We follow a Full-to-Full policy. Your car will be delivered with a full tank, and we ask that you return it the same way. If the tank is not full upon return, a refueling service fee will be applied.</p>\r\n\r\n  <p><strong>4. Can I modify or cancel my booking?</strong><br>\r\n  Absolutely. You can manage your reservation through our Booking Portal. Cancellations made 48 hours before the pickup time are eligible for a full refund.</p>\r\n\r\n  <p><strong>5. What happens if the car breaks down?</strong><br>\r\n  Every rental includes 24/7 Roadside Assistance. In the rare event of a mechanical failure, simply call the emergency number provided in your Rental Agreement, and we will provide a replacement vehicle.</p>\r\n\r\n  <p><strong>6. Is insurance included in the price?</strong><br>\r\n  Our base rates include Third-Party Liability. However, we highly recommend adding a Collision Damage Waiver (CDW) to reduce your financial responsibility in case of an accident.</p>\r\n\r\n</div>\r\n');

-- --------------------------------------------------------

--
-- Table structure for table `tblsubscribers`
--

CREATE TABLE `tblsubscribers` (
  `id` int(11) NOT NULL,
  `SubscriberEmail` varchar(120) DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblsubscribers`
--

INSERT INTO `tblsubscribers` (`id`, `SubscriberEmail`, `PostingDate`) VALUES
(1, 'anuj.lpu1@gmail.com', '2017-06-22 16:35:32'),
(4, 'nihar9@gmail.com', '2026-02-21 12:48:11');

-- --------------------------------------------------------

--
-- Table structure for table `tbltestimonial`
--

CREATE TABLE `tbltestimonial` (
  `id` int(11) NOT NULL,
  `UserEmail` varchar(100) NOT NULL,
  `Testimonial` mediumtext NOT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbltestimonial`
--

INSERT INTO `tbltestimonial` (`id`, `UserEmail`, `Testimonial`, `PostingDate`, `status`) VALUES
(3, 'nihar9@gmail.com', 'Great Service', '2026-02-21 10:23:55', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblusers`
--

CREATE TABLE `tblusers` (
  `id` int(11) NOT NULL,
  `FullName` varchar(120) DEFAULT NULL,
  `EmailId` varchar(100) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `ContactNo` char(11) DEFAULT NULL,
  `dob` varchar(100) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `City` varchar(100) DEFAULT NULL,
  `Country` varchar(100) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblusers`
--

INSERT INTO `tblusers` (`id`, `FullName`, `EmailId`, `Password`, `ContactNo`, `dob`, `Address`, `City`, `Country`, `RegDate`, `UpdationDate`) VALUES
(2, 'AK', 'anuj@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '8285703354', NULL, NULL, NULL, NULL, '2017-06-17 20:00:49', '2017-06-26 21:03:09'),
(3, 'Mark K', 'webhostingamigo@gmail.com', 'f09df7868d52e12bba658982dbd79821', '09999857868', '03/02/1990', 'PKL', 'PKL', 'PKL', '2017-06-17 20:01:43', '2017-06-17 21:07:41'),
(5, 'Nihar', 'nihar9@gmail.com', '5c428d8875d2948607f3e3fe134d71b4', '123456789', NULL, NULL, NULL, NULL, '2026-02-21 10:22:27', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblvehicles`
--

CREATE TABLE `tblvehicles` (
  `id` int(11) NOT NULL,
  `VehiclesTitle` varchar(150) DEFAULT NULL,
  `VehiclesBrand` int(11) DEFAULT NULL,
  `VehiclesOverview` longtext DEFAULT NULL,
  `PricePerDay` int(11) DEFAULT NULL,
  `FuelType` varchar(100) DEFAULT NULL,
  `ModelYear` int(6) DEFAULT NULL,
  `SeatingCapacity` int(11) DEFAULT NULL,
  `Vimage1` varchar(120) DEFAULT NULL,
  `Vimage2` varchar(120) DEFAULT NULL,
  `Vimage3` varchar(120) DEFAULT NULL,
  `Vimage4` varchar(120) DEFAULT NULL,
  `Vimage5` varchar(120) DEFAULT NULL,
  `AirConditioner` int(11) DEFAULT NULL,
  `PowerDoorLocks` int(11) DEFAULT NULL,
  `AntiLockBrakingSystem` int(11) DEFAULT NULL,
  `BrakeAssist` int(11) DEFAULT NULL,
  `PowerSteering` int(11) DEFAULT NULL,
  `DriverAirbag` int(11) DEFAULT NULL,
  `PassengerAirbag` int(11) DEFAULT NULL,
  `PowerWindows` int(11) DEFAULT NULL,
  `CDPlayer` int(11) DEFAULT NULL,
  `CentralLocking` int(11) DEFAULT NULL,
  `CrashSensor` int(11) DEFAULT NULL,
  `LeatherSeats` int(11) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblvehicles`
--

INSERT INTO `tblvehicles` (`id`, `VehiclesTitle`, `VehiclesBrand`, `VehiclesOverview`, `PricePerDay`, `FuelType`, `ModelYear`, `SeatingCapacity`, `Vimage1`, `Vimage2`, `Vimage3`, `Vimage4`, `Vimage5`, `AirConditioner`, `PowerDoorLocks`, `AntiLockBrakingSystem`, `BrakeAssist`, `PowerSteering`, `DriverAirbag`, `PassengerAirbag`, `PowerWindows`, `CDPlayer`, `CentralLocking`, `CrashSensor`, `LeatherSeats`, `RegDate`, `UpdationDate`) VALUES
(5, 'BMW M5R', 5, 'Engine: 4.4L V8 Twin-Turbo\r\nCapacity: 4 Seats + 2 bags\r\nBest For: Special occasions, weddings, or VIP transfers\r\nKey Feature:', 345345, 'Petrol', 3453, 7, 'car_755x430.png', NULL, NULL, NULL, NULL, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2017-06-20 17:57:09', '2026-02-21 10:33:01'),
(6, 'Maruti Suzuki Swift', 8, '<p>The <strong>Maruti Suzuki Swift</strong> is India\'s favorite hatchback for city driving. It offers a smooth gear shift and excellent fuel economy, making it the perfect budget-friendly choice for urban explorers.</p>\r\n', 2356, 'Petrol', 2020, 5, 'suzuki1.jpeg', 'suzuki2.png', 'suzuki3.png', 'suzuki4.jpg', 'suzuki5.jpg', 1, 1, 1, 1, 1, 1, 1, NULL, 1, 1, 1, NULL, '2026-02-21 11:53:11', NULL),
(7, 'Hyundai Verna', 9, 'Experience luxury with the Hyundai Verna. Featuring a futuristic design, ventilated seats, and a powerful turbo engine, it is ideal for business trips and stylish highway cruising.\r\n', 4500, 'Diesel', 2021, 5, 'verna1.jpg', 'verna2.jpg', 'verna3.jpg', 'verna4.jpg', 'verna5.jpg', 1, NULL, 1, 1, 1, 1, 1, NULL, 1, 1, NULL, 1, '2026-02-21 12:12:10', NULL),
(8, 'Tata Nexon EV', 10, 'Go green with the Tata Nexon EV. This high-performance electric SUV provides a silent cabin, zero emissions, and a 5-star safety rating for a secure and sustainable journey.\r\n', 5200, 'Petrol', 2022, 5, 'nexon1.jpg', 'nexon2.jpg', 'nexon3.jpg', 'nexon4.jpg', 'nexon5.jpg', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, '2026-02-21 12:20:49', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbooking`
--
ALTER TABLE `tblbooking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbrands`
--
ALTER TABLE `tblbrands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcontactusinfo`
--
ALTER TABLE `tblcontactusinfo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcontactusquery`
--
ALTER TABLE `tblcontactusquery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblpages`
--
ALTER TABLE `tblpages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblsubscribers`
--
ALTER TABLE `tblsubscribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbltestimonial`
--
ALTER TABLE `tbltestimonial`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblusers`
--
ALTER TABLE `tblusers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblvehicles`
--
ALTER TABLE `tblvehicles`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbooking`
--
ALTER TABLE `tblbooking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tblbrands`
--
ALTER TABLE `tblbrands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tblcontactusinfo`
--
ALTER TABLE `tblcontactusinfo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblcontactusquery`
--
ALTER TABLE `tblcontactusquery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblpages`
--
ALTER TABLE `tblpages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tblsubscribers`
--
ALTER TABLE `tblsubscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbltestimonial`
--
ALTER TABLE `tbltestimonial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblusers`
--
ALTER TABLE `tblusers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tblvehicles`
--
ALTER TABLE `tblvehicles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
