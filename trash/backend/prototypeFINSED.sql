-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               12.0.2-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for mainproject
CREATE DATABASE IF NOT EXISTS `mainproject` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `mainproject`;

-- Dumping structure for table mainproject.department
CREATE TABLE IF NOT EXISTS `department` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.department: ~4 rows (approximately)
DELETE FROM `department`;
INSERT INTO `department` (`id`, `name`, `description`) VALUES
	(1, 'Computer Science', NULL),
	(2, 'Business', NULL),
	(3, 'Media & Comm.', NULL),
	(4, 'Design', NULL);

-- Dumping structure for table mainproject.expertise
CREATE TABLE IF NOT EXISTS `expertise` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Department_ID` int(10) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_Expertise_Department` (`Department_ID`),
  CONSTRAINT `fk_Expertise_Department` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.expertise: ~12 rows (approximately)
DELETE FROM `expertise`;
INSERT INTO `expertise` (`id`, `Department_ID`, `name`, `description`) VALUES
	(1, 1, 'Web applications', 'Digital platforms built to solve real-world problems.'),
	(2, 1, 'Mobile experiences', 'Useful, intuitive products designed for life on the move.'),
	(3, 1, 'Data & AI', 'Turning information and emerging technology into ideas.'),
	(4, 2, 'Strategy', 'Research-led plans that help organisations move forward.'),
	(5, 2, 'Entrepreneurship', 'New ventures, opportunities, and ideas made actionable.'),
	(6, 2, 'Marketing', 'Connecting people and brands through clear communication.'),
	(7, 3, 'Photos', 'Stories and perspectives captured through the lens.'),
	(8, 3, 'Videos', 'Moving-image work, from short films to digital content.'),
	(9, 3, 'Posters', 'Bold visual communication made to be seen and shared.'),
	(10, 4, 'Graphic design', 'Visual identities, publications, and expressive graphics.'),
	(11, 4, 'Product design', 'Considered objects shaped around people and materials.'),
	(12, 4, 'Spatial concepts', 'Places and environments imagined for new ways of living.');

