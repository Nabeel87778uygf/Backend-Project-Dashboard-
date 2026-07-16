-- phpMyAdmin SQL Dump
-- version 4.4.15.10
-- https://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Jun 07, 2024 at 08:01 AM
-- Server version: 5.6.51
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `labourmis_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--

CREATE TABLE IF NOT EXISTS `feedbacks` (
  `id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `email` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE IF NOT EXISTS `menus` (
  `id` int(11) NOT NULL,
  `parent_id` int(11) DEFAULT '0',
  `title` varchar(255) NOT NULL,
  `route` varchar(255) DEFAULT '''#''',
  `slug` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT 'fe fe-file-minus	',
  `sort` int(11) DEFAULT '0',
  `type` enum('main-menu','sub-menu','other') DEFAULT 'other',
  `status` tinyint(4) DEFAULT '1',
  `isDeleted` tinyint(4) DEFAULT '0',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=170 DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `parent_id`, `title`, `route`, `slug`, `icon`, `sort`, `type`, `status`, `isDeleted`, `createdAt`, `updatedAt`) VALUES
(1, 0, 'Home', 'home', '#', 'fe fe-home', 1, 'main-menu', 1, 0, '2023-01-02 18:25:18', '2023-01-03 10:57:23'),
(2, 0, 'Settings', 'settings', '#', 'fe fe-settings', 2, 'sub-menu', 1, 0, '2023-01-02 19:09:17', '2023-01-04 11:08:53'),
(3, 2, 'General', 'general-setting', 'list', 'fe fe-cirlce', 1, 'sub-menu', 1, 0, '2023-01-04 11:10:30', '2023-01-04 11:24:05'),
(4, 2, 'Menus', 'rbac', 'menus', 'fe fe-cirlce', 2, 'sub-menu', 1, 0, '2023-01-04 11:11:14', '2023-01-04 11:24:25'),
(5, 2, 'Roles', 'rbac', 'roles', 'fe fe-circle', 3, 'sub-menu', 1, 0, '2023-01-02 20:40:58', '2023-01-04 11:24:43'),
(6, 2, 'System Users', 'rbac', 'system-users', 'fe fe-cirlce', 4, 'sub-menu', 1, 0, '2023-01-04 11:12:38', '2023-01-04 11:24:53'),
(7, 2, 'Slider', 'slider', 'list', 'fe fe-cirlce', 5, 'sub-menu', 1, 0, '2023-01-04 11:13:17', '2023-01-04 11:25:06'),
(10, 0, 'Categories', 'category', '#', 'fe fe-server', 3, 'sub-menu', 1, 0, '2023-01-04 11:26:59', '2023-01-04 11:26:59'),
(11, 10, 'District category', 'category', 'district', 'fe fe-circle', 1, 'sub-menu', 1, 0, '2023-01-04 11:27:29', '2023-01-10 08:47:37'),
(12, 10, 'Attraction category', 'category', 'attraction', 'fe fe-circle', 2, 'sub-menu', 1, 0, '2023-01-04 11:27:50', '2023-01-10 08:47:44'),
(13, 10, 'POI category', 'category', 'poi', 'fe fe-circle', 3, 'sub-menu', 1, 0, '2023-01-04 11:28:04', '2023-01-10 08:47:53'),
(14, 10, 'Warning category', 'category', 'warning', 'fe fe-circle', 4, 'sub-menu', 1, 0, '2023-01-04 11:28:20', '2023-01-10 08:48:02'),
(15, 0, 'District', 'district', 'list', 'fe fe-map-pin', 4, 'main-menu', 1, 0, '2023-01-04 11:29:30', '2023-01-05 19:14:42'),
(16, 0, 'Attraction', 'attraction', 'list', 'fe fe-image', 5, 'main-menu', 1, 0, '2023-01-04 11:30:20', '2023-01-04 11:30:20'),
(17, 0, 'Point of Interest', 'poi', 'list', 'fe fe-pie-chart', 6, 'main-menu', 1, 0, '2023-01-04 11:32:36', '2023-01-04 11:32:36'),
(18, 0, 'Blogs', 'blog', 'list', 'fe fe-list', 7, 'main-menu', 1, 0, '2023-01-04 11:33:11', '2023-01-04 11:33:11'),
(19, 0, 'Itinerary', 'itinerary', 'list', 'fe fe-trending-up', 8, 'main-menu', 1, 0, '2023-01-04 11:33:53', '2023-01-04 11:33:53'),
(20, 0, 'Event', 'event', 'list', 'fe fe-calendar', 9, 'main-menu', 1, 0, '2023-01-04 11:34:59', '2023-01-04 11:34:59'),
(21, 0, 'Tour Packages', 'tour-package', 'list', 'fe fe-file-text', 10, 'main-menu', 1, 0, '2023-01-04 11:35:37', '2023-01-04 11:35:37'),
(22, 0, 'Updates', 'warning', '#', 'fe fe-package', 11, 'sub-menu', 1, 0, '2023-01-04 11:36:27', '2023-05-29 08:49:04'),
(23, 22, 'Warnings', 'warning', 'list', 'fe fe-circle', 1, 'sub-menu', 1, 0, '2023-01-04 11:37:59', '2023-01-04 11:37:59'),
(24, 22, 'Travel Updates', 'warning', 'travelupdate', 'fe fe-circle', 2, 'sub-menu', 1, 0, '2023-01-04 11:38:24', '2023-01-24 10:17:10'),
(25, 0, 'Users', 'users', '#', 'fe fe-users', 12, 'sub-menu', 1, 0, '2023-01-04 11:39:29', '2023-01-04 11:39:29'),
(26, 25, 'Social Users', 'social-users', 'list', 'fe fe-circle', 1, 'sub-menu', 1, 0, '2023-01-04 11:40:58', '2023-01-27 06:54:36'),
(27, 0, 'About KP', 'about-kp', 'list', 'fe fe-edit', 13, 'main-menu', 1, 0, '2023-01-04 11:42:02', '2023-01-04 11:42:02'),
(28, 0, 'Complaints', 'complaint', 'list', 'fe fe-file-minus', 14, 'main-menu', 1, 0, '2023-01-04 11:42:49', '2023-01-04 11:42:49'),
(29, 0, 'Feedback', 'feedback', 'list', 'fe fe-file-plus', 15, 'main-menu', 1, 0, '2023-01-04 11:43:16', '2023-01-04 11:43:16'),
(30, 0, 'General (edit, delete, view, status, feature)', 'general', '#', 'fe fe-cirlce', 0, 'other', 0, 0, '2023-01-06 21:23:59', '2023-01-09 21:28:31'),
(31, 30, 'General Edit', 'general', 'edit', 'fe fe-circle', 1, 'other', 0, 0, '2023-01-06 21:25:13', '2023-01-09 21:12:43'),
(32, 30, 'General Delete', 'general', 'delete', 'fe fe-circle', 2, 'other', 0, 0, '2023-01-06 21:25:30', '2023-01-09 21:09:17'),
(33, 30, 'General Status Change', 'general', 'status', 'fe fe-circle', 3, 'other', 0, 0, '2023-01-06 21:26:01', '2023-01-09 21:09:28'),
(34, 0, 'Profile Setting', 'profile', 'edit', 'fe fe-cirlce', 0, 'other', 0, 0, '2023-01-07 20:15:08', '2023-01-09 21:07:14'),
(35, 34, 'Update Profile', 'profile', 'update-profile', 'fe fe-circle', 1, 'other', 0, 0, '2023-01-07 20:16:26', '2023-01-09 21:08:11'),
(36, 34, 'Change Password', 'profile', 'update-profile-password', 'fe fe-circle', 2, 'other', 0, 0, '2023-01-07 20:17:57', '2023-01-09 21:08:16'),
(40, 10, 'District Category Add', 'category', 'district/add', 'fe fe-circle', 5, 'sub-menu', 0, 0, '2023-01-09 12:06:42', '2023-01-10 08:49:28'),
(41, 10, 'District Category Update', 'category', 'district/update', 'fe fe-circle', 6, 'sub-menu', 0, 0, '2023-01-09 12:07:23', '2023-01-10 08:49:16'),
(42, 10, 'Attraction Category Add', 'category', 'attraction/add', 'fe fe-circle', 7, 'sub-menu', 0, 0, '2023-01-09 12:07:50', '2023-01-10 08:49:38'),
(43, 10, 'Attraction Category Update', 'category', 'attraction/update', 'fe fe-circle', 8, 'sub-menu', 0, 0, '2023-01-09 12:08:14', '2023-01-10 08:49:49'),
(44, 10, 'Warning Category Add', 'category', 'warning/add', 'fe fe-circle', 9, 'sub-menu', 0, 0, '2023-01-09 12:08:52', '2023-01-10 08:50:37'),
(45, 10, 'Warning Category Update', 'category', 'warning/update', 'fe fe-circle', 10, 'sub-menu', 0, 0, '2023-01-09 12:09:18', '2023-01-10 08:50:49'),
(46, 10, 'POI Category Add', 'category', 'poi/add', 'fe fe-circle', 11, 'sub-menu', 0, 0, '2023-01-09 12:09:47', '2023-01-10 08:50:59'),
(47, 10, 'POI Category Update', 'category', 'poi/update', 'fe fe-circle', 12, 'sub-menu', 0, 0, '2023-01-09 12:10:11', '2023-01-10 08:51:07'),
(60, 30, 'General View', 'general', 'view', 'fe fe-circle', 4, 'other', 0, 0, '2023-01-09 21:11:15', '2023-01-09 21:20:32'),
(61, 30, 'General Feature Change', 'general', 'feature', 'fe fe-circle', 5, 'other', 0, 0, '2023-01-09 21:12:06', '2023-01-09 21:20:40'),
(62, 15, 'District Add', 'district', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-10 06:39:24', '2023-01-10 06:39:24'),
(63, 15, 'District Update', 'district', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-01-10 06:39:49', '2023-01-10 06:39:49'),
(64, 16, 'Attraction Add', 'attraction', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-10 06:40:10', '2023-01-10 06:40:10'),
(65, 16, 'Attraction Update', 'attraction', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-01-10 06:40:35', '2023-01-10 06:40:35'),
(66, 17, 'POI Add', 'poi', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-10 06:40:54', '2023-01-10 06:40:54'),
(67, 17, 'POI Update', 'poi', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-01-10 06:41:06', '2023-01-10 06:41:06'),
(68, 18, 'Blog Add', 'blog', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-10 06:41:22', '2023-01-10 06:41:22'),
(69, 18, 'Blog Update', 'blog', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-01-10 06:41:34', '2023-01-10 06:41:34'),
(70, 19, 'Itinerary Add', 'itinerary', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-10 06:41:55', '2023-01-10 06:41:55'),
(71, 19, 'Itinerary Update', 'itinerary', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-01-10 06:42:06', '2023-01-10 06:42:06'),
(72, 20, 'Event Add', 'event', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-10 06:42:22', '2023-01-10 06:42:22'),
(73, 20, 'Event Update', 'event', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-01-10 06:42:33', '2023-01-10 06:42:33'),
(74, 21, 'Tour Package Add', 'tour-package', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-10 06:42:49', '2023-01-10 06:42:49'),
(75, 21, 'Tour Package Update', 'tour-package', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-01-10 06:43:11', '2023-01-10 06:43:11'),
(76, 16, 'Attraction', 'attraction', 'edit', 'fe fe-circle', 3, 'main-menu', 0, 0, '2023-01-10 08:10:31', '2023-01-10 08:10:31'),
(77, 15, 'District Edit', 'district', 'edit', 'fe fe-circle', 3, 'main-menu', 0, 0, '2023-01-10 08:43:39', '2023-01-10 08:43:39'),
(78, 17, 'POI Edit', 'poi', 'edit', 'fe fe-circle', 3, 'main-menu', 0, 0, '2023-01-10 08:44:01', '2023-01-10 08:44:01'),
(79, 18, 'Blog Edit', 'blog', 'edit', 'fe fe-circle', 3, 'main-menu', 0, 0, '2023-01-10 08:44:18', '2023-01-10 08:44:18'),
(80, 16, 'Attraction View', 'attraction', 'view', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-10 10:26:17', '2023-01-10 10:26:17'),
(81, 0, 'Slider', 'slider', 'list', 'fe fe-circle', 0, 'other', 0, 0, '2023-01-10 11:36:10', '2023-01-10 11:36:10'),
(82, 81, 'Slider Add', 'slider', 'add', 'fe fe-circle', 1, 'other', 0, 0, '2023-01-10 11:36:51', '2023-01-10 11:36:51'),
(83, 81, 'Slider Edit', 'slider', 'edit', 'fe fe-circle', 2, 'other', 0, 0, '2023-01-10 11:37:04', '2023-01-10 11:37:04'),
(84, 81, 'Slider Update', 'slider', 'update', 'fe fe-circle', 3, 'other', 0, 0, '2023-01-10 11:38:11', '2023-01-10 11:38:11'),
(85, 21, 'Tour Package Status', 'tour-package', 'status', 'fe fe-circle', 3, 'main-menu', 0, 0, '2023-01-11 09:21:58', '2023-01-11 09:23:10'),
(86, 20, 'Event Status', 'event', 'status', 'fe fe-circle', 3, 'main-menu', 0, 0, '2023-01-11 11:21:10', '2023-01-11 11:21:10'),
(87, 20, 'Event View', 'event', 'view', 'fe fe-circle', 4, 'main-menu', 0, 0, '2023-01-11 11:22:31', '2023-01-11 11:22:31'),
(88, 20, 'Event Applied Users List', 'event', 'applied-users', 'fe fe-circle', 5, 'main-menu', 0, 0, '2023-01-11 11:26:08', '2023-01-11 11:26:08'),
(89, 20, 'Event Edit', 'event', 'edit', 'fe fe-circle', 6, 'main-menu', 0, 0, '2023-01-11 11:59:51', '2023-01-11 11:59:51'),
(90, 30, 'General Top Change', 'general', 'top-status', 'fe fe-circle', 6, 'other', 0, 0, '2023-01-13 10:51:46', '2023-01-13 10:51:46'),
(91, 17, 'POI View', 'poi', 'view', 'fe fe-circle', 4, 'main-menu', 0, 0, '2023-01-16 06:45:24', '2023-01-16 06:45:24'),
(92, 27, 'About KP Update', 'about-kp', 'update', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-18 13:16:44', '2023-01-18 13:16:44'),
(93, 18, 'Blog Status', 'blog', 'status', 'fe fe-circle', 4, 'main-menu', 0, 0, '2023-01-24 11:06:35', '2023-01-24 11:06:42'),
(94, 1, 'Total Counts', 'home', 'total-count', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-25 09:48:20', '2023-01-25 09:48:20'),
(95, 15, 'District View', 'district', 'view', 'fe fe-circle', 4, 'main-menu', 0, 0, '2023-01-27 06:31:33', '2023-01-27 06:31:33'),
(96, 25, 'Social User View', 'social-users', 'view', 'fe fe-circle', 2, 'sub-menu', 0, 0, '2023-01-27 06:56:30', '2023-01-27 06:56:30'),
(97, 0, 'Book Your Stay', 'book-stay', 'list', 'fa fa-hotel', 16, 'main-menu', 1, 0, '2023-01-27 09:20:09', '2023-01-27 09:20:09'),
(98, 97, 'Book Stay Add', 'book-stay', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-27 09:21:08', '2023-01-27 09:21:08'),
(99, 97, 'Book Stay Edit', 'book-stay', 'edit', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-01-27 09:21:24', '2023-01-27 09:21:24'),
(100, 97, 'Book Stay View', 'book-stay', 'view', 'fe fe-circle', 3, 'main-menu', 0, 0, '2023-01-27 09:22:06', '2023-01-27 09:22:06'),
(101, 97, 'Book Stay Update', 'book-stay', 'update', 'fe fe-circle', 4, 'main-menu', 0, 0, '2023-01-27 09:25:04', '2023-01-27 09:25:04'),
(102, 97, 'Book Stay District', 'book-stay', 'district', 'fe fe-circle', 5, 'main-menu', 0, 0, '2023-01-27 09:25:22', '2023-01-27 09:25:22'),
(103, 30, 'Attractions By District', 'general', 'district-attractions', 'fe fe-circle', 7, 'other', 0, 0, '2023-01-28 11:15:35', '2023-01-28 11:15:35'),
(104, 0, 'Visit KP', 'visitkp', 'list', 'fe fe-circle', 17, 'main-menu', 1, 0, '2023-01-30 08:57:27', '2023-01-30 08:57:27'),
(105, 104, 'Visit KP Add', 'visitkp', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-01-30 08:58:30', '2023-01-30 08:58:30'),
(106, 104, 'Visit KP Update', 'visitkp', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-01-30 08:58:42', '2023-01-30 08:58:42'),
(107, 30, 'Settings Update', 'general-setting', 'update', 'fe fe-circle', 6, 'other', 0, 0, '2023-01-30 11:11:41', '2023-01-30 11:11:41'),
(108, 2, 'Pages', 'page', 'list', 'fe fe-circle', 6, 'sub-menu', 1, 0, '2023-01-30 13:26:14', '2023-01-30 13:26:26'),
(109, 0, 'Pages', 'page', 'list', 'fe fe-cirlce', 0, 'other', 0, 0, '2023-01-30 13:27:39', '2023-01-30 13:27:39'),
(110, 109, 'Page Add', 'page', 'add', 'fe fe-circle', 1, 'other', 0, 0, '2023-01-30 13:28:06', '2023-01-30 13:28:06'),
(111, 109, 'Page Update', 'page', 'update', 'fe fe-circle', 2, 'other', 0, 0, '2023-01-30 13:28:17', '2023-01-30 13:28:17'),
(112, 109, 'Page View', 'page', 'view', 'fe fe-circle', 3, 'other', 0, 0, '2023-01-30 13:28:31', '2023-01-30 13:28:31'),
(113, 22, 'Warning Add', 'warning', 'add', 'fe fe-circle', 3, 'sub-menu', 0, 0, '2023-02-03 05:35:09', '2023-02-03 05:35:09'),
(114, 22, 'Warning Update', 'warning', 'update', 'fe fe-circle', 4, 'sub-menu', 0, 0, '2023-02-03 05:35:29', '2023-02-03 05:35:29'),
(115, 22, 'Warning Edit', 'warning', 'edit', 'fe fe-circle', 4, 'sub-menu', 0, 0, '2023-02-03 05:35:56', '2023-02-03 05:35:56'),
(116, 0, 'Getting Here', 'getting-here', 'list', 'fe fe-trending-up', 18, 'main-menu', 0, 0, '2023-02-06 11:18:46', '2023-02-06 11:18:46'),
(117, 0, 'Offical Contact', 'offical-contact', 'list', 'fe fe-phone', 19, 'main-menu', 1, 0, '2023-02-06 11:20:04', '2023-02-06 11:20:04'),
(118, 116, 'Getting Here Add', 'getting-here', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-02-06 11:20:30', '2023-02-06 11:20:30'),
(119, 116, 'Getting Here Update', 'getting-here', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-02-06 11:20:38', '2023-02-06 11:20:38'),
(120, 117, 'Offical Contact Add', 'offical-contact', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-02-06 11:21:15', '2023-02-06 11:21:15'),
(121, 117, 'Offical Contact Update', 'offical-contact', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-02-06 11:21:24', '2023-02-06 11:21:24'),
(122, 1, 'Home Map Data', 'home', 'mapdata', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-02-10 13:45:06', '2023-02-10 13:45:06'),
(123, 19, 'Itinerary Status', 'itinerary', 'status', 'fe fe-circle', 3, 'main-menu', 0, 0, '2023-02-17 06:58:29', '2023-02-17 06:58:29'),
(124, 0, 'KPCTA', 'kpcta', '#', 'fe fe-aperture', 20, 'sub-menu', 1, 0, '2023-02-23 05:43:14', '2023-02-23 05:43:14'),
(125, 124, 'Messages', 'kpcta', 'message', 'fe fe-circle', 1, 'sub-menu', 1, 0, '2023-02-23 05:43:44', '2023-02-23 05:45:40'),
(126, 124, 'Message Add', 'kpcta', 'message-add', 'fe fe-circle', 2, 'sub-menu', 0, 0, '2023-02-23 05:43:58', '2023-02-23 05:43:58'),
(127, 124, 'Message Update', 'kpcta', 'message-update', 'fe fe-circle', 3, 'sub-menu', 0, 0, '2023-02-23 05:44:16', '2023-02-23 05:44:16'),
(128, 124, 'Documents', 'kpcta', 'document', 'fe fe-circle', 4, 'sub-menu', 1, 0, '2023-02-23 05:44:46', '2023-02-23 05:44:46'),
(129, 124, 'Documents Add', 'kpcta', 'document-add', 'fe fe-circle', 5, 'sub-menu', 0, 0, '2023-02-23 05:45:03', '2023-02-23 05:45:03'),
(130, 124, 'Documents Update', 'kpcta', 'document-update', 'fe fe-circle', 6, 'sub-menu', 0, 0, '2023-02-23 05:45:21', '2023-02-23 05:45:21'),
(131, 0, 'KP Investment', 'kp-investment', 'list', 'fe fe-award', 21, 'main-menu', 1, 0, '2023-03-06 12:03:39', '2023-03-06 12:03:39'),
(132, 131, 'Add Investment', 'kp-investment', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-03-06 12:04:09', '2023-03-06 12:04:09'),
(133, 131, 'Update Investment', 'kp-investment', 'update', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-03-06 12:04:15', '2023-03-06 12:04:15'),
(134, 0, 'Local Products', 'local-product', 'list', 'fe fe-plus', 26, 'main-menu', 1, 0, '2023-03-16 06:47:49', '2023-03-21 07:45:00'),
(135, 134, 'Local Products Add', 'local-product', 'add', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-03-16 06:49:01', '2023-03-16 06:49:01'),
(136, 134, 'Local Products Edit', 'local-product', 'edit', 'fe fe-circle', 2, 'main-menu', 0, 0, '2023-03-16 06:49:10', '2023-03-16 06:49:10'),
(137, 134, 'Local Products Update', 'local-product', 'update', 'fe fe-circle', 3, 'main-menu', 0, 0, '2023-03-16 06:49:21', '2023-03-16 06:49:21'),
(138, 134, 'Local Products View', 'local-product', 'view', 'fe fe-circle', 4, 'main-menu', 0, 0, '2023-03-16 06:49:41', '2023-03-16 06:49:41'),
(139, 25, 'Social Users Update', 'social-users', 'update', 'fe fe-circle', 3, 'sub-menu', 0, 0, '2023-03-16 11:53:35', '2023-03-16 11:53:35'),
(140, 25, 'Seller Users', 'seller-users', 'list', 'fe fe-circle', 4, 'sub-menu', 1, 0, '2023-03-16 11:54:08', '2023-03-16 11:54:08'),
(141, 25, 'Seller Users View', 'seller-users', 'view', 'fe fe-circle', 5, 'sub-menu', 0, 0, '2023-03-16 11:54:31', '2023-03-16 11:54:31'),
(142, 25, 'Seller Users Update', 'seller-users', 'update', 'fe fe-circle', 6, 'sub-menu', 0, 0, '2023-03-16 11:54:57', '2023-03-16 11:54:57'),
(143, 30, 'POIs by Attraction', 'general', 'attraction-pois', 'fe fe-circle', 7, 'other', 0, 0, '2023-05-03 08:41:26', '2023-05-03 08:41:26'),
(144, 134, 'Local Product Change Status ', 'local-product', 'status', 'fe fe-circle', 5, 'main-menu', 0, 0, '2023-05-25 07:13:23', '2023-05-25 07:13:23'),
(145, 22, 'Result', 'result', 'list', 'fe fe-circle', 5, 'sub-menu', 1, 0, '2023-05-29 08:15:24', '2023-05-29 08:15:24'),
(146, 22, 'Result Add', 'result', 'add', 'fe fe-circle', 6, 'sub-menu', 0, 0, '2023-05-29 08:18:05', '2023-05-29 08:18:05'),
(147, 22, 'Result Update', 'result', 'update', 'fe fe-circle', 7, 'sub-menu', 0, 0, '2023-05-29 08:18:24', '2023-05-29 08:18:24'),
(148, 22, 'Department', 'department', 'list', 'fe fe-circle', 8, 'sub-menu', 0, 0, '2023-05-29 08:28:04', '2023-05-29 08:28:04'),
(149, 22, 'Department Add', 'department', 'add', 'fe fe-circle', 9, 'sub-menu', 0, 0, '2023-05-29 08:28:38', '2023-05-29 08:28:38'),
(150, 22, 'Department Update', 'department', 'update', 'fe fe-circle', 10, 'sub-menu', 0, 0, '2023-05-29 08:29:04', '2023-05-29 08:29:04'),
(151, 25, 'Tour Operators', 'tour-operator', 'list', 'fe fe-circle', 7, 'sub-menu', 1, 0, '2023-05-29 08:40:56', '2023-05-29 08:40:56'),
(152, 25, 'Tour Operators View', 'tour-operator', 'view', 'fe fe-circle', 8, 'sub-menu', 0, 0, '2023-05-29 08:41:13', '2023-05-29 08:41:13'),
(153, 25, 'Tour Operator Update', 'tour-operator', 'update', 'fe fe-circle', 9, 'sub-menu', 0, 0, '2023-05-29 08:41:31', '2023-05-29 08:41:31'),
(154, 17, 'POI Attraction Update', 'poi', 'poi-attraction-update', 'fe fe-circle', 5, 'main-menu', 0, 0, '2023-06-16 11:25:37', '2023-06-16 11:25:37'),
(155, 124, 'Research and Innovation', 'kpcta', 'research-innovation', 'fe fe-circle', 7, 'sub-menu', 1, 0, '2023-07-17 07:55:01', '2023-07-17 07:55:01'),
(156, 124, 'R&I Add', 'kpcta', 'research-innovation-add', 'fe fe-circle', 8, 'sub-menu', 0, 0, '2023-07-17 07:55:26', '2023-07-17 07:55:26'),
(157, 124, 'R&I Update', 'kpcta', 'research-innovation-update', 'fe fe-circle', 9, 'sub-menu', 0, 0, '2023-07-17 07:56:01', '2023-07-17 07:56:01'),
(158, 124, 'R&I Feedback', 'kpcta', 'research-innovation-feedback', 'fe fe-circle', 10, 'sub-menu', 0, 0, '2023-07-17 07:56:32', '2023-07-17 07:56:32'),
(159, 16, 'Gallery Status Change', 'attraction', 'gallery-status-update', 'fe fe-circle', 5, 'main-menu', 0, 0, '2023-08-10 11:06:20', '2023-08-10 11:06:20'),
(160, 0, 'Tour Plans', 'tour-plans', 'list', 'fa fa-plane', 27, 'main-menu', 1, 0, '2023-08-15 09:38:17', '2023-08-15 09:38:17'),
(161, 2, 'Activity Logs', 'general-setting', 'activity-logs', 'fe fe-circle', 7, 'sub-menu', 1, 0, '2023-08-15 14:18:17', '2023-08-15 14:18:17'),
(162, 21, 'Tour Package View', 'tour-package', 'view', 'fe fe-circle', 4, 'main-menu', 0, 0, '2023-09-04 02:15:13', '2023-09-04 02:15:13'),
(163, 160, 'Tour Plans View', 'tour-plans', 'view', 'fe fe-circle', 1, 'main-menu', 0, 0, '2023-09-04 02:16:27', '2023-09-04 02:16:27'),
(164, 22, 'Travel Update Add', 'warning', 'travelupdate-add', 'fe fe-circle', 11, 'sub-menu', 0, 0, '2023-09-22 09:40:09', '2023-09-22 09:40:09'),
(165, 22, 'Travel Update Edit', 'warning', 'travelupdate-edit', 'fe fe-circle', 13, 'sub-menu', 0, 0, '2024-04-24 06:44:32', '2024-04-24 06:44:32'),
(166, 25, 'Tourists', 'tour-operator', 'tourist', 'fe fe-circle', 10, 'sub-menu', 1, 0, '2024-04-24 12:50:59', '2024-04-24 12:50:59'),
(167, 25, 'Tourist View', 'tour-operator', 'tourist-view', 'fe fe-circle', 11, 'sub-menu', 0, 0, '2024-04-24 12:51:16', '2024-04-24 12:51:16'),
(168, 25, 'Tourist Update', 'tour-operator', 'tourist-update', 'fe fe-circle', 12, 'sub-menu', 0, 0, '2024-04-24 12:51:31', '2024-04-24 12:51:31'),
(169, 25, 'Tourist QR code', 'tour-operator', 'tourist-generate-qrcode', 'fe fe-circle', 13, 'sub-menu', 0, 0, '2024-04-26 07:16:41', '2024-04-26 07:16:41');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE IF NOT EXISTS `notifications` (
  `id` int(11) NOT NULL,
  `user_by` int(11) DEFAULT NULL,
  `user_for` int(11) DEFAULT NULL,
  `source_id` int(11) DEFAULT NULL,
  `source` enum('new','user','seller','post','comment','reply','destination','district','attraction','poi','blog','tour_package','book_stay','social_event','local_product','itinerary','gallery','kp_investment') DEFAULT 'new',
  `action` enum('new','created','updated','deleted','viewed','edited','liked','commented','replied','shared','started following','unfollowed','pending','processing','accepted','rejected','requested') DEFAULT 'new',
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `is_single_read` tinyint(1) NOT NULL DEFAULT '0',
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE IF NOT EXISTS `pages` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `description` text,
  `type` enum('header','footer','page') NOT NULL DEFAULT 'footer',
  `views_counter` int(11) NOT NULL DEFAULT '0',
  `status` tinyint(4) DEFAULT '1',
  `isDeleted` tinyint(4) DEFAULT '0',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `slug`, `image_url`, `description`, `type`, `views_counter`, `status`, `isDeleted`, `createdAt`, `updatedAt`) VALUES
(1, 'Privacy Policy', 'privacy-policy', 'uploads/admin/pages/1675153867.911Img.webp', '<p>We do not collect any information about you unless you choose to provide that information. We may share necessary data with other Government agencies and departments. However, information collected by us is used only for official purposes, internal reviews, improvement of the content of our Website, customization of the content and layout of our Website and to contact users. We do not use, share or pass on your information for commercial purposes.</p><p>All record keepers face the possibility of disclosure of their records in some civil, criminal, or administrative matter. Government of Khyber Pakhtunkhwa could be required to disclose personal information in response to valid legal processes such as a search warrant, subpoena, or court order. Disclosures may also be necessary to protect the Government''s legal rights or during emergencies if physical safety is believed to be at risk.</p><p><b>What Information About Users Does Collect?</b></p><p>We consider any information that could reasonably be used to identify you as "personally identifying information." The Government of Khyber Pakhtunkhwa does not retain personally identifiable information about you when you visit our Website unless you choose to provide such information to us (i.e. sending an e-mail, registering as a user, participating in a survey, responding to a feedback or "contact us" form, etc.)</p><p>Government departments, agencies and organizations may request personally identifiable information from you in order to provide requested services however, such information is handled as in the case of an in-person visit to that same department, agency or organization.</p><p><b>E-Mail Communications and Web Forms</b></p><p>If you send us an electronic mail message with a question or comment that contains personally identifying information, or fill out a form that e-mails us information, we will use this personally identifying information only to respond to your request. We may redirect your message to another government agency or person who is in a better position to respond to your query or comment.</p><div>All e-mail messages received contain the e-mail addresses of persons who voluntarily communicated with or requested information from us. Your e-mail addresses are not sold, leased or shared with any non-governmental or commercial entities without the user''s consent. When a user has given us their e-mail address for purposes of communicating with or requesting information from us, that communication becomes part of the public record and may be subject to public inspection and copying if not protected by law.</div><div>Information submitted via e-mail or web forms may be at risk of being intercepted, read or modified. You are advised not to pass on any personal and confidential information such as security passwords and credit card numbers while using this Website unless specifically required by an authorized person. Government of Khyber Pakhtunkhwa shall not be liable for any misuse or loss of any such information.</div><div><br></div><div><div><b>Is User Information Shared?</b></div><div><b><br></b></div><div>Except as provided by applicable laws, we do not collect, use or disclose user information without the user''s knowledge and approval. We do not share user information with third parties unless we have informed users about the disclosures or have prior consent.</div><div><br></div><div><b>Can I Access and Correct My Personal Information?</b></div><div><b><br></b></div><div>Users concerned about information contained in their personal records should contact the custodian of the record, which typically is the governmental entity that collects and maintains the information. You may request changes or annotate your personal information if you believe it to be inaccurate by submitting a written request describing the error.</div><div>The Government of Khyber Pakhtunkhwa does not collect any personally identifiable information other than what you provide. The automatic data recorded is not matched with any of that personally identifiable information, therefore information cannot be provided about your visit.</div><div><br></div><div><b>Links to other Sites</b></div><div><b><br></b></div><div>This Website may include links to websites operated by other government agencies, non-profit organizations and private businesses. When you link to another site, this Privacy Policy will not apply, however, you may be subject to the Privacy Policy of that new website, if one exists. The Government of Khyber Pakhtunkhwa is not in any way responsible for the privacy practices or content of external websites.</div><div><br></div><div><b>Policy Revision and Notification of Changes</b></div><div><b><br></b></div><div>The Government of Khyber Pakhtunkhwa reserves all rights to deny or restrict access to this Website to any particular person(s) or persons belonging to any geographical location or country or to block access from a particular Internet address at any time without assigning any reasons.</div></div>', 'footer', 180, 1, 0, '2023-01-30 00:00:00', '2024-06-04 20:15:52'),
(2, 'Terms & Conditions', 'terms-conditions', 'uploads/admin/pages/1675156049.489Dudipatsar-01-1.webp', '<p><b>Terms of Use</b></p><p>Thank you for visiting&nbsp;<a href="https://kptourism.com" target="_blank">KPCTA</a>. By accessing and using this Website you shall be deemed to have accepted and be legally bound by these Terms and Conditions. Your acceptance of the Terms and Conditions shall take effect from the time and date when you first access this Website.</p><p><b>Policy Revision</b></p><p>We may at any time revise these Terms and Conditions without notice. Your acceptance of the revised Terms and Conditions shall take effect from the time and date when you first access this Website following the revision of the Terms and Conditions.</p><p><b>Using&nbsp;&nbsp;</b><a href="https://kptourism.com" target="_blank">KPCTA</a></p><p>You agree to use this Website only for lawful purposes. You agree not to harass or cause distress or inconvenience to any person, or transmit illegal, prohibited, defamatory, obscene or offensive content or information and content which otherwise violates any law.</p><p><b>Disclaimer</b></p><p>The Government of Khyber Pakhtunkhwa, its agents, officers and employees</p><p>Make no representations, express or implied, as to the accuracy, quality, completeness, security of the information and data contained on this Website</p><p>Do not warrant that the functions contained in this Website will be uninterrupted or error free and that defects will be corrected</p><p>Make no representations, express or implied, as to the accuracy or usefulness of any information on this Website or any websites linked from or to this Website;</p><p>Make no representations, express or implied, as to the suitability or usefulness of the said information and data for any particular purpose</p><p>Make no warranties that this Website, the information and data and the hosting servers are free of infection by computer viruses or other contamination.</p><p>Do not sponsor, endorse or necessarily approve of any material on websites linked from or to this Website.</p><p>Do not make any warranties or representations regarding the quality, accuracy, merchantability or fitness for purpose of any material on websites linked from or to this Website.</p><p>Do not make any warranties or representations that material on other websites linked from or to this Website do not infringe the intellectual property rights of any person anywhere in the world</p><p>Accept no liability for direct, indirect, special, punitive, incidental, exemplary or consequential damages arising out of accessing or using this Website and websites linked from or to this Website, or any use of the information and data or reliance placed on them</p><p><b>Copyright, Trademarks and Service marks</b></p><p>The material, contents, service marks and trademarks contained in or displayed on this Website or websites to or from which this Website is linked are the property of their respective owners and are protected by intellectual property rights laws. The designs, information, graphics, images, logos and the selection and arrangements thereof on this Website, are the property of the Government of Khyber Pakhtunkhwa .</p><p>Permission is granted to residents and citizens of Pakistan to copy electronically and to print single pages of the copyright material belonging to Government of Khyber Pakhtunkhwa from this Website without any deletion, addition or modification and for the sole purpose of sharing information with other citizens and residents without cost to them.</p><p>This permission to reproduce material does not extend to any material on this Website or any website to or from which this Website is linked which is the copyright of any party other than the Government of Khyber Pakhtunkhwa.</p><p><b>Communication through the Site</b></p><p>You are notified that in communicating through this Website you may be in breach of applicable laws in case if you do any of the following:</p><p>Breaking the laws - this includes defamation, condoning illegal activity and contempt of court.</p><ul><li>Spamming.</li><li>Advertising.</li><li>Impersonating or falsely claiming to represent a person or organization.</li><li>Invading people''s privacy.</li><li>Political campaigning.</li><li>Incitement to religious, ethnic or sectarian unrest or violence, and</li><li>Use of violence, intimidation or terrorism.</li></ul><p><b><br></b></p><p><b>Links to External Web Sites</b></p><p>This Website contains links to other web sites, which are not maintained by us or under our control. We are not responsible for the content of any such linked websites. We cannot guarantee that these links will work all of the time and have no control over the availability of the linked pages.</p><p>Your linking to any part of this Website or its contents constitute acceptance of these Terms and Conditions. You must secure permission from the Government of Khyber Pakhtunkhwa prior to hyper-linking to or framing any of its contents. Government of Khyber Pakhtunkhwa reserves the right without notice, to disable any unauthorized links or links to or frames of any website containing unlawful, infringing, defamatory or obscene material or information.</p><p><b>Variance of Content</b></p><p>In case of any variance between the contents of what is stated on this Website or the websites of the ministries and departments linked to or from this Website and that contained in the original source of such content, the latter shall prevail.</p><p><b>Registration</b></p><p>Certain portions of the Website are limited to registered users. You agree that the personal information provided to us for the purposes of registration shall be complete and accurate and that you will not register under the name of or attempt to enter the Website under the name of another person. The Government of Khyber Pakhtunkhwa may, in its sole discretion and without assigning any reasons, decline to register a user or disallow a user name that the Government deems offensive or inappropriate for any reason.</p><p><b>Right of Access</b></p><p>The Government of Khyber Pakhtunkhwa reserves all rights to deny or restrict access to this Website to any particular person(s) or persons belonging to any geographical location or country or to block access from a particular Internet address at any time without assigning any reasons.</p><p><b>Indemnification</b></p><p>You agree to indemnify and hold harmless the Government of Khyber Pakhtunkhwa against any loss, liability, claim, demand, damage, or expenses arising from or in connection with any breach by you of these Terms and Conditions.</p><p><b>Virus Protection</b></p><p>Whilst we make every effort to run virus checks on materials and information contained on this Website, it is advisable to run an anti-virus program on all material downloaded from this Website. We do not accept any responsibility for any loss, disruption or damage to your data or your computer system which may occur whilst using material derived from this Website.</p><p><b>Privacy Policy</b></p><p>Our&nbsp;<a href="https://staging-admin.kptourism.com/api/site/page/get?slug=privacy_policy" target="_blank">Privacy Policy</a> explains how we protect and respect the data we collect from you.</p><p><b>Governing Law and Jurisdiction</b></p><p>These Terms and Conditions shall be governed by and construed in accordance with the laws of Pakistan. Any dispute arising under the Terms and Conditions shall be subject to the exclusive jurisdiction of the courts of Pakistan.</p>', 'footer', 164, 1, 0, '2023-01-30 13:30:16', '2024-06-04 20:46:58'),
(3, 'About Us', 'about-us', 'uploads/admin/pages/1683095462.971Fu4LagqaMAE2agm.webp', '<p>Official website of Tourism Department Khyber Pakhtunkhwa, Govt. of Khyber Pakhtunkhwa. Content listed on the website is intended for information only. </p><p><b>\r\nPeshawar Head Office KPCTA\r\nAddress: </b></p><p>Olympic plaza, Peshawar Sports Complex, Stadium Road, Peshawar Cantt.\r\nEmail: info@kptourism.com\r\nTel: 091-9211091\r\nFax: 091-9210871\r\n</p><p><b>TFC Dungagali\r\nAddress: </b></p><p>Nathia Gali Rd, Dunga Gali, Abbottabad, Khyber Pakhtunkhwa, Pakistan.\r\nTel: 0300-9898557 | 0992 355173\r\n</p><p><b>TFC Peshawar\r\nAddress: </b></p><p>Tourism Wing Nishtar Hall, Peshawar.\r\nTel: +92 347 1110644 | 091 9213762\r\n</p><p><b>TFC Abbottabad\r\nAddress: </b></p><p>Muslim Abad (Silhad) Near Abbottabad motorway Interchange .\r\nTel: +92 343 9461169\r\n</p><p><b>TFC Dir\r\nAddress: </b></p><p>Al Manzir Hotel Main Road Dir Upper .\r\nTel: +92 345 4433979\r\n</p><p><b>TFC Chitral\r\nAddress: </b></p><p>Main Bazar Near Mountain Inn Hotel.\r\nTel: +92 300 5027713 | 0943 412800\r\n</p><p><b>TFC Chitral Airport\r\nAddress: </b></p><p>Chitral Airport.\r\nTel: 0345-8926871</p>', 'header', 134, 1, 0, '2023-05-03 06:31:03', '2024-06-02 09:45:17');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE IF NOT EXISTS `roles` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `permission` enum('read','write','admin') DEFAULT 'read',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `isDeleted` tinyint(4) NOT NULL DEFAULT '0',
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `title`, `permission`, `status`, `isDeleted`, `createdAt`, `updatedAt`) VALUES
(1, 'Administrator', 'admin', 1, 0, '2022-12-14 18:22:52', '2023-01-06 08:19:39'),
(3, 'Developer', 'read', 1, 0, '2023-01-06 10:04:13', '2023-01-06 10:04:13'),
(4, 'Data Entry Operator', 'read', 1, 0, '2023-09-20 08:43:10', '2023-09-20 08:43:10');

-- --------------------------------------------------------

--
-- Table structure for table `role_menus`
--

CREATE TABLE IF NOT EXISTS `role_menus` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `action` enum('add','update','read','delete') DEFAULT 'read',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=489 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `role_menus`
--

INSERT INTO `role_menus` (`id`, `role_id`, `menu_id`, `action`, `createdAt`, `updatedAt`) VALUES
(1, 1, 1, 'read', '2023-01-06 08:14:12', '2023-01-06 08:14:12'),
(2, 1, 2, 'read', '2023-01-06 08:14:18', '2023-01-06 08:14:18'),
(3, 1, 3, 'read', '2023-01-06 08:14:24', '2023-01-06 08:14:24'),
(4, 1, 4, 'read', '2023-01-06 08:14:30', '2023-01-06 08:14:30'),
(5, 1, 5, 'read', '2023-01-06 08:14:34', '2023-01-06 08:14:34'),
(6, 1, 6, 'read', '2023-01-06 08:14:37', '2023-01-06 08:14:37'),
(7, 1, 7, 'read', '2023-01-06 08:14:41', '2023-01-06 08:14:41'),
(8, 1, 10, 'read', '2023-01-06 08:14:44', '2023-01-06 08:14:44'),
(9, 1, 11, 'read', '2023-01-06 08:14:48', '2023-01-06 08:14:48'),
(10, 1, 12, 'read', '2023-01-06 08:14:51', '2023-01-06 08:14:51'),
(11, 1, 13, 'read', '2023-01-06 08:14:55', '2023-01-06 08:14:55'),
(12, 1, 14, 'read', '2023-01-06 08:14:58', '2023-01-06 08:14:58'),
(13, 1, 15, 'read', '2023-01-06 08:15:06', '2023-01-06 08:15:06'),
(14, 1, 16, 'read', '2023-01-06 08:15:08', '2023-01-06 08:15:08'),
(15, 1, 17, 'read', '2023-01-06 08:15:11', '2023-01-06 08:15:11'),
(16, 1, 18, 'read', '2023-01-06 08:15:14', '2023-01-06 08:15:14'),
(17, 1, 19, 'read', '2023-01-06 08:15:17', '2023-01-06 08:15:17'),
(18, 1, 20, 'read', '2023-01-06 08:15:20', '2023-01-06 08:15:20'),
(19, 1, 21, 'read', '2023-01-06 08:15:22', '2023-01-06 08:15:22'),
(20, 1, 22, 'read', '2023-01-06 08:15:25', '2023-01-06 08:15:25'),
(21, 1, 23, 'read', '2023-01-06 08:15:28', '2023-01-06 08:15:28'),
(22, 1, 24, 'read', '2023-01-06 08:15:31', '2023-01-06 08:15:31'),
(23, 1, 25, 'read', '2023-01-06 08:15:36', '2023-01-06 08:15:36'),
(24, 1, 26, 'read', '2023-01-06 08:15:40', '2023-01-06 08:15:40'),
(25, 1, 27, 'read', '2023-01-06 08:15:43', '2023-01-06 08:15:43'),
(26, 1, 28, 'read', '2023-01-06 08:15:47', '2023-01-06 08:15:47'),
(27, 1, 29, 'read', '2023-01-06 08:15:50', '2023-01-06 08:15:50'),
(28, 2, 1, 'read', '2023-01-06 08:37:24', '2023-01-06 08:37:24'),
(29, 2, 10, 'read', '2023-01-06 08:37:39', '2023-01-06 08:37:39'),
(30, 2, 11, 'read', '2023-01-06 08:37:55', '2023-01-06 08:37:55'),
(31, 2, 12, 'read', '2023-01-06 08:38:00', '2023-01-06 08:38:00'),
(32, 2, 13, 'read', '2023-01-06 08:38:03', '2023-01-06 08:38:03'),
(33, 2, 14, 'read', '2023-01-06 08:38:09', '2023-01-06 08:38:09'),
(34, 2, 15, 'read', '2023-01-06 08:38:18', '2023-01-06 08:38:18'),
(35, 2, 16, 'read', '2023-01-06 08:38:22', '2023-01-06 08:38:22'),
(36, 2, 17, 'read', '2023-01-06 08:38:25', '2023-01-06 08:38:25'),
(37, 2, 18, 'read', '2023-01-06 08:38:28', '2023-01-06 08:38:28'),
(38, 2, 19, 'read', '2023-01-06 08:38:31', '2023-01-06 08:38:31'),
(39, 2, 20, 'read', '2023-01-06 08:38:34', '2023-01-06 08:38:34'),
(40, 2, 21, 'read', '2023-01-06 08:38:37', '2023-01-06 08:38:37'),
(41, 2, 22, 'read', '2023-01-06 08:38:45', '2023-01-06 08:38:45'),
(42, 2, 23, 'read', '2023-01-06 08:38:49', '2023-01-06 08:38:49'),
(43, 2, 24, 'read', '2023-01-06 08:38:51', '2023-01-06 08:38:51'),
(46, 2, 27, 'read', '2023-01-06 08:39:03', '2023-01-06 08:39:03'),
(47, 2, 28, 'read', '2023-01-06 08:39:07', '2023-01-06 08:39:07'),
(48, 2, 29, 'read', '2023-01-06 08:39:10', '2023-01-06 08:39:10'),
(49, 3, 1, 'read', '2023-01-06 10:06:56', '2023-01-06 10:06:56'),
(50, 3, 10, 'read', '2023-01-06 10:07:13', '2023-01-06 10:07:13'),
(51, 3, 11, 'read', '2023-01-06 10:07:25', '2023-01-06 10:07:25'),
(52, 3, 12, 'read', '2023-01-06 10:07:28', '2023-01-06 10:07:28'),
(53, 3, 13, 'read', '2023-01-06 10:07:32', '2023-01-06 10:07:32'),
(54, 3, 14, 'read', '2023-01-06 10:07:38', '2023-01-06 10:07:38'),
(55, 3, 15, 'read', '2023-01-06 10:07:41', '2023-01-06 10:07:41'),
(56, 3, 16, 'read', '2023-01-06 10:07:44', '2023-01-06 10:07:44'),
(57, 3, 17, 'read', '2023-01-06 10:07:47', '2023-01-06 10:07:47'),
(58, 3, 18, 'read', '2023-01-06 10:07:50', '2023-01-06 10:07:50'),
(59, 3, 19, 'read', '2023-01-06 10:07:54', '2023-01-06 10:07:54'),
(60, 3, 20, 'read', '2023-01-06 10:07:58', '2023-01-06 10:07:58'),
(61, 3, 21, 'read', '2023-01-06 10:08:01', '2023-01-06 10:08:01'),
(62, 3, 22, 'read', '2023-01-06 10:08:04', '2023-01-06 10:08:04'),
(63, 3, 23, 'read', '2023-01-06 10:08:07', '2023-01-06 10:08:07'),
(64, 3, 24, 'read', '2023-01-06 10:08:10', '2023-01-06 10:08:10'),
(65, 1, 30, 'read', '2023-01-06 21:26:58', '2023-01-06 21:26:58'),
(66, 1, 31, 'read', '2023-01-06 21:27:02', '2023-01-06 21:27:02'),
(67, 1, 32, 'read', '2023-01-06 21:27:05', '2023-01-06 21:27:05'),
(68, 1, 33, 'read', '2023-01-06 21:27:08', '2023-01-06 21:27:08'),
(69, 3, 30, 'read', '2023-01-06 21:39:00', '2023-01-06 21:39:00'),
(70, 3, 31, 'read', '2023-01-06 21:39:15', '2023-01-06 21:39:15'),
(71, 3, 32, 'read', '2023-01-06 21:39:19', '2023-01-06 21:39:19'),
(72, 3, 33, 'read', '2023-01-06 21:39:23', '2023-01-06 21:39:23'),
(73, 1, 34, 'read', '2023-01-07 20:20:22', '2023-01-07 20:20:22'),
(74, 1, 35, 'read', '2023-01-07 20:20:26', '2023-01-07 20:20:26'),
(75, 1, 36, 'read', '2023-01-07 20:20:29', '2023-01-07 20:20:29'),
(76, 2, 34, 'read', '2023-01-07 20:22:42', '2023-01-07 20:22:42'),
(77, 2, 35, 'read', '2023-01-07 20:22:49', '2023-01-07 20:22:49'),
(78, 2, 36, 'read', '2023-01-07 20:22:52', '2023-01-07 20:22:52'),
(79, 3, 34, 'read', '2023-01-07 20:24:44', '2023-01-07 20:24:44'),
(80, 3, 35, 'read', '2023-01-07 20:24:48', '2023-01-07 20:24:48'),
(81, 3, 36, 'read', '2023-01-07 20:24:53', '2023-01-07 20:24:53'),
(82, 2, 30, 'read', '2023-01-09 11:45:15', '2023-01-09 11:45:15'),
(83, 2, 31, 'read', '2023-01-09 11:45:28', '2023-01-09 11:45:28'),
(84, 2, 33, 'read', '2023-01-09 11:45:38', '2023-01-09 11:45:38'),
(88, 2, 40, 'read', '2023-01-09 12:14:09', '2023-01-09 12:14:09'),
(89, 2, 41, 'read', '2023-01-09 12:14:15', '2023-01-09 12:14:15'),
(90, 2, 42, 'read', '2023-01-09 12:14:19', '2023-01-09 12:14:19'),
(91, 2, 43, 'read', '2023-01-09 12:14:24', '2023-01-09 12:14:24'),
(92, 2, 44, 'read', '2023-01-09 12:14:29', '2023-01-09 12:14:29'),
(93, 2, 46, 'read', '2023-01-09 12:14:33', '2023-01-09 12:14:33'),
(94, 2, 45, 'read', '2023-01-09 12:14:38', '2023-01-09 12:14:38'),
(95, 2, 47, 'read', '2023-01-09 12:14:44', '2023-01-09 12:14:44'),
(106, 1, 64, 'read', '2023-01-10 07:13:54', '2023-01-10 07:13:54'),
(107, 1, 65, 'read', '2023-01-10 07:13:56', '2023-01-10 07:13:56'),
(108, 1, 68, 'read', '2023-01-10 07:14:00', '2023-01-10 07:14:00'),
(109, 1, 69, 'read', '2023-01-10 07:14:02', '2023-01-10 07:14:02'),
(110, 1, 40, 'read', '2023-01-10 07:14:05', '2023-01-10 07:14:05'),
(111, 1, 41, 'read', '2023-01-10 07:14:09', '2023-01-10 07:14:09'),
(112, 1, 42, 'read', '2023-01-10 07:14:12', '2023-01-10 07:14:12'),
(113, 1, 43, 'read', '2023-01-10 07:14:28', '2023-01-10 07:14:28'),
(114, 1, 44, 'read', '2023-01-10 07:14:31', '2023-01-10 07:14:31'),
(115, 1, 45, 'read', '2023-01-10 07:14:34', '2023-01-10 07:14:34'),
(116, 1, 46, 'read', '2023-01-10 07:14:37', '2023-01-10 07:14:37'),
(117, 1, 47, 'read', '2023-01-10 07:14:40', '2023-01-10 07:14:40'),
(118, 1, 62, 'read', '2023-01-10 07:14:43', '2023-01-10 07:14:43'),
(119, 1, 63, 'read', '2023-01-10 07:14:46', '2023-01-10 07:14:46'),
(120, 1, 72, 'read', '2023-01-10 07:14:49', '2023-01-10 07:14:49'),
(121, 1, 73, 'read', '2023-01-10 07:14:52', '2023-01-10 07:14:52'),
(122, 1, 60, 'read', '2023-01-10 07:14:55', '2023-01-10 07:14:55'),
(123, 1, 61, 'read', '2023-01-10 07:14:58', '2023-01-10 07:14:58'),
(124, 1, 70, 'read', '2023-01-10 07:15:01', '2023-01-10 07:15:01'),
(125, 1, 71, 'read', '2023-01-10 07:15:05', '2023-01-10 07:15:05'),
(126, 1, 66, 'read', '2023-01-10 07:15:07', '2023-01-10 07:15:07'),
(127, 1, 67, 'read', '2023-01-10 07:15:10', '2023-01-10 07:15:10'),
(128, 1, 74, 'read', '2023-01-10 07:15:13', '2023-01-10 07:15:13'),
(129, 1, 75, 'read', '2023-01-10 07:15:16', '2023-01-10 07:15:16'),
(130, 2, 64, 'read', '2023-01-10 07:16:15', '2023-01-10 07:16:15'),
(131, 2, 65, 'read', '2023-01-10 07:16:17', '2023-01-10 07:16:17'),
(132, 2, 68, 'read', '2023-01-10 07:16:21', '2023-01-10 07:16:21'),
(133, 2, 69, 'read', '2023-01-10 07:16:24', '2023-01-10 07:16:24'),
(134, 2, 62, 'read', '2023-01-10 07:16:27', '2023-01-10 07:16:27'),
(135, 2, 63, 'read', '2023-01-10 07:16:29', '2023-01-10 07:16:29'),
(136, 2, 72, 'read', '2023-01-10 07:16:32', '2023-01-10 07:16:32'),
(137, 2, 73, 'read', '2023-01-10 07:16:35', '2023-01-10 07:16:35'),
(138, 2, 61, 'read', '2023-01-10 07:16:47', '2023-01-10 07:16:47'),
(139, 2, 70, 'read', '2023-01-10 07:17:27', '2023-01-10 07:17:27'),
(140, 2, 71, 'read', '2023-01-10 07:17:30', '2023-01-10 07:17:30'),
(141, 2, 66, 'read', '2023-01-10 07:17:33', '2023-01-10 07:17:33'),
(142, 2, 67, 'read', '2023-01-10 07:17:36', '2023-01-10 07:17:36'),
(143, 2, 74, 'read', '2023-01-10 07:17:59', '2023-01-10 07:17:59'),
(144, 2, 75, 'read', '2023-01-10 07:18:01', '2023-01-10 07:18:01'),
(145, 1, 76, 'read', '2023-01-10 08:12:03', '2023-01-10 08:12:03'),
(146, 2, 76, 'read', '2023-01-10 08:13:28', '2023-01-10 08:13:28'),
(147, 2, 79, 'read', '2023-01-10 08:45:59', '2023-01-10 08:45:59'),
(148, 2, 77, 'read', '2023-01-10 08:46:02', '2023-01-10 08:46:02'),
(149, 2, 78, 'read', '2023-01-10 08:46:16', '2023-01-10 08:46:16'),
(150, 2, 80, 'read', '2023-01-10 10:29:48', '2023-01-10 10:29:48'),
(151, 1, 80, 'read', '2023-01-10 11:42:51', '2023-01-10 11:42:51'),
(152, 1, 79, 'read', '2023-01-10 11:43:26', '2023-01-10 11:43:26'),
(153, 1, 77, 'read', '2023-01-10 11:43:29', '2023-01-10 11:43:29'),
(154, 1, 78, 'read', '2023-01-10 11:43:32', '2023-01-10 11:43:32'),
(155, 1, 81, 'read', '2023-01-10 11:43:56', '2023-01-10 11:43:56'),
(156, 1, 82, 'read', '2023-01-10 11:43:59', '2023-01-10 11:43:59'),
(157, 1, 83, 'read', '2023-01-10 11:44:02', '2023-01-10 11:44:02'),
(158, 1, 84, 'read', '2023-01-10 11:44:05', '2023-01-10 11:44:05'),
(159, 1, 85, 'read', '2023-01-11 09:22:15', '2023-01-11 09:22:15'),
(160, 1, 86, 'read', '2023-01-11 11:21:26', '2023-01-11 11:21:26'),
(161, 1, 87, 'read', '2023-01-11 11:22:48', '2023-01-11 11:22:48'),
(162, 1, 88, 'read', '2023-01-11 11:26:17', '2023-01-11 11:26:17'),
(163, 1, 89, 'read', '2023-01-11 12:00:09', '2023-01-11 12:00:09'),
(164, 1, 90, 'read', '2023-01-13 10:52:05', '2023-01-13 10:52:05'),
(165, 2, 90, 'read', '2023-01-13 10:52:28', '2023-01-13 10:52:28'),
(166, 1, 91, 'read', '2023-01-16 06:45:39', '2023-01-16 06:45:39'),
(167, 1, 92, 'read', '2023-01-18 13:16:56', '2023-01-18 13:16:56'),
(168, 1, 93, 'read', '2023-01-24 11:06:54', '2023-01-24 11:06:54'),
(169, 1, 94, 'read', '2023-01-25 09:48:33', '2023-01-25 09:48:33'),
(170, 2, 94, 'read', '2023-01-25 09:49:26', '2023-01-25 09:49:26'),
(171, 3, 94, 'read', '2023-01-25 09:49:50', '2023-01-25 09:49:50'),
(172, 1, 95, 'read', '2023-01-27 06:31:43', '2023-01-27 06:31:43'),
(173, 2, 95, 'read', '2023-01-27 06:32:05', '2023-01-27 06:32:05'),
(174, 1, 96, 'read', '2023-01-27 06:56:41', '2023-01-27 06:56:41'),
(175, 1, 97, 'read', '2023-01-27 09:25:45', '2023-01-27 09:25:45'),
(176, 1, 98, 'read', '2023-01-27 09:25:48', '2023-01-27 09:25:48'),
(177, 1, 99, 'read', '2023-01-27 09:25:51', '2023-01-27 09:25:51'),
(178, 1, 100, 'read', '2023-01-27 09:25:53', '2023-01-27 09:25:53'),
(179, 1, 101, 'read', '2023-01-27 09:25:56', '2023-01-27 09:25:56'),
(180, 1, 102, 'read', '2023-01-27 09:25:58', '2023-01-27 09:25:58'),
(181, 1, 103, 'read', '2023-01-28 11:17:07', '2023-01-28 11:17:07'),
(182, 2, 103, 'read', '2023-01-28 11:17:44', '2023-01-28 11:17:44'),
(183, 1, 104, 'read', '2023-01-30 08:59:15', '2023-01-30 08:59:15'),
(184, 1, 105, 'read', '2023-01-30 08:59:19', '2023-01-30 08:59:19'),
(185, 1, 106, 'read', '2023-01-30 08:59:22', '2023-01-30 08:59:22'),
(186, 1, 107, 'read', '2023-01-30 11:11:52', '2023-01-30 11:11:52'),
(187, 1, 108, 'read', '2023-01-30 13:26:45', '2023-01-30 13:26:45'),
(188, 1, 109, 'read', '2023-01-30 13:28:42', '2023-01-30 13:28:42'),
(189, 1, 110, 'read', '2023-01-30 13:28:45', '2023-01-30 13:28:45'),
(190, 1, 111, 'read', '2023-01-30 13:28:48', '2023-01-30 13:28:48'),
(191, 1, 112, 'read', '2023-01-30 13:28:50', '2023-01-30 13:28:50'),
(192, 1, 113, 'read', '2023-02-03 05:37:58', '2023-02-03 05:37:58'),
(193, 1, 114, 'read', '2023-02-03 05:38:02', '2023-02-03 05:38:02'),
(194, 1, 115, 'read', '2023-02-03 05:38:04', '2023-02-03 05:38:04'),
(195, 1, 116, 'read', '2023-02-06 11:21:41', '2023-02-06 11:21:41'),
(196, 1, 118, 'read', '2023-02-06 11:21:44', '2023-02-06 11:21:44'),
(197, 1, 119, 'read', '2023-02-06 11:21:46', '2023-02-06 11:21:46'),
(198, 1, 117, 'read', '2023-02-06 11:21:48', '2023-02-06 11:21:48'),
(199, 1, 120, 'read', '2023-02-06 11:21:50', '2023-02-06 11:21:50'),
(200, 1, 121, 'read', '2023-02-06 11:21:52', '2023-02-06 11:21:52'),
(201, 2, 116, 'read', '2023-02-10 06:24:36', '2023-02-10 06:24:36'),
(202, 2, 118, 'read', '2023-02-10 06:24:40', '2023-02-10 06:24:40'),
(203, 2, 119, 'read', '2023-02-10 06:24:43', '2023-02-10 06:24:43'),
(204, 2, 117, 'read', '2023-02-10 06:24:45', '2023-02-10 06:24:45'),
(205, 2, 120, 'read', '2023-02-10 06:24:47', '2023-02-10 06:24:47'),
(206, 2, 121, 'read', '2023-02-10 06:24:49', '2023-02-10 06:24:49'),
(207, 2, 97, 'read', '2023-02-10 06:25:39', '2023-02-10 06:25:39'),
(208, 2, 98, 'read', '2023-02-10 06:25:42', '2023-02-10 06:25:42'),
(209, 2, 101, 'read', '2023-02-10 06:25:46', '2023-02-10 06:25:46'),
(210, 2, 102, 'read', '2023-02-10 06:25:49', '2023-02-10 06:25:49'),
(211, 2, 104, 'read', '2023-02-10 06:30:43', '2023-02-10 06:30:43'),
(212, 2, 105, 'read', '2023-02-10 06:30:46', '2023-02-10 06:30:46'),
(213, 2, 106, 'read', '2023-02-10 06:30:49', '2023-02-10 06:30:49'),
(214, 2, 99, 'read', '2023-02-10 07:58:20', '2023-02-10 07:58:20'),
(215, 2, 100, 'read', '2023-02-10 07:58:23', '2023-02-10 07:58:23'),
(216, 1, 122, 'read', '2023-02-10 13:45:19', '2023-02-10 13:45:19'),
(217, 2, 122, 'read', '2023-02-10 13:45:40', '2023-02-10 13:45:40'),
(218, 2, 91, 'read', '2023-02-13 08:43:36', '2023-02-13 08:43:36'),
(219, 1, 123, 'read', '2023-02-17 06:58:43', '2023-02-17 06:58:43'),
(220, 2, 123, 'read', '2023-02-17 06:59:18', '2023-02-17 06:59:18'),
(221, 1, 124, 'read', '2023-02-23 05:45:57', '2023-02-23 05:45:57'),
(222, 1, 125, 'read', '2023-02-23 05:46:00', '2023-02-23 05:46:00'),
(223, 1, 126, 'read', '2023-02-23 05:46:02', '2023-02-23 05:46:02'),
(224, 1, 127, 'read', '2023-02-23 05:46:04', '2023-02-23 05:46:04'),
(225, 1, 128, 'read', '2023-02-23 05:46:06', '2023-02-23 05:46:06'),
(226, 1, 129, 'read', '2023-02-23 05:46:08', '2023-02-23 05:46:08'),
(227, 1, 130, 'read', '2023-02-23 05:46:09', '2023-02-23 05:46:09'),
(228, 2, 128, 'read', '2023-02-23 05:46:30', '2023-02-23 05:46:30'),
(229, 2, 129, 'read', '2023-02-23 05:46:33', '2023-02-23 05:46:33'),
(230, 2, 130, 'read', '2023-02-23 05:46:38', '2023-02-23 05:46:38'),
(231, 2, 127, 'read', '2023-02-23 05:46:41', '2023-02-23 05:46:41'),
(232, 2, 126, 'read', '2023-02-23 05:46:43', '2023-02-23 05:46:43'),
(233, 2, 125, 'read', '2023-02-23 05:46:47', '2023-02-23 05:46:47'),
(234, 2, 124, 'read', '2023-02-23 05:46:50', '2023-02-23 05:46:50'),
(235, 1, 131, 'read', '2023-03-06 12:04:34', '2023-03-06 12:04:34'),
(236, 1, 132, 'read', '2023-03-06 12:04:36', '2023-03-06 12:04:36'),
(237, 1, 133, 'read', '2023-03-06 12:04:37', '2023-03-06 12:04:37'),
(238, 2, 131, 'read', '2023-03-06 12:04:59', '2023-03-06 12:04:59'),
(239, 2, 133, 'read', '2023-03-06 12:05:02', '2023-03-06 12:05:02'),
(240, 2, 132, 'read', '2023-03-06 12:05:04', '2023-03-06 12:05:04'),
(241, 1, 134, 'read', '2023-03-16 06:50:29', '2023-03-16 06:50:29'),
(242, 1, 135, 'read', '2023-03-16 06:50:32', '2023-03-16 06:50:32'),
(243, 1, 136, 'read', '2023-03-16 06:50:35', '2023-03-16 06:50:35'),
(244, 1, 137, 'read', '2023-03-16 06:50:37', '2023-03-16 06:50:37'),
(245, 1, 138, 'read', '2023-03-16 06:50:39', '2023-03-16 06:50:39'),
(246, 1, 140, 'read', '2023-03-16 11:55:22', '2023-03-16 11:55:22'),
(247, 1, 141, 'read', '2023-03-16 11:55:25', '2023-03-16 11:55:25'),
(248, 1, 141, 'read', '2023-03-16 11:55:27', '2023-03-16 11:55:27'),
(249, 1, 142, 'read', '2023-03-16 11:55:31', '2023-03-16 11:55:31'),
(250, 1, 139, 'read', '2023-03-16 11:55:34', '2023-03-16 11:55:34'),
(251, 1, 143, 'read', '2023-05-03 08:41:59', '2023-05-03 08:41:59'),
(252, 2, 32, 'read', '2023-05-04 11:01:13', '2023-05-04 11:01:13'),
(253, 1, 144, 'read', '2023-05-25 07:13:58', '2023-05-25 07:13:58'),
(254, 1, 145, 'read', '2023-05-29 08:23:04', '2023-05-29 08:23:04'),
(255, 1, 146, 'read', '2023-05-29 08:23:07', '2023-05-29 08:23:07'),
(256, 1, 147, 'read', '2023-05-29 08:23:10', '2023-05-29 08:23:10'),
(257, 1, 148, 'read', '2023-05-29 08:29:48', '2023-05-29 08:29:48'),
(258, 1, 149, 'read', '2023-05-29 08:29:50', '2023-05-29 08:29:50'),
(259, 1, 150, 'read', '2023-05-29 08:29:51', '2023-05-29 08:29:51'),
(260, 1, 151, 'read', '2023-05-29 08:41:48', '2023-05-29 08:41:48'),
(261, 1, 152, 'read', '2023-05-29 08:41:50', '2023-05-29 08:41:50'),
(262, 1, 153, 'read', '2023-05-29 08:41:52', '2023-05-29 08:41:52'),
(263, 1, 154, 'read', '2023-06-16 11:25:47', '2023-06-16 11:25:47'),
(264, 2, 154, 'read', '2023-06-16 11:26:01', '2023-06-16 11:26:01'),
(267, 1, 155, 'read', '2023-07-17 07:56:41', '2023-07-17 07:56:41'),
(268, 1, 156, 'read', '2023-07-17 07:56:43', '2023-07-17 07:56:43'),
(269, 1, 157, 'read', '2023-07-17 07:56:46', '2023-07-17 07:56:46'),
(270, 1, 158, 'read', '2023-07-17 07:56:48', '2023-07-17 07:56:48'),
(271, 1, 159, 'read', '2023-08-10 11:06:31', '2023-08-10 11:06:31'),
(272, 2, 159, 'read', '2023-08-10 11:06:55', '2023-08-10 11:06:55'),
(273, 2, 25, 'read', '2023-08-15 05:57:00', '2023-08-15 05:57:00'),
(274, 2, 140, 'read', '2023-08-15 05:57:33', '2023-08-15 05:57:33'),
(275, 2, 141, 'read', '2023-08-15 05:57:36', '2023-08-15 05:57:36'),
(276, 2, 142, 'read', '2023-08-15 05:57:39', '2023-08-15 05:57:39'),
(277, 2, 134, 'read', '2023-08-15 07:18:45', '2023-08-15 07:18:45'),
(278, 2, 135, 'read', '2023-08-15 07:18:48', '2023-08-15 07:18:48'),
(279, 2, 136, 'read', '2023-08-15 07:18:52', '2023-08-15 07:18:52'),
(280, 2, 137, 'read', '2023-08-15 07:18:55', '2023-08-15 07:18:55'),
(281, 2, 138, 'read', '2023-08-15 07:18:58', '2023-08-15 07:18:58'),
(282, 2, 144, 'read', '2023-08-15 07:19:01', '2023-08-15 07:19:01'),
(283, 1, 160, 'read', '2023-08-15 09:38:42', '2023-08-15 09:38:42'),
(284, 1, 161, 'read', '2023-08-15 14:18:25', '2023-08-15 14:18:25'),
(285, 1, 162, 'read', '2023-09-04 02:16:40', '2023-09-04 02:16:40'),
(286, 1, 163, 'read', '2023-09-04 02:16:43', '2023-09-04 02:16:43'),
(287, 4, 1, 'read', '2023-09-20 09:32:30', '2023-09-20 09:32:30'),
(288, 4, 94, 'read', '2023-09-20 09:32:47', '2023-09-20 09:32:47'),
(289, 4, 122, 'read', '2023-09-20 09:32:59', '2023-09-20 09:32:59'),
(290, 4, 2, 'read', '2023-09-20 09:33:42', '2023-09-20 09:33:42'),
(291, 4, 3, 'read', '2023-09-20 09:34:52', '2023-09-20 09:34:52'),
(292, 4, 7, 'read', '2023-09-20 09:36:25', '2023-09-20 09:36:25'),
(293, 4, 81, 'read', '2023-09-20 09:36:40', '2023-09-20 09:36:40'),
(294, 4, 82, 'read', '2023-09-20 09:36:50', '2023-09-20 09:36:50'),
(295, 4, 83, 'read', '2023-09-20 09:37:02', '2023-09-20 09:37:02'),
(296, 4, 84, 'read', '2023-09-20 09:37:17', '2023-09-20 09:37:17'),
(297, 4, 108, 'read', '2023-09-20 09:37:56', '2023-09-20 09:37:56'),
(298, 4, 109, 'read', '2023-09-20 09:38:09', '2023-09-20 09:38:09'),
(299, 4, 110, 'read', '2023-09-20 09:38:17', '2023-09-20 09:38:17'),
(300, 4, 111, 'read', '2023-09-20 09:38:23', '2023-09-20 09:38:23'),
(301, 4, 112, 'read', '2023-09-20 09:38:29', '2023-09-20 09:38:29'),
(302, 4, 30, 'read', '2023-09-20 09:52:29', '2023-09-20 09:52:29'),
(303, 4, 31, 'read', '2023-09-20 09:52:36', '2023-09-20 09:52:36'),
(304, 4, 10, 'read', '2023-09-20 09:52:48', '2023-09-20 09:52:48'),
(305, 4, 11, 'read', '2023-09-20 09:52:52', '2023-09-20 09:52:52'),
(306, 4, 12, 'read', '2023-09-20 09:52:55', '2023-09-20 09:52:55'),
(307, 4, 13, 'read', '2023-09-20 09:52:59', '2023-09-20 09:52:59'),
(308, 4, 14, 'read', '2023-09-20 09:53:02', '2023-09-20 09:53:02'),
(309, 4, 40, 'read', '2023-09-20 09:53:05', '2023-09-20 09:53:05'),
(310, 4, 41, 'read', '2023-09-20 09:53:09', '2023-09-20 09:53:09'),
(311, 4, 42, 'read', '2023-09-20 09:53:12', '2023-09-20 09:53:12'),
(312, 4, 43, 'read', '2023-09-20 09:53:15', '2023-09-20 09:53:15'),
(313, 4, 44, 'read', '2023-09-20 09:53:18', '2023-09-20 09:53:18'),
(314, 4, 45, 'read', '2023-09-20 09:53:21', '2023-09-20 09:53:21'),
(315, 4, 46, 'read', '2023-09-20 09:53:25', '2023-09-20 09:53:25'),
(316, 4, 47, 'read', '2023-09-20 09:53:28', '2023-09-20 09:53:28'),
(317, 4, 27, 'read', '2023-09-20 09:53:47', '2023-09-20 09:53:47'),
(318, 4, 92, 'read', '2023-09-20 09:53:51', '2023-09-20 09:53:51'),
(319, 4, 16, 'read', '2023-09-20 09:53:54', '2023-09-20 09:53:54'),
(320, 4, 64, 'read', '2023-09-20 09:53:56', '2023-09-20 09:53:56'),
(321, 4, 65, 'read', '2023-09-20 09:53:59', '2023-09-20 09:53:59'),
(322, 4, 76, 'read', '2023-09-20 09:54:02', '2023-09-20 09:54:02'),
(323, 4, 80, 'read', '2023-09-20 09:54:06', '2023-09-20 09:54:06'),
(324, 4, 159, 'read', '2023-09-20 09:54:09', '2023-09-20 09:54:09'),
(325, 4, 148, 'read', '2023-09-20 09:54:39', '2023-09-20 09:54:39'),
(326, 4, 149, 'read', '2023-09-20 09:54:44', '2023-09-20 09:54:44'),
(327, 4, 150, 'read', '2023-09-20 09:54:47', '2023-09-20 09:54:47'),
(328, 4, 15, 'read', '2023-09-20 09:54:50', '2023-09-20 09:54:50'),
(329, 4, 62, 'read', '2023-09-20 09:55:03', '2023-09-20 09:55:03'),
(330, 4, 63, 'read', '2023-09-20 09:55:06', '2023-09-20 09:55:06'),
(331, 4, 77, 'read', '2023-09-20 09:55:09', '2023-09-20 09:55:09'),
(332, 4, 95, 'read', '2023-09-20 09:55:13', '2023-09-20 09:55:13'),
(333, 4, 18, 'read', '2023-09-20 09:56:24', '2023-09-20 09:56:24'),
(334, 4, 68, 'read', '2023-09-20 09:56:27', '2023-09-20 09:56:27'),
(335, 4, 69, 'read', '2023-09-20 09:56:30', '2023-09-20 09:56:30'),
(336, 4, 79, 'read', '2023-09-20 09:56:33', '2023-09-20 09:56:33'),
(337, 4, 93, 'read', '2023-09-20 09:56:37', '2023-09-20 09:56:37'),
(338, 4, 97, 'read', '2023-09-20 09:56:40', '2023-09-20 09:56:40'),
(339, 4, 98, 'read', '2023-09-20 09:56:43', '2023-09-20 09:56:43'),
(340, 4, 99, 'read', '2023-09-20 09:56:46', '2023-09-20 09:56:46'),
(341, 4, 100, 'read', '2023-09-20 09:56:49', '2023-09-20 09:56:49'),
(342, 4, 101, 'read', '2023-09-20 09:56:53', '2023-09-20 09:56:53'),
(343, 4, 102, 'read', '2023-09-20 09:56:57', '2023-09-20 09:56:57'),
(344, 4, 20, 'read', '2023-09-20 09:57:02', '2023-09-20 09:57:02'),
(345, 4, 72, 'read', '2023-09-20 09:57:05', '2023-09-20 09:57:05'),
(346, 4, 73, 'read', '2023-09-20 09:57:08', '2023-09-20 09:57:08'),
(347, 4, 86, 'read', '2023-09-20 09:57:10', '2023-09-20 09:57:10'),
(348, 4, 87, 'read', '2023-09-20 09:57:13', '2023-09-20 09:57:13'),
(349, 4, 88, 'read', '2023-09-20 09:57:25', '2023-09-20 09:57:25'),
(350, 4, 89, 'read', '2023-09-20 09:57:28', '2023-09-20 09:57:28'),
(351, 4, 32, 'read', '2023-09-20 09:57:37', '2023-09-20 09:57:37'),
(352, 4, 33, 'read', '2023-09-20 09:57:40', '2023-09-20 09:57:40'),
(353, 4, 60, 'read', '2023-09-20 09:57:43', '2023-09-20 09:57:43'),
(354, 4, 61, 'read', '2023-09-20 09:57:46', '2023-09-20 09:57:46'),
(355, 4, 90, 'read', '2023-09-20 09:57:49', '2023-09-20 09:57:49'),
(356, 4, 103, 'read', '2023-09-20 09:57:52', '2023-09-20 09:57:52'),
(357, 4, 143, 'read', '2023-09-20 09:57:55', '2023-09-20 09:57:55'),
(358, 4, 107, 'read', '2023-09-20 09:58:02', '2023-09-20 09:58:02'),
(359, 4, 19, 'read', '2023-09-20 09:58:11', '2023-09-20 09:58:11'),
(360, 4, 70, 'read', '2023-09-20 09:58:14', '2023-09-20 09:58:14'),
(361, 4, 71, 'read', '2023-09-20 09:58:17', '2023-09-20 09:58:17'),
(362, 4, 123, 'read', '2023-09-20 09:58:20', '2023-09-20 09:58:20'),
(363, 4, 131, 'read', '2023-09-20 09:58:23', '2023-09-20 09:58:23'),
(364, 4, 132, 'read', '2023-09-20 09:58:26', '2023-09-20 09:58:26'),
(365, 4, 133, 'read', '2023-09-20 09:58:29', '2023-09-20 09:58:29'),
(366, 4, 124, 'read', '2023-09-20 09:58:33', '2023-09-20 09:58:33'),
(367, 4, 125, 'read', '2023-09-20 09:58:36', '2023-09-20 09:58:36'),
(368, 4, 126, 'read', '2023-09-20 09:58:39', '2023-09-20 09:58:39'),
(369, 4, 127, 'read', '2023-09-20 09:58:42', '2023-09-20 09:58:42'),
(370, 4, 128, 'read', '2023-09-20 09:58:45', '2023-09-20 09:58:45'),
(371, 4, 129, 'read', '2023-09-20 09:58:48', '2023-09-20 09:58:48'),
(372, 4, 130, 'read', '2023-09-20 09:58:51', '2023-09-20 09:58:51'),
(373, 4, 134, 'read', '2023-09-20 09:59:01', '2023-09-20 09:59:01'),
(374, 4, 135, 'read', '2023-09-20 09:59:05', '2023-09-20 09:59:05'),
(375, 4, 136, 'read', '2023-09-20 09:59:08', '2023-09-20 09:59:08'),
(376, 4, 137, 'read', '2023-09-20 09:59:11', '2023-09-20 09:59:11'),
(377, 4, 138, 'read', '2023-09-20 09:59:14', '2023-09-20 09:59:14'),
(378, 4, 144, 'read', '2023-09-20 09:59:21', '2023-09-20 09:59:21'),
(379, 4, 117, 'read', '2023-09-20 09:59:24', '2023-09-20 09:59:24'),
(380, 4, 120, 'read', '2023-09-20 09:59:27', '2023-09-20 09:59:27'),
(381, 4, 121, 'read', '2023-09-20 09:59:31', '2023-09-20 09:59:31'),
(382, 4, 17, 'read', '2023-09-20 09:59:34', '2023-09-20 09:59:34'),
(383, 4, 66, 'read', '2023-09-20 09:59:38', '2023-09-20 09:59:38'),
(384, 4, 67, 'read', '2023-09-20 09:59:41', '2023-09-20 09:59:41'),
(385, 4, 78, 'read', '2023-09-20 09:59:43', '2023-09-20 09:59:43'),
(386, 4, 91, 'read', '2023-09-20 09:59:46', '2023-09-20 09:59:46'),
(387, 4, 154, 'read', '2023-09-20 09:59:49', '2023-09-20 09:59:49'),
(388, 4, 34, 'read', '2023-09-20 09:59:52', '2023-09-20 09:59:52'),
(389, 4, 35, 'read', '2023-09-20 09:59:55', '2023-09-20 09:59:55'),
(390, 4, 36, 'read', '2023-09-20 09:59:58', '2023-09-20 09:59:58'),
(391, 4, 145, 'read', '2023-09-20 10:00:03', '2023-09-20 10:00:03'),
(392, 4, 146, 'read', '2023-09-20 10:00:06', '2023-09-20 10:00:06'),
(393, 4, 147, 'read', '2023-09-20 10:00:09', '2023-09-20 10:00:09'),
(394, 4, 140, 'read', '2023-09-20 10:00:12', '2023-09-20 10:00:12'),
(395, 4, 141, 'read', '2023-09-20 10:00:15', '2023-09-20 10:00:15'),
(396, 4, 142, 'read', '2023-09-20 10:00:19', '2023-09-20 10:00:19'),
(398, 4, 21, 'read', '2023-09-20 10:01:13', '2023-09-20 10:01:13'),
(399, 4, 74, 'read', '2023-09-20 10:01:27', '2023-09-20 10:01:27'),
(400, 4, 75, 'read', '2023-09-20 10:01:31', '2023-09-20 10:01:31'),
(401, 4, 85, 'read', '2023-09-20 10:01:34', '2023-09-20 10:01:34'),
(402, 4, 162, 'read', '2023-09-20 10:01:37', '2023-09-20 10:01:37'),
(403, 4, 160, 'read', '2023-09-20 10:01:42', '2023-09-20 10:01:42'),
(404, 4, 163, 'read', '2023-09-20 10:01:48', '2023-09-20 10:01:48'),
(405, 4, 25, 'read', '2023-09-20 10:01:54', '2023-09-20 10:01:54'),
(406, 4, 104, 'read', '2023-09-20 10:02:01', '2023-09-20 10:02:01'),
(407, 4, 105, 'read', '2023-09-20 10:02:03', '2023-09-20 10:02:03'),
(408, 4, 106, 'read', '2023-09-20 10:02:06', '2023-09-20 10:02:06'),
(409, 4, 22, 'read', '2023-09-20 10:02:10', '2023-09-20 10:02:10'),
(410, 4, 23, 'read', '2023-09-20 10:02:16', '2023-09-20 10:02:16'),
(411, 4, 24, 'read', '2023-09-20 10:02:19', '2023-09-20 10:02:19'),
(412, 4, 113, 'read', '2023-09-20 10:02:22', '2023-09-20 10:02:22'),
(413, 4, 114, 'read', '2023-09-20 10:02:25', '2023-09-20 10:02:25'),
(414, 4, 115, 'read', '2023-09-20 10:02:28', '2023-09-20 10:02:28'),
(415, 1, 164, 'read', '2023-09-22 09:40:18', '2023-09-22 09:40:18'),
(416, 4, 164, 'read', '2023-09-22 09:41:00', '2023-09-22 09:41:00'),
(417, 5, 27, 'read', '2023-11-26 18:16:39', '2023-11-26 18:16:39'),
(418, 5, 1, 'read', '2023-11-26 18:16:59', '2023-11-26 18:16:59'),
(419, 5, 94, 'read', '2023-11-26 18:17:13', '2023-11-26 18:17:13'),
(420, 5, 122, 'read', '2023-11-26 18:17:24', '2023-11-26 18:17:24'),
(421, 5, 2, 'read', '2023-11-26 18:18:07', '2023-11-26 18:18:07'),
(422, 5, 60, 'read', '2023-11-26 18:18:54', '2023-11-26 18:18:54'),
(423, 5, 16, 'read', '2023-11-26 18:19:00', '2023-11-26 18:19:00'),
(424, 5, 80, 'read', '2023-11-26 18:19:14', '2023-11-26 18:19:14'),
(425, 5, 18, 'read', '2023-11-26 18:19:24', '2023-11-26 18:19:24'),
(426, 5, 97, 'read', '2023-11-26 18:19:33', '2023-11-26 18:19:33'),
(427, 5, 100, 'read', '2023-11-26 18:19:42', '2023-11-26 18:19:42'),
(428, 5, 102, 'read', '2023-11-26 18:19:55', '2023-11-26 18:19:55'),
(429, 5, 10, 'read', '2023-11-26 18:20:00', '2023-11-26 18:20:00'),
(430, 5, 11, 'read', '2023-11-26 18:20:03', '2023-11-26 18:20:03'),
(431, 5, 12, 'read', '2023-11-26 18:20:06', '2023-11-26 18:20:06'),
(432, 5, 13, 'read', '2023-11-26 18:20:12', '2023-11-26 18:20:12'),
(433, 5, 14, 'read', '2023-11-26 18:20:18', '2023-11-26 18:20:18'),
(434, 5, 28, 'read', '2023-11-26 18:20:26', '2023-11-26 18:20:26'),
(435, 5, 148, 'read', '2023-11-26 18:20:31', '2023-11-26 18:20:31'),
(436, 5, 15, 'read', '2023-11-26 18:20:37', '2023-11-26 18:20:37'),
(437, 5, 95, 'read', '2023-11-26 18:20:42', '2023-11-26 18:20:42'),
(438, 5, 20, 'read', '2023-11-26 18:20:47', '2023-11-26 18:20:47'),
(439, 5, 87, 'read', '2023-11-26 18:20:51', '2023-11-26 18:20:51'),
(440, 5, 88, 'read', '2023-11-26 18:20:55', '2023-11-26 18:20:55'),
(441, 5, 29, 'read', '2023-11-26 18:21:00', '2023-11-26 18:21:00'),
(442, 5, 103, 'read', '2023-11-26 18:21:11', '2023-11-26 18:21:11'),
(443, 5, 3, 'read', '2023-11-26 18:21:22', '2023-11-26 18:21:22'),
(444, 5, 116, 'read', '2023-11-26 18:21:31', '2023-11-26 18:21:31'),
(445, 5, 19, 'read', '2023-11-26 18:21:36', '2023-11-26 18:21:36'),
(446, 5, 131, 'read', '2023-11-26 18:21:41', '2023-11-26 18:21:41'),
(447, 5, 124, 'read', '2023-11-26 18:21:46', '2023-11-26 18:21:46'),
(448, 5, 125, 'read', '2023-11-26 18:21:51', '2023-11-26 18:21:51'),
(449, 5, 128, 'read', '2023-11-26 18:21:56', '2023-11-26 18:21:56'),
(450, 5, 155, 'read', '2023-11-26 18:22:01', '2023-11-26 18:22:01'),
(451, 5, 158, 'read', '2023-11-26 18:22:16', '2023-11-26 18:22:16'),
(452, 5, 134, 'read', '2023-11-26 18:22:27', '2023-11-26 18:22:27'),
(453, 5, 138, 'read', '2023-11-26 18:22:39', '2023-11-26 18:22:39'),
(454, 5, 117, 'read', '2023-11-26 18:22:59', '2023-11-26 18:22:59'),
(455, 5, 108, 'read', '2023-11-26 18:23:12', '2023-11-26 18:23:12'),
(456, 5, 109, 'read', '2023-11-26 18:23:23', '2023-11-26 18:23:23'),
(457, 5, 112, 'read', '2023-11-26 18:23:37', '2023-11-26 18:23:37'),
(458, 5, 17, 'read', '2023-11-26 18:23:48', '2023-11-26 18:23:48'),
(459, 5, 91, 'read', '2023-11-26 18:24:02', '2023-11-26 18:24:02'),
(460, 5, 140, 'read', '2023-11-26 18:25:06', '2023-11-26 18:25:06'),
(461, 5, 7, 'read', '2023-11-26 18:25:21', '2023-11-26 18:25:21'),
(462, 5, 81, 'read', '2023-11-26 18:25:30', '2023-11-26 18:25:30'),
(463, 5, 26, 'read', '2023-11-26 18:25:41', '2023-11-26 18:25:41'),
(464, 5, 151, 'read', '2023-11-26 18:26:02', '2023-11-26 18:26:02'),
(465, 5, 21, 'read', '2023-11-26 18:26:17', '2023-11-26 18:26:17'),
(466, 5, 162, 'read', '2023-11-26 18:26:29', '2023-11-26 18:26:29'),
(467, 5, 160, 'read', '2023-11-26 18:26:49', '2023-11-26 18:26:49'),
(468, 5, 163, 'read', '2023-11-26 18:27:06', '2023-11-26 18:27:06'),
(469, 5, 25, 'read', '2023-11-26 18:27:22', '2023-11-26 18:27:22'),
(470, 5, 104, 'read', '2023-11-26 18:27:32', '2023-11-26 18:27:32'),
(471, 5, 22, 'read', '2023-11-26 18:27:43', '2023-11-26 18:27:43'),
(472, 5, 23, 'read', '2023-11-26 18:28:04', '2023-11-26 18:28:04'),
(473, 5, 24, 'read', '2023-11-26 18:28:14', '2023-11-26 18:28:14'),
(474, 5, 143, 'read', '2023-11-26 18:29:46', '2023-11-26 18:29:46'),
(475, 1, 165, 'read', '2024-04-24 06:45:18', '2024-04-24 06:45:18'),
(476, 4, 165, 'read', '2024-04-24 06:45:33', '2024-04-24 06:45:33'),
(477, 1, 166, 'read', '2024-04-24 12:51:49', '2024-04-24 12:51:49'),
(478, 1, 167, 'read', '2024-04-24 12:51:53', '2024-04-24 12:51:53'),
(479, 1, 168, 'read', '2024-04-24 12:51:55', '2024-04-24 12:51:55'),
(480, 1, 169, 'read', '2024-04-26 07:16:50', '2024-04-26 07:16:50'),
(481, 6, 122, 'read', '2024-06-03 05:30:57', '2024-06-03 05:30:57'),
(482, 6, 1, 'read', '2024-06-03 05:31:11', '2024-06-03 05:31:11'),
(483, 6, 25, 'read', '2024-06-03 05:31:49', '2024-06-03 05:31:49'),
(484, 6, 166, 'read', '2024-06-03 05:32:11', '2024-06-03 05:32:11'),
(485, 6, 167, 'read', '2024-06-03 05:32:23', '2024-06-03 05:32:23'),
(486, 6, 34, 'read', '2024-06-03 05:33:16', '2024-06-03 05:33:16'),
(487, 6, 35, 'read', '2024-06-03 05:33:28', '2024-06-03 05:33:28'),
(488, 6, 36, 'read', '2024-06-03 05:33:36', '2024-06-03 05:33:36');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE IF NOT EXISTS `settings` (
  `id` int(11) NOT NULL,
  `logo_color` varchar(255) DEFAULT NULL,
  `logo_white` varchar(255) DEFAULT NULL,
  `mobile_logo_small` varchar(255) DEFAULT NULL,
  `mobile_logo_large` varchar(255) DEFAULT NULL,
  `section1_text` varchar(255) DEFAULT NULL,
  `section1_description` varchar(255) DEFAULT NULL,
  `email1` varchar(100) DEFAULT NULL,
  `email2` varchar(100) DEFAULT NULL,
  `address1` varchar(255) DEFAULT NULL,
  `address2` varchar(255) DEFAULT NULL,
  `contact_no` varchar(20) DEFAULT NULL,
  `map_address` text,
  `twitter_link` varchar(255) DEFAULT NULL,
  `facebook_link` varchar(255) DEFAULT NULL,
  `youtube_link` varchar(255) DEFAULT NULL,
  `instagram_link` varchar(255) DEFAULT NULL,
  `andriod_app_link` varchar(255) DEFAULT NULL,
  `ios_app_link` varchar(255) DEFAULT NULL,
  `copyright_text` varchar(255) DEFAULT NULL,
  `organization_name` varchar(255) DEFAULT NULL,
  `status` tinyint(4) DEFAULT '1',
  `isDeleted` tinyint(4) DEFAULT '0',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `logo_color`, `logo_white`, `mobile_logo_small`, `mobile_logo_large`, `section1_text`, `section1_description`, `email1`, `email2`, `address1`, `address2`, `contact_no`, `map_address`, `twitter_link`, `facebook_link`, `youtube_link`, `instagram_link`, `andriod_app_link`, `ios_app_link`, `copyright_text`, `organization_name`, `status`, `isDeleted`, `createdAt`, `updatedAt`) VALUES
(1, 'uploads/admin/setting/1675077209.202-kpcta_logo_new.png', 'uploads/admin/setting/1675077209.203-kpcta_logo_new.png', NULL, 'uploads/admin/setting/1675077209.203-kpcta_logo_new.png', 'Tourism in KP', '', 'info@kptourism.com', 'support@kptourism.com', 'Qayyum Stadium Saddar, Peshawar, KP, Pakistan', '', '111-1111111', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3307.975538211935!2d71.5315813754229!3d33.99316207317938!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x38d91724d6c67fe9%3A0xd665bf07e21c63fd!2sKP%20Culture%20%26%20Tourism%20Authority!5e0!3m2!1sen!2s!4v1685435236184!5m2!1sen!2s', 'https://twitter.com/kptourism', 'https://facebook.com/kptourism', 'https://www.youtube.com/@tourismkp', 'https://www.instagram.com/kptourism', '', '', 'KPCTA Govt. of KP', 'KPCTA', 1, 0, '2022-12-22 00:00:00', '2023-05-30 08:43:57');

-- --------------------------------------------------------

--
-- Table structure for table `setting_images`
--

CREATE TABLE IF NOT EXISTS `setting_images` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `image_url` varchar(255) NOT NULL,
  `type` enum('image','section1','section2','section3','section4','section5') DEFAULT 'image',
  `status` tinyint(4) DEFAULT '1',
  `isDeleted` tinyint(4) DEFAULT '0',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `uuid` char(36) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `mobile_no` varchar(255) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `profile_image_thumb` varchar(255) DEFAULT NULL,
  `background_image` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `is_approved` tinyint(4) DEFAULT NULL,
  `user_type` enum('admin','admin_editor','admin_reader','user','consultant','guest','seller','tourist') DEFAULT 'user',
  `is_notification` tinyint(1) NOT NULL DEFAULT '1',
  `is_seller` enum('pending','approved') DEFAULT NULL,
  `is_tourist` enum('pending','approved') DEFAULT NULL,
  `register_from` varchar(10) DEFAULT 'site',
  `provider` varchar(20) NOT NULL DEFAULT 'local',
  `token` varchar(255) DEFAULT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `mobile_token` varchar(255) DEFAULT NULL,
  `reset_mobile_token` varchar(255) DEFAULT NULL,
  `mobile_device_token` varchar(255) DEFAULT NULL,
  `verify_token` varchar(255) DEFAULT NULL,
  `verify_otp` varchar(255) DEFAULT NULL,
  `is_active` tinyint(4) DEFAULT '0',
  `last_login` datetime DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `cnic` varchar(20) DEFAULT NULL,
  `licence_no` varchar(50) DEFAULT NULL,
  `product_desc` varchar(500) DEFAULT NULL,
  `status` tinyint(4) DEFAULT NULL,
  `about` text,
  `isDeleted` tinyint(4) DEFAULT '0',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=548 DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `uuid`, `username`, `password`, `email`, `name`, `mobile_no`, `profile_image`, `profile_image_thumb`, `background_image`, `gender`, `country`, `city`, `is_approved`, `user_type`, `is_notification`, `is_seller`, `is_tourist`, `register_from`, `provider`, `token`, `reset_token`, `mobile_token`, `reset_mobile_token`, `mobile_device_token`, `verify_token`, `verify_otp`, `is_active`, `last_login`, `company_name`, `address`, `cnic`, `licence_no`, `product_desc`, `status`, `about`, `isDeleted`, `createdAt`, `updatedAt`) VALUES
(1, 1, '8031b743-7867-455d-81ea-4e6b5ccde1bb', 'imranazim99@gmail.com', '$2a$10$oDtSkM8EOls5lpGo/nKQeuDgY.hKoK1V8uHFSQNEdgRshsWl3/.bq', 'imranazim99@gmail.com', 'Imran Azim', '0316-9558584', 'uploads/admin/profile/1679048395.949imi.webp', 'uploads/admin/profile/1679048395.962imi.webp', NULL, 'male', NULL, NULL, NULL, 'admin', 0, NULL, NULL, 'admin', 'local', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2024-06-03 05:59:29', NULL, NULL, NULL, NULL, NULL, 1, 'test', 0, '2022-12-01 00:00:00', '2024-06-03 06:01:06');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_by` (`user_by`),
  ADD KEY `user_for` (`user_for`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role_menus`
--
ALTER TABLE `role_menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `menu_id` (`menu_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `setting_images`
--
ALTER TABLE `setting_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `uuid` (`uuid`),
  ADD KEY `role_id` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `feedbacks`
--
ALTER TABLE `feedbacks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=170;
--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT for table `role_menus`
--
ALTER TABLE `role_menus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=489;
--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `setting_images`
--
ALTER TABLE `setting_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=548;
--
-- Constraints for dumped tables
--

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`user_for`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `role_menus`
--
ALTER TABLE `role_menus`
  ADD CONSTRAINT `role_menus_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `role_menus_ibfk_2` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE NO ACTION ON UPDATE CASCADE;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
