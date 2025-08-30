-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 27, 2024 at 11:11 AM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 7.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `discuss_forum`
--

-- --------------------------------------------------------

--
-- Table structure for table `add_notes`
--

CREATE TABLE `add_notes` (
  `id` int(11) NOT NULL,
  `title` varchar(50) NOT NULL,
  `sub_name` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `file` varchar(500) NOT NULL,
  `descr` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `add_notes`
--

INSERT INTO `add_notes` (`id`, `title`, `sub_name`, `date`, `file`, `descr`) VALUES
(1, 'A', 'CPP', '2023-12-20', 'notes/final report phase 2 virtual lab (1) (1).pdf', 'Abcd');

-- --------------------------------------------------------

--
-- Table structure for table `admin_register`
--

CREATE TABLE `admin_register` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `address` varchar(500) NOT NULL,
  `contact` bigint(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admin_register`
--

INSERT INTO `admin_register` (`id`, `name`, `address`, `contact`, `email`, `password`) VALUES
(1, 'Admin', 'Gadhinglaj', 8956231245, 'admin@gmail.com', '123456');

-- --------------------------------------------------------

--
-- Table structure for table `career`
--

CREATE TABLE `career` (
  `id` int(11) NOT NULL,
  `title` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `time` varchar(50) NOT NULL,
  `webname` varchar(50) NOT NULL,
  `link` varchar(500) NOT NULL,
  `image` varchar(500) NOT NULL,
  `class` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `complier_table`
--

CREATE TABLE `complier_table` (
  `id` int(11) NOT NULL,
  `complier_name` varchar(100) NOT NULL,
  `link` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `complier_table`
--

INSERT INTO `complier_table` (`id`, `complier_name`, `link`) VALUES
(1, 'C', 'https://www.programiz.com/c-programming/online-compiler/'),
(2, 'CPP', 'https://www.programiz.com/cpp-programming/online-compiler/'),
(3, 'Java', 'https://www.programiz.com/java-programming/online-compiler/'),
(4, 'Php', 'https://www.programiz.com/php/online-compiler/');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `contact` bigint(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `message` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `contact`, `email`, `message`) VALUES
(1, 'Amit Patil', 8956231245, 'amit@gmail.com', 'hello');

-- --------------------------------------------------------

--
-- Table structure for table `job`
--

CREATE TABLE `job` (
  `id` int(11) NOT NULL,
  `jobtitle` varchar(100) NOT NULL,
  `jname` varchar(100) NOT NULL,
  `education` varchar(100) NOT NULL,
  `Img` varchar(500) NOT NULL,
  `Date` date NOT NULL,
  `Time` varchar(50) NOT NULL,
  `place` varchar(500) NOT NULL,
  `link` varchar(500) NOT NULL,
  `sal` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `job`
--

INSERT INTO `job` (`id`, `jobtitle`, `jname`, `education`, `Img`, `Date`, `Time`, `place`, `link`, `sal`) VALUES
(1, 'A', 'Sumit Patil', 'A', 'Images/IMG_20230801_142958 - Copy.jpg', '2023-12-01', '15:15', 'A', 'https://www.programiz.com/c-programming/online-compiler/', 2),
(2, 'Devloper', 'Infosys', 'Bsc', 'Images/infoyss.png', '2023-12-17', '17:44', 'Pune', 'https://codeexpert.co.in/', 20000);

-- --------------------------------------------------------

--
-- Table structure for table `language`
--

CREATE TABLE `language` (
  `id` int(11) NOT NULL,
  `language` varchar(100) NOT NULL,
  `description` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `language`
--

INSERT INTO `language` (`id`, `language`, `description`) VALUES
(1, 'C', 'C Language'),
(2, 'CPP', 'Cpp Language'),
(3, 'Java', 'Java language'),
(4, 'C', 'C'),
(5, 'Php', 'php');

-- --------------------------------------------------------

--
-- Table structure for table `like_table`
--

CREATE TABLE `like_table` (
  `id` int(11) NOT NULL,
  `q_no` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `like_count` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `like_table`
--

INSERT INTO `like_table` (`id`, `q_no`, `u_id`, `like_count`) VALUES
(1, 1, 1, 1),
(2, 1, 2, 1),
(3, 2, 2, 1),
(4, 4, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `post_answers`
--

CREATE TABLE `post_answers` (
  `id` int(11) NOT NULL,
  `q_id` int(11) NOT NULL,
  `answer_code` varchar(500) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `description` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `post_answers`
--

INSERT INTO `post_answers` (`id`, `q_id`, `answer_code`, `user_name`, `description`) VALUES
(1, 1, '#include <stdio.h>\r\n\r\nint main() {\r\n    // Write C code here\r\n    printf(\"Hello world\");\r\n    \r\n    return 0;\r\n}', 'sager patil', 'Error slove'),
(2, 2, 'class HelloWorld {\r\n    public static void main(String[] args) {\r\n        System.out.println(\"Hello, World!\"); \r\n    }\r\n}', 'sager patil', 'Error slove'),
(3, 4, 'System.out.println(\"Hello\");', 'Amit Patil', 'semiline mistek');

-- --------------------------------------------------------

--
-- Table structure for table `qusetions`
--

CREATE TABLE `qusetions` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `language` varchar(100) NOT NULL,
  `qustion` varchar(500) NOT NULL,
  `code` varchar(500) NOT NULL,
  `description` varchar(500) NOT NULL,
  `uid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `qusetions`
--

INSERT INTO `qusetions` (`id`, `title`, `language`, `qustion`, `code`, `description`, `uid`) VALUES
(1, 'C Program', 'C', 'Hello ', '#include <stdio.h>int main() {    // Write C code here    printf(', 'Error in code', 1),
(2, 'Java', 'Java', 'Hello print in java error', 'class HelloWorld {\r\n    public static void main(String[] args) {\r\n        System.out.println(\"Hello, World!\"); \r\n    }\r\n}', 'Error in progam', 2),
(3, 'AA', 'Java', 'Hello c print error', 'A', 'A', 1),
(4, 'Error in java code', 'Java', 'Hello world program error', 'System.out.println(\"Hello\")', 'hello world error', 1);

-- --------------------------------------------------------

--
-- Table structure for table `reply`
--

CREATE TABLE `reply` (
  `id` int(11) NOT NULL,
  `aid` int(11) NOT NULL,
  `qid` int(11) NOT NULL,
  `reply` varchar(500) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `reply`
--

INSERT INTO `reply` (`id`, `aid`, `qid`, `reply`, `name`) VALUES
(1, 2, 2, 'Thank you', 'Amit Patil'),
(2, 1, 1, 'Thank you', 'Amit Patil'),
(3, 3, 4, 'Abcd', 'Amit Patil');

-- --------------------------------------------------------

--
-- Table structure for table `user_register`
--

CREATE TABLE `user_register` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `address` varchar(500) NOT NULL,
  `contact` bigint(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `user_register`
--

INSERT INTO `user_register` (`id`, `name`, `address`, `contact`, `email`, `password`) VALUES
(1, 'Amit Patil', 'Gadhinglaj', 8956231245, 'amit@gmail.com', '123456'),
(2, 'sager patil', 'Gadhinglaj', 7898654585, 'sager@gmail.com', '123');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `add_notes`
--
ALTER TABLE `add_notes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_register`
--
ALTER TABLE `admin_register`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `career`
--
ALTER TABLE `career`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `complier_table`
--
ALTER TABLE `complier_table`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job`
--
ALTER TABLE `job`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `language`
--
ALTER TABLE `language`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `like_table`
--
ALTER TABLE `like_table`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `post_answers`
--
ALTER TABLE `post_answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `qusetions`
--
ALTER TABLE `qusetions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reply`
--
ALTER TABLE `reply`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_register`
--
ALTER TABLE `user_register`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `add_notes`
--
ALTER TABLE `add_notes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_register`
--
ALTER TABLE `admin_register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `career`
--
ALTER TABLE `career`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `complier_table`
--
ALTER TABLE `complier_table`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `job`
--
ALTER TABLE `job`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `language`
--
ALTER TABLE `language`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `like_table`
--
ALTER TABLE `like_table`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `post_answers`
--
ALTER TABLE `post_answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `qusetions`
--
ALTER TABLE `qusetions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `reply`
--
ALTER TABLE `reply`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_register`
--
ALTER TABLE `user_register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