-- Dumping structure for table mainproject.flipbook
CREATE TABLE IF NOT EXISTS `flipbook` (
  `id` int(10) unsigned NOT NULL,
  `PageCount` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `flipbook_ibfk_1` FOREIGN KEY (`id`) REFERENCES `media` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.flipbook: ~0 rows (approximately)
DELETE FROM `flipbook`;

-- Dumping structure for table mainproject.image
CREATE TABLE IF NOT EXISTS `image` (
  `id` int(10) unsigned NOT NULL,
  `URL` varchar(2048) NOT NULL,
  `resolution` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `image_ibfk_1` FOREIGN KEY (`id`) REFERENCES `media` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.image: ~2 rows (approximately)
DELETE FROM `image`;
INSERT INTO `image` (`id`, `URL`, `resolution`) VALUES
	(1, 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?auto=format&fit=crop&w=1000&q=85', '1000px wide'),
	(2, 'https://images.unsplash.com/photo-1497250681960-ef046c08a56e?auto=format&fit=crop&w=1000&q=85', '1000px wide'),
	(3, 'https://images.unsplash.com/photo-1494438639946-1ebd1d20bf85?auto=format&fit=crop&w=1000&q=85', '1000px wide');

-- Dumping structure for table mainproject.media
CREATE TABLE IF NOT EXISTS `media` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Project_ID` int(10) unsigned NOT NULL,
  `Type` enum('video','image','flipbook') NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Project_ID` (`Project_ID`),
  CONSTRAINT `media_ibfk_1` FOREIGN KEY (`Project_ID`) REFERENCES `project` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.media: ~20 rows (approximately)
DELETE FROM `media`;
INSERT INTO `media` (`id`, `Project_ID`, `Type`) VALUES
	(1, 1, 'image'),
	(2, 2, 'image'),
	(3, 3, 'image'),
	(4, 4, 'image'),
	(5, 5, 'image'),
	(6, 6, 'image'),
	(7, 7, 'image'),
	(8, 8, 'image'),
	(9, 9, 'image'),
	(10, 10, 'image'),
	(11, 11, 'image'),
	(12, 12, 'image'),
	(13, 13, 'image'),
	(14, 14, 'image'),
	(15, 15, 'image'),
	(16, 16, 'image'),
	(17, 17, 'image'),
	(18, 18, 'image'),
	(19, 19, 'image'),
	(20, 20, 'image');

-- Dumping structure for table mainproject.permission
CREATE TABLE IF NOT EXISTS `permission` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `Active` tinyint(4) NOT NULL DEFAULT 1,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `DeactivateAt` datetime DEFAULT NULL,
  `Content` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.permission: ~0 rows (approximately)
DELETE FROM `permission`;

-- Dumping structure for table mainproject.project
CREATE TABLE IF NOT EXISTS `project` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Title` varchar(255) NOT NULL,
  `Description` longtext NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `popularity` int(255) DEFAULT 0,
  `DepartmentID` int(10) unsigned DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `Introduction` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_project_Department` (`DepartmentID`),
  KEY `fk_project_created_by` (`created_by`),
  CONSTRAINT `fk_project_Department` FOREIGN KEY (`DepartmentID`) REFERENCES `department` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_project_created_by` FOREIGN KEY (`created_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.project: ~23 rows (approximately)
DELETE FROM `project`;
INSERT INTO `project` (`id`, `Title`, `Description`, `CreatedAt`, `UpdatedAt`, `popularity`, `DepartmentID`, `created_by`, `Introduction`) VALUES
	(1, 'A quieter kind of city', '', '2026-10-20 13:45:27', '2026-11-22 22:54:32', 96, NULL, NULL, 'An illustrated field guide to finding calm in the middle of Melbourne.'),
	(2, 'Second nature', '', '2026-10-20 13:46:33', '2026-11-22 22:54:36', 88, NULL, NULL, 'A speculative installation exploring the relationship between people and plants.'),
	(3, 'Objects with a past', '', '2026-10-20 13:47:03', '2026-11-22 22:54:39', 91, NULL, NULL, 'A photographic study of the traces people leave behind in everyday objects.'),
	(4, 'Smart Home Automation', '', '2026-11-09 16:12:51', '2026-11-22 22:55:21', 95, 1, NULL, 'Automating household devices using smart technology.'),
	(5, 'Online Learning Platform', '', '2026-11-09 16:12:51', '2026-11-22 22:55:27', 87, 2, NULL, 'A platform offering online courses and learning materials.'),
	(6, 'Personal Finance Tracker', '', '2026-11-09 16:12:51', '2026-11-22 22:55:26', 92, 3, NULL, 'An application for tracking income and expenses.'),
	(7, 'Green Energy Initiative', '', '2026-11-09 16:12:51', '2026-11-22 22:54:42', 78, 2, NULL, 'Promoting renewable energy and sustainability.'),
	(8, 'Healthcare Management System', '', '2026-11-09 16:12:51', '2026-11-22 22:54:55', 96, 4, NULL, 'Managing patient records and hospital operations.'),
	(9, 'E-Commerce Website', '', '2026-11-09 16:12:51', '2026-11-22 22:55:22', 89, 3, NULL, 'An online shopping platform for products and orders.'),
	(10, 'AI Chatbot Assistant', '', '2026-11-09 16:12:51', '2026-11-22 22:55:24', 98, 1, NULL, 'An intelligent chatbot for answering customer questions.'),
	(11, 'Food Delivery Application', '', '2026-11-09 16:12:51', '2026-11-22 22:55:19', 85, 3, NULL, 'Connecting restaurants with customers.'),
	(12, 'Travel Planning System', '', '2026-11-09 16:12:51', '2026-11-22 22:54:44', 81, 4, NULL, 'Organizing trips, accommodation and activities.'),
	(13, 'Library Management System', '', '2026-11-09 16:12:51', '2026-11-22 22:55:11', 73, 2, NULL, 'Managing books, members and borrowing records.'),
	(14, 'Employee Management Portal', '', '2026-11-09 16:12:51', '2026-11-22 22:54:58', 90, 4, NULL, 'Managing employee information and workplace activities.'),
	(15, 'Weather Forecast Application', '', '2026-11-09 16:12:51', '2026-11-22 22:54:41', 76, 1, NULL, 'Providing weather forecasts and real-time updates.'),
	(16, 'Cybersecurity Awareness', '', '2026-11-09 16:12:51', '2026-11-22 22:55:14', 84, 1, NULL, 'Improving cybersecurity knowledge and practices.'),
	(17, 'Social Media Dashboard', '', '2026-11-09 16:12:51', '2026-11-22 22:54:53', 93, 3, NULL, 'Managing social media accounts and engagement.'),
	(18, 'Inventory Management System', '', '2026-11-09 16:12:51', '2026-11-22 22:54:50', 88, 4, NULL, 'Monitoring stock levels and warehouse operations.'),
	(19, 'Online Banking Platform', '', '2026-11-09 16:12:51', '2026-11-22 22:55:13', 97, 3, NULL, 'Managing bank accounts and financial transactions.'),
	(20, 'Fitness Tracking Application', '', '2026-11-09 16:12:51', '2026-11-22 22:54:46', 86, 4, NULL, 'Monitoring workouts and fitness goals.'),
	(21, 'Smart Parking System', '', '2026-11-09 16:12:51', '2026-11-22 22:55:17', 79, 4, NULL, 'Finding available parking spaces in urban areas.'),
	(22, 'Hotel Reservation System', '', '2026-11-09 16:12:51', '2026-11-22 22:54:57', 94, 4, NULL, 'Managing hotel rooms and customer reservations.'),
	(23, 'Digital Marketing Campaign', '', '2026-11-09 16:12:51', '2026-11-22 22:55:16', 82, 2, NULL, 'Improving brand awareness through digital marketing.');

-- Dumping structure for table mainproject.projectexpertise
CREATE TABLE IF NOT EXISTS `projectexpertise` (
  `Project_ID` int(10) unsigned NOT NULL,
  `Expertise_ID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`Project_ID`,`Expertise_ID`),
  KEY `Expertise_ID` (`Expertise_ID`),
  CONSTRAINT `projectexpertise_ibfk_1` FOREIGN KEY (`Project_ID`) REFERENCES `project` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `projectexpertise_ibfk_2` FOREIGN KEY (`Expertise_ID`) REFERENCES `expertise` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.projectexpertise: ~5 rows (approximately)
DELETE FROM `projectexpertise`;
INSERT INTO `projectexpertise` (`Project_ID`, `Expertise_ID`) VALUES
	(4, 1),
	(5, 5),
	(10, 3),
	(16, 1),
	(23, 6);

-- Dumping structure for table mainproject.projecttags
CREATE TABLE IF NOT EXISTS `projecttags` (
  `project_id` int(10) unsigned NOT NULL,
  `Tags_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`project_id`,`Tags_id`),
  KEY `Tags_id` (`Tags_id`),
  CONSTRAINT `projecttags_ibfk_1` FOREIGN KEY (`Tags_id`) REFERENCES `tags` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `projecttags_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `project` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.projecttags: ~1 rows (approximately)
DELETE FROM `projecttags`;
INSERT INTO `projecttags` (`project_id`, `Tags_id`) VALUES
	(3, 4);

-- Dumping structure for table mainproject.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `active` tinyint(4) NOT NULL DEFAULT 1,
  `slug` varchar(255) NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Content` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.roles: ~0 rows (approximately)
DELETE FROM `roles`;

-- Dumping structure for table mainproject.roles_permission
CREATE TABLE IF NOT EXISTS `roles_permission` (
  `permission_id` int(10) unsigned NOT NULL,
  `roles_id` int(10) unsigned NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`permission_id`,`roles_id`),
  KEY `roles_id` (`roles_id`),
  CONSTRAINT `roles_permission_ibfk_1` FOREIGN KEY (`roles_id`) REFERENCES `roles` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `roles_permission_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permission` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.roles_permission: ~0 rows (approximately)
DELETE FROM `roles_permission`;

-- Dumping structure for table mainproject.tags
CREATE TABLE IF NOT EXISTS `tags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.tags: ~4 rows (approximately)
DELETE FROM `tags`;
INSERT INTO `tags` (`id`, `title`, `description`) VALUES
	(1, 'Computer Science', NULL),
	(2, 'Business', NULL),
	(3, 'Media & Comm.', NULL),
	(4, 'Design', NULL),
	(5, 'Marketing', NULL);

-- Dumping structure for table mainproject.user
CREATE TABLE IF NOT EXISTS `user` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `First_Name` varchar(255) NOT NULL,
  `Last_Name` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.user: ~0 rows (approximately)
DELETE FROM `user`;

-- Dumping structure for table mainproject.userprojects
CREATE TABLE IF NOT EXISTS `userprojects` (
  `Users_ID` int(10) unsigned NOT NULL,
  `Projects_ID` int(10) unsigned NOT NULL,
  PRIMARY KEY (`Users_ID`,`Projects_ID`),
  KEY `Projects_ID` (`Projects_ID`),
  CONSTRAINT `userprojects_ibfk_1` FOREIGN KEY (`Projects_ID`) REFERENCES `project` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `userprojects_ibfk_2` FOREIGN KEY (`Users_ID`) REFERENCES `user` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.userprojects: ~0 rows (approximately)
DELETE FROM `userprojects`;

-- Dumping structure for table mainproject.user_roles
CREATE TABLE IF NOT EXISTS `user_roles` (
  `user_id` int(10) unsigned NOT NULL,
  `roles_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`roles_id`),
  KEY `roles_id` (`roles_id`),
  CONSTRAINT `user_roles_ibfk_1` FOREIGN KEY (`roles_id`) REFERENCES `roles` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `user_roles_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.user_roles: ~0 rows (approximately)
DELETE FROM `user_roles`;

-- Dumping structure for table mainproject.video
CREATE TABLE IF NOT EXISTS `video` (
  `id` int(10) unsigned NOT NULL,
  `URL` varchar(2048) NOT NULL,
  `video_length` int(11) NOT NULL,
  `resolution` varchar(50) NOT NULL,
  `code` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `video_ibfk_1` FOREIGN KEY (`id`) REFERENCES `media` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table mainproject.video: ~0 rows (approximately)
DELETE FROM `video`;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
