-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 19, 2024 at 01:16 PM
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
-- Database: `university_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_table`
--

CREATE TABLE `admin_table` (
  `id` int(11) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_table`
--

INSERT INTO `admin_table` (`id`, `password`, `name`, `email`) VALUES
(1, '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'root', 'root@gmail.com'),
(2, '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'xyz', 'xyz@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `contact_form`
--

CREATE TABLE `contact_form` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `message` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `country`
--

CREATE TABLE `country` (
  `country_id` int(11) NOT NULL,
  `country_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `country`
--

INSERT INTO `country` (`country_id`, `country_name`) VALUES
(1, 'Australia'),
(2, 'Bangladesh'),
(3, 'India'),
(4, 'Canada'),
(5, 'Germany'),
(6, 'USA'),
(7, 'UK'),
(8, 'China'),
(9, 'Japan'),
(10, 'South Korea'),
(11, 'France'),
(12, 'Italy'),
(13, 'Spain'),
(14, 'Brazil'),
(15, 'Russia'),
(16, 'Mexico'),
(17, 'South Africa'),
(18, 'Netherlands'),
(19, 'Switzerland'),
(20, 'Sweden');

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

CREATE TABLE `programs` (
  `program_id` int(11) NOT NULL,
  `program_name` varchar(255) NOT NULL,
  `duration` varchar(50) DEFAULT NULL,
  `university_id` int(11) DEFAULT NULL,
  `prerequisites` text DEFAULT NULL,
  `tuition_fees` decimal(10,2) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `programs`
--

INSERT INTO `programs` (`program_id`, `program_name`, `duration`, `university_id`, `prerequisites`, `tuition_fees`, `description`) VALUES
(1, 'BSc in Physics', '4 years', 1, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Physics program offers students a comprehensive understanding of fundamental principles in physics and prepares them for various careers in research, academia, and industry.'),
(2, 'BSc in Literature', '4 years', 1, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Literature program provides students with a deep exploration of literary works from different periods and cultures, fostering critical thinking and analytical skills.'),
(3, 'BSc in Economics', '4 years', 1, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Economics program equips students with the tools and knowledge needed to analyze economic phenomena and make informed decisions in various contexts.'),
(4, 'BSc in Computer Science', '4 years', 2, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Computer Science program covers a wide range of topics including programming, algorithms, data structures, and software engineering, preparing students for careers in the tech industry.'),
(5, 'BSc in Business Administration', '4 years', 2, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Business Administration program provides students with a solid foundation in business principles and management practices, preparing them for leadership roles in various organizations.'),
(6, 'BSc in Medicine', '6 years', 2, 'High School Diploma, Entrance Exam Score, Pre-Medical Courses', 0.00, 'The BSc in Medicine program trains future physicians through a combination of theoretical knowledge, practical training, and clinical experience, preparing them for medical practice.'),
(7, 'BSc in Psychology', '4 years', 3, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Psychology program explores human behavior and mental processes, providing students with a comprehensive understanding of psychological theories and research methods.'),
(8, 'BSc in Law', '4 years', 3, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Law program prepares students for legal careers through the study of legal principles, case analysis, and practical skills development, with a focus on critical thinking and problem-solving.'),
(9, 'BSc in Architecture', '5 years', 3, 'High School Diploma, Entrance Exam Score, Portfolio Submission', 0.00, 'The BSc in Architecture program combines design studios, technical courses, and architectural history to train future architects capable of addressing complex societal and environmental challenges.'),
(10, 'BSc in Chemistry', '4 years', 4, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Chemistry program provides students with a strong foundation in chemical principles, laboratory techniques, and analytical skills, preparing them for careers in research, industry, and academia.'),
(11, 'BSc in Engineering', '4 years', 4, 'High School Diploma, Entrance Exam Score, Pre-Engineering Courses', 0.00, 'The BSc in Engineering program offers specialized tracks in various engineering disciplines, providing students with hands-on experience and technical expertise to address real-world challenges.'),
(12, 'BSc in Political Science', '4 years', 4, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Political Science program examines political systems, institutions, and processes from a global perspective, preparing students for careers in government, international organizations, and advocacy.'),
(13, 'BSc in Mathematics', '4 years', 5, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Mathematics program covers advanced mathematical concepts and techniques, fostering problem-solving skills and logical reasoning, with applications in various fields including science, finance, and technology.'),
(14, 'BSc in Physics', '4 years', 5, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in Physics program explores the fundamental principles of physics and their applications in diverse areas such as astronomy, materials science, and engineering, preparing students for careers in research and industry.'),
(15, 'BSc in History', '4 years', 5, 'High School Diploma, Entrance Exam Score', 0.00, 'The BSc in History program examines past events, societies, and cultures, providing students with critical thinking skills and historical perspectives essential for careers in education, research, and public service.'),
(16, 'BSc in Physics', '4 years', 1, 'High School Diploma, Entrance Exam Score', 8000.00, 'The BSc in Physics program offers students a comprehensive understanding of fundamental principles in physics and prepares them for various careers in research, academia, and industry.'),
(17, 'BSc in Literature', '4 years', 1, 'High School Diploma, Entrance Exam Score', 8000.00, 'The BSc in Literature program provides students with a deep exploration of literary works from different periods and cultures, fostering critical thinking and analytical skills.'),
(18, 'BSc in Economics', '4 years', 1, 'High School Diploma, Entrance Exam Score', 8000.00, 'The BSc in Economics program equips students with the tools and knowledge needed to analyze economic phenomena and make informed decisions in various contexts.'),
(19, 'BSc in Computer Science', '4 years', 2, 'High School Diploma, Entrance Exam Score', 7500.00, 'The BSc in Computer Science program covers a wide range of topics including programming, algorithms, data structures, and software engineering, preparing students for careers in the tech industry.'),
(20, 'BSc in Business Administration', '4 years', 2, 'High School Diploma, Entrance Exam Score', 7500.00, 'The BSc in Business Administration program provides students with a solid foundation in business principles and management practices, preparing them for leadership roles in various organizations.'),
(21, 'BSc in Medicine', '6 years', 2, 'High School Diploma, Entrance Exam Score, Pre-Medical Courses', 9000.00, 'The BSc in Medicine program trains future physicians through a combination of theoretical knowledge, practical training, and clinical experience, preparing them for medical practice.'),
(22, 'BSc in Psychology', '4 years', 3, 'High School Diploma, Entrance Exam Score', 6500.00, 'The BSc in Psychology program explores human behavior and mental processes, providing students with a comprehensive understanding of psychological theories and research methods.'),
(23, 'BSc in Law', '4 years', 3, 'High School Diploma, Entrance Exam Score', 6500.00, 'The BSc in Law program prepares students for legal careers through the study of legal principles, case analysis, and practical skills development, with a focus on critical thinking and problem-solving.'),
(24, 'BSc in Architecture', '5 years', 3, 'High School Diploma, Entrance Exam Score, Portfolio Submission', 7000.00, 'The BSc in Architecture program combines design studios, technical courses, and architectural history to train future architects capable of addressing complex societal and environmental challenges.'),
(25, 'BSc in Chemistry', '4 years', 4, 'High School Diploma, Entrance Exam Score', 5000.00, 'The BSc in Chemistry program provides students with a strong foundation in chemical principles, laboratory techniques, and analytical skills, preparing them for careers in research, industry, and academia.'),
(26, 'BSc in Engineering', '4 years', 4, 'High School Diploma, Entrance Exam Score, Pre-Engineering Courses', 5000.00, 'The BSc in Engineering program offers specialized tracks in various engineering disciplines, providing students with hands-on experience and technical expertise to address real-world challenges.'),
(27, 'BSc in Political Science', '4 years', 4, 'High School Diploma, Entrance Exam Score', 5000.00, 'The BSc in Political Science program examines political systems, institutions, and processes from a global perspective, preparing students for careers in government, international organizations, and advocacy.'),
(28, 'BSc in Mathematics', '4 years', 5, 'High School Diploma, Entrance Exam Score', 6200.00, 'The BSc in Mathematics program covers advanced mathematical concepts and techniques, fostering problem-solving skills and logical reasoning, with applications in various fields including science, finance, and technology.'),
(29, 'BSc in Physics', '4 years', 5, 'High School Diploma, Entrance Exam Score', 6200.00, 'The BSc in Physics program explores the fundamental principles of physics and their applications in diverse areas such as astronomy, materials science, and engineering, preparing students for careers in research and industry.'),
(30, 'BSc in History', '4 years', 5, 'High School Diploma, Entrance Exam Score', 6200.00, 'The BSc in History program examines past events, societies, and cultures, providing students with critical thinking skills and historical perspectives essential for careers in education, research, and public service.'),
(31, 'Bachelor of Arts in French', '4 years', 7, 'High School Diploma, Entrance Exam Score', 6000.00, 'The Bachelor of Arts in French program offers students a comprehensive study of the French language, literature, and culture, preparing them for careers in translation, education, or international relations.'),
(32, 'Bachelor of Science in Architecture', '5 years', 8, 'High School Diploma, Entrance Exam Score, Portfolio Submission', 8000.00, 'The Bachelor of Science in Architecture program combines theoretical knowledge with practical design skills, allowing students to create innovative and sustainable architectural solutions for the built environment.'),
(33, 'Bachelor of Business Administration', '4 years', 9, 'High School Diploma, Entrance Exam Score', 7000.00, 'The Bachelor of Business Administration program provides students with a solid foundation in business principles and management practices, with a focus on leadership, entrepreneurship, and global business strategies.'),
(34, 'Bachelor of Arts in Spanish', '4 years', 10, 'High School Diploma, Entrance Exam Score', 6000.00, 'The Bachelor of Arts in Spanish program immerses students in the Spanish language and Hispanic cultures, preparing them for careers in international business, diplomacy, or language education.'),
(35, 'Bachelor of Science in Engineering', '4 years', 11, 'High School Diploma, Entrance Exam Score, Pre-Engineering Courses', 7500.00, 'The Bachelor of Science in Engineering program offers concentrations in various engineering disciplines, providing students with hands-on experience and technical expertise to address complex engineering challenges.'),
(36, 'Bachelor of Medicine, Bachelor of Surgery (MBBS)', '6 years', 12, 'High School Diploma, Entrance Exam Score, Pre-Medical Courses', 10000.00, 'The Bachelor of Medicine, Bachelor of Surgery (MBBS) program trains future physicians through a rigorous curriculum combining theoretical knowledge, practical training, and clinical rotations.'),
(37, 'Bachelor of Arts in Psychology', '4 years', 13, 'High School Diploma, Entrance Exam Score', 6500.00, 'The Bachelor of Arts in Psychology program explores human behavior and mental processes, providing students with a solid foundation in psychological theory and research methods.'),
(38, 'Bachelor of Science in Computer Engineering', '4 years', 14, 'High School Diploma, Entrance Exam Score, Pre-Engineering Courses', 8000.00, 'The Bachelor of Science in Computer Engineering program combines hardware and software components, preparing students to design and develop computer systems and applications.'),
(39, 'Bachelor of Laws (LLB)', '4 years', 15, 'High School Diploma, Entrance Exam Score', 7000.00, 'The Bachelor of Laws (LLB) program offers a comprehensive study of legal principles, theories, and practices, preparing students for careers in law, government, or public policy.'),
(40, 'Bachelor of Arts in History', '4 years', 16, 'High School Diploma, Entrance Exam Score', 6000.00, 'The Bachelor of Arts in History program examines historical events, societies, and cultures from a global perspective, providing students with critical thinking and analytical skills essential for careers in research, education, or public service.');

-- --------------------------------------------------------

--
-- Table structure for table `recommendation`
--

CREATE TABLE `recommendation` (
  `recommendation_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `university_id` int(11) DEFAULT NULL,
  `score` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_table`
--

CREATE TABLE `student_table` (
  `id` int(11) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_table`
--

INSERT INTO `student_table` (`id`, `password`, `email`, `name`) VALUES
(1, '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'test@gmail.com', 'sohel'),
(2, '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'abc@h.com', 'abc');

-- --------------------------------------------------------

--
-- Table structure for table `university`
--

CREATE TABLE `university` (
  `university_id` int(11) NOT NULL,
  `uni_name` varchar(255) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `admission_criteria` text DEFAULT NULL,
  `scholarship` text DEFAULT NULL,
  `program_list` text DEFAULT NULL,
  `language` varchar(50) DEFAULT NULL,
  `application_time` varchar(100) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `contact_info` varchar(255) DEFAULT NULL,
  `country_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `university`
--

INSERT INTO `university` (`university_id`, `uni_name`, `location`, `requirements`, `admission_criteria`, `scholarship`, `program_list`, `language`, `application_time`, `website`, `contact_info`, `country_id`) VALUES
(1, 'University of Sydney', 'Sydney, Australia', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in English, BSc in Computer Science, BSc in Law', 'English', 'Year-round', 'https://www.sydney.edu.au/', '+61 2 9351 2222', 1),
(2, 'University of Dhaka', 'Dhaka, Bangladesh', 'None', 'GPA', 'Not Available', 'BSc in Computer Science, BSc in Electrical Engineering, BSc in Economics', 'Bengali', 'Varies by Program', 'https://www.du.ac.bd/', '+880-2-9661900', 2),
(3, 'Indian Institute of Technology Bombay', 'Mumbai, India', 'JEE Advanced', 'JEE Advanced Rank', 'Available', 'B.Tech in Computer Science, B.Tech in Mechanical Engineering, B.Tech in Electrical Engineering', 'English', 'Varies by Program', 'https://www.iitb.ac.in/', '+91 22 2572 2545', 3),
(4, 'University of Toronto', 'Toronto, Canada', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Computer Science, BSc in Mathematics, BSc in Economics', 'English', 'Year-round', 'https://www.utoronto.ca/', '+1 416-978-2011', 4),
(5, 'Technical University of Munich', 'Munich, Germany', 'TOEFL/IELTS', 'GPA', 'Available', 'BSc in Mechanical Engineering, BSc in Computer Science, BSc in Electrical Engineering', 'English, German', 'Year-round', 'https://www.tum.de/', '+49 89 289 01', 5),
(6, 'Stanford University', 'Stanford, USA', 'TOEFL/IELTS', 'GPA, SAT/ACT Score', 'Available', 'BSc in Biology, BSc in Computer Science, BSc in Psychology', 'English', 'Year-round', 'https://www.stanford.edu/', '+1 650-723-2300', 6),
(7, 'University of Oxford', 'Oxford, UK', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Chemistry, BSc in History, BSc in Economics', 'English', 'Year-round', 'https://www.ox.ac.uk/', '+44 1865 270000', 7),
(8, 'Peking University', 'Beijing, China', 'TOEFL/IELTS', 'GPA', 'Available', 'BSc in Physics, BSc in Computer Science, BSc in Business Administration', 'English, Mandarin', 'Year-round', 'https://www.pku.edu.cn/', '+86 10 6275 1230', 8),
(9, 'University of Tokyo', 'Tokyo, Japan', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Engineering, BSc in Mathematics, BSc in Medicine', 'Japanese, English', 'Year-round', 'https://www.u-tokyo.ac.jp/', '+81 3-5841-0555', 9),
(10, 'Seoul National University', 'Seoul, South Korea', 'TOEFL/IELTS', 'GPA', 'Available', 'BSc in Computer Science, BSc in Chemistry, BSc in Political Science', 'Korean, English', 'Year-round', 'https://www.snu.ac.kr/', '+82-2-880-5114', 10),
(11, 'University of Melbourne', 'Melbourne, Australia', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Psychology, BSc in Economics, BSc in Civil Engineering', 'English', 'Year-round', 'https://www.unimelb.edu.au/', '+61 3 9035 5511', 1),
(12, 'Bangladesh University of Engineering and Technology', 'Dhaka, Bangladesh', 'None', 'GPA, Admission Test Score', 'Not Available', 'BSc in Civil Engineering, BSc in Electrical and Electronic Engineering, BSc in Architecture', 'English', 'Varies by Program', 'https://www.buet.ac.bd/', '+880 2-55167100', 2),
(13, 'Indian Institute of Technology Delhi', 'New Delhi, India', 'JEE Advanced', 'JEE Advanced Rank', 'Available', 'B.Tech in Aerospace Engineering, B.Tech in Chemical Engineering, B.Tech in Biotechnology', 'English', 'Varies by Program', 'https://home.iitd.ac.in/', '+91 11 2659 7135', 3),
(14, 'McGill University', 'Montreal, Canada', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Chemistry, BSc in Computer Science, BSc in Economics', 'English, French', 'Year-round', 'https://www.mcgill.ca/', '+1 514-398-4455', 4),
(15, 'Heidelberg University', 'Heidelberg, Germany', 'TOEFL/IELTS', 'GPA', 'Available', 'BSc in Physics, BSc in Biology, BSc in Psychology', 'English, German', 'Year-round', 'https://www.uni-heidelberg.de/', '+49 6221 54-0', 5),
(16, 'Massachusetts Institute of Technology', 'Cambridge, USA', 'TOEFL/IELTS', 'GPA, SAT/ACT Score', 'Available', 'BSc in Aerospace Engineering, BSc in Electrical Engineering, BSc in Management', 'English', 'Year-round', 'https://www.mit.edu/', '+1 617-253-1000', 6),
(17, 'University of Cambridge', 'Cambridge, UK', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Mathematics, BSc in Physics, BSc in Engineering', 'English', 'Year-round', 'https://www.cam.ac.uk/', '+44 1223 337733', 7),
(18, 'Fudan University', 'Shanghai, China', 'TOEFL/IELTS', 'GPA', 'Available', 'BSc in Economics, BSc in International Relations, BSc in Data Science', 'English, Mandarin', 'Year-round', 'https://www.fudan.edu.cn/', '+86 21 3123 2573', 8),
(19, 'Kyoto University', 'Kyoto, Japan', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Environmental Engineering, BSc in Robotics, BSc in Medicine', 'Japanese, English', 'Year-round', 'https://www.kyoto-u.ac.jp/', '+81 75-753-7531', 9),
(20, 'Yonsei University', 'Seoul, South Korea', 'TOEFL/IELTS', 'GPA', 'Available', 'BSc in Business Administration, BSc in Computer Science, BSc in Biotechnology', 'Korean, English', 'Year-round', 'https://www.yonsei.ac.kr/', '+82-2-2123-5743', 10),
(21, 'Tsinghua University', 'Beijing, China', 'TOEFL/IELTS', 'GPA', 'Available', 'BSc in Computer Science, BSc in Civil Engineering, BSc in Economics', 'Chinese, English', 'Year-round', 'https://www.tsinghua.edu.cn/', '+86 10 6278 9681', 7),
(22, 'University of Tokyo', 'Tokyo, Japan', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Physics, BSc in Medicine, BSc in Engineering', 'Japanese, English', 'Year-round', 'https://www.u-tokyo.ac.jp/', '+81 3-5841-1323', 8),
(23, 'Seoul National University', 'Seoul, South Korea', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Business Administration, BSc in Computer Science, BSc in Chemical Engineering', 'Korean, English', 'Year-round', 'https://en.snu.ac.kr/', '+82 2-880-5114', 9),
(24, 'University of Sydney', 'Sydney, Australia', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Psychology, BSc in Nursing, BSc in Information Technology', 'English', 'Year-round', 'https://www.sydney.edu.au/', '+61 2 9351 2222', 1),
(25, 'University of Dhaka', 'Dhaka, Bangladesh', 'IELTS', 'GPA, Admission Test Score', 'Available', 'BSc in Computer Science, BSc in Economics, BSc in Biology', 'English', 'Year-round', 'https://www.du.ac.bd/', '+880 2-9661900', 2),
(26, 'Delhi University', 'Delhi, India', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Mathematics, BSc in History, BSc in Environmental Science', 'English, Hindi', 'Year-round', 'https://www.du.ac.in/', '+91 11 2700 6900', 3),
(27, 'University of Toronto', 'Toronto, Canada', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Computer Science, BSc in Mechanical Engineering, BSc in Political Science', 'English, French', 'Year-round', 'https://www.utoronto.ca/', '+1 416-978-2011', 4),
(28, 'University of Munich', 'Munich, Germany', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Physics, BSc in Chemistry, BSc in Architecture', 'German, English', 'Year-round', 'https://www.en.uni-muenchen.de/', '+49 89 2180 0', 5),
(29, 'University of California, Los Angeles (UCLA)', 'Los Angeles, USA', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Economics, BSc in Psychology, BSc in Electrical Engineering', 'English', 'Year-round', 'https://www.ucla.edu/', '+1 310-825-4321', 6),
(30, 'Sorbonne University', 'Paris, France', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Physics, BSc in Literature, BSc in Economics', 'French, English', 'Year-round', 'https://www.sorbonne-universite.fr/', '+33 1 44 27 44 27', 8),
(31, 'University of Milan', 'Milan, Italy', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Computer Science, BSc in Business Administration, BSc in Medicine', 'Italian, English', 'Year-round', 'https://www.unimi.it/', '+39 02 5032 5032', 9),
(32, 'University of Barcelona', 'Barcelona, Spain', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Psychology, BSc in Law, BSc in Architecture', 'Spanish, English', 'Year-round', 'https://www.ub.edu/web/ub/en/', '+34 934 02 20 00', 10),
(33, 'University of Sao Paulo', 'Sao Paulo, Brazil', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Chemistry, BSc in Engineering, BSc in Political Science', 'Portuguese, English', 'Year-round', 'https://www5.usp.br/', '+55 11 3091-4619', 12),
(34, 'Moscow State University', 'Moscow, Russia', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Mathematics, BSc in Physics, BSc in History', 'Russian, English', 'Year-round', 'https://www.msu.ru/en/', '+7 495 939-10-00', 13),
(35, 'National Autonomous University of Mexico (UNAM)', 'Mexico City, Mexico', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Biology, BSc in Architecture, BSc in Sociology', 'Spanish', 'Year-round', 'https://www.unam.mx/', '+52 55 5622 7335', 15),
(36, 'University of Cape Town', 'Cape Town, South Africa', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Computer Science, BSc in Economics, BSc in Environmental Studies', 'English', 'Year-round', 'https://www.uct.ac.za/', '+27 21 650 9111', 16),
(37, 'University of Amsterdam', 'Amsterdam, Netherlands', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Business Administration, BSc in Law, BSc in Communication Science', 'Dutch, English', 'Year-round', 'https://www.uva.nl/en/', '+31 20 525 9111', 17),
(38, 'ETH Zurich (Swiss Federal Institute of Technology)', 'Zurich, Switzerland', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Computer Science, BSc in Mechanical Engineering, BSc in Mathematics', 'German, English', 'Year-round', 'https://www.ethz.ch/en.html', '+41 44 632 11 11', 18),
(39, 'Stockholm University', 'Stockholm, Sweden', 'TOEFL/IELTS', 'GPA, Entrance Exam Score', 'Available', 'BSc in Biology, BSc in Business Administration, BSc in Political Science', 'Swedish, English', 'Year-round', 'https://www.su.se/english/', '+46 8 16 20 00', 19);

-- --------------------------------------------------------

--
-- Table structure for table `user_pref`
--

CREATE TABLE `user_pref` (
  `user_preference_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `subject_pref` varchar(255) DEFAULT NULL,
  `location_pref` varchar(255) DEFAULT NULL,
  `budget` decimal(10,2) DEFAULT NULL,
  `ielts_score` decimal(5,2) DEFAULT NULL,
  `gre_score` decimal(5,2) DEFAULT NULL,
  `bsc_cgpa` decimal(4,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_table`
--

CREATE TABLE `user_table` (
  `user_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_table`
--

INSERT INTO `user_table` (`user_id`, `name`, `email`, `password`) VALUES
(1, 'sohel', 'example@gmail.com', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_table`
--
ALTER TABLE `admin_table`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_form`
--
ALTER TABLE `contact_form`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `country`
--
ALTER TABLE `country`
  ADD PRIMARY KEY (`country_id`);

--
-- Indexes for table `programs`
--
ALTER TABLE `programs`
  ADD PRIMARY KEY (`program_id`),
  ADD KEY `university_id` (`university_id`);

--
-- Indexes for table `recommendation`
--
ALTER TABLE `recommendation`
  ADD PRIMARY KEY (`recommendation_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `university_id` (`university_id`);

--
-- Indexes for table `student_table`
--
ALTER TABLE `student_table`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `university`
--
ALTER TABLE `university`
  ADD PRIMARY KEY (`university_id`),
  ADD KEY `country_id` (`country_id`);

--
-- Indexes for table `user_pref`
--
ALTER TABLE `user_pref`
  ADD PRIMARY KEY (`user_preference_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_table`
--
ALTER TABLE `user_table`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_table`
--
ALTER TABLE `admin_table`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contact_form`
--
ALTER TABLE `contact_form`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `country`
--
ALTER TABLE `country`
  MODIFY `country_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `programs`
--
ALTER TABLE `programs`
  MODIFY `program_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `recommendation`
--
ALTER TABLE `recommendation`
  MODIFY `recommendation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_table`
--
ALTER TABLE `student_table`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `university`
--
ALTER TABLE `university`
  MODIFY `university_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `user_pref`
--
ALTER TABLE `user_pref`
  MODIFY `user_preference_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `programs`
--
ALTER TABLE `programs`
  ADD CONSTRAINT `programs_ibfk_1` FOREIGN KEY (`university_id`) REFERENCES `university` (`university_id`);

--
-- Constraints for table `recommendation`
--
ALTER TABLE `recommendation`
  ADD CONSTRAINT `recommendation_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_table` (`user_id`),
  ADD CONSTRAINT `recommendation_ibfk_2` FOREIGN KEY (`university_id`) REFERENCES `university` (`university_id`);

--
-- Constraints for table `university`
--
ALTER TABLE `university`
  ADD CONSTRAINT `university_ibfk_1` FOREIGN KEY (`country_id`) REFERENCES `country` (`country_id`);

--
-- Constraints for table `user_pref`
--
ALTER TABLE `user_pref`
  ADD CONSTRAINT `user_pref_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_table` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
