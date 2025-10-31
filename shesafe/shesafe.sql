-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 08, 2025 at 07:17 AM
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
-- Database: `shesafe`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add login', 7, 'add_login'),
(26, 'Can change login', 7, 'change_login'),
(27, 'Can delete login', 7, 'delete_login'),
(28, 'Can view login', 7, 'view_login'),
(29, 'Can add police register', 8, 'add_policeregister'),
(30, 'Can change police register', 8, 'change_policeregister'),
(31, 'Can delete police register', 8, 'delete_policeregister'),
(32, 'Can view police register', 8, 'view_policeregister'),
(33, 'Can add user register', 9, 'add_userregister'),
(34, 'Can change user register', 9, 'change_userregister'),
(35, 'Can delete user register', 9, 'delete_userregister'),
(36, 'Can view user register', 9, 'view_userregister'),
(37, 'Can add safety point', 10, 'add_safetypoint'),
(38, 'Can change safety point', 10, 'change_safetypoint'),
(39, 'Can delete safety point', 10, 'delete_safetypoint'),
(40, 'Can view safety point', 10, 'view_safetypoint'),
(41, 'Can add vehicle', 11, 'add_vehicle'),
(42, 'Can change vehicle', 11, 'change_vehicle'),
(43, 'Can delete vehicle', 11, 'delete_vehicle'),
(44, 'Can view vehicle', 11, 'view_vehicle'),
(45, 'Can add chat message', 12, 'add_chatmessage'),
(46, 'Can change chat message', 12, 'change_chatmessage'),
(47, 'Can delete chat message', 12, 'delete_chatmessage'),
(48, 'Can view chat message', 12, 'view_chatmessage'),
(49, 'Can add emergency request', 13, 'add_emergencyrequest'),
(50, 'Can change emergency request', 13, 'change_emergencyrequest'),
(51, 'Can delete emergency request', 13, 'delete_emergencyrequest'),
(52, 'Can view emergency request', 13, 'view_emergencyrequest'),
(53, 'Can add emergency number', 14, 'add_emergencynumber'),
(54, 'Can change emergency number', 14, 'change_emergencynumber'),
(55, 'Can delete emergency number', 14, 'delete_emergencynumber'),
(56, 'Can view emergency number', 14, 'view_emergencynumber'),
(57, 'Can add chat', 15, 'add_chat'),
(58, 'Can change chat', 15, 'change_chat'),
(59, 'Can delete chat', 15, 'delete_chat'),
(60, 'Can view chat', 15, 'view_chat'),
(61, 'Can add emergency contact', 16, 'add_emergencycontact'),
(62, 'Can change emergency contact', 16, 'change_emergencycontact'),
(63, 'Can delete emergency contact', 16, 'delete_emergencycontact'),
(64, 'Can view emergency contact', 16, 'view_emergencycontact'),
(65, 'Can add emergencyclick', 17, 'add_emergencyclick'),
(66, 'Can change emergencyclick', 17, 'change_emergencyclick'),
(67, 'Can delete emergencyclick', 17, 'delete_emergencyclick'),
(68, 'Can view emergencyclick', 17, 'view_emergencyclick'),
(69, 'Can add complaint', 18, 'add_complaint'),
(70, 'Can change complaint', 18, 'change_complaint'),
(71, 'Can delete complaint', 18, 'delete_complaint'),
(72, 'Can view complaint', 18, 'view_complaint');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$720000$CQrdMq2We3aY1pOpYhHcb5$EZdURXlaCyQ3NKZVF2o6TqlXZ7Di7jZ4gjCOeeSe/N4=', NULL, 1, 'admin', '', '', 'admin@gmail.com', 1, 1, '2025-03-12 07:00:56.702893');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(15, 'myapp', 'chat'),
(12, 'myapp', 'chatmessage'),
(18, 'myapp', 'complaint'),
(17, 'myapp', 'emergencyclick'),
(16, 'myapp', 'emergencycontact'),
(14, 'myapp', 'emergencynumber'),
(13, 'myapp', 'emergencyrequest'),
(7, 'myapp', 'login'),
(8, 'myapp', 'policeregister'),
(10, 'myapp', 'safetypoint'),
(9, 'myapp', 'userregister'),
(11, 'myapp', 'vehicle'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-03-12 05:23:54.595876'),
(2, 'auth', '0001_initial', '2025-03-12 05:23:55.493316'),
(3, 'admin', '0001_initial', '2025-03-12 05:23:55.680801'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-03-12 05:23:55.696435'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-03-12 05:23:55.696435'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-03-12 05:23:55.790178'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-03-12 05:23:55.899535'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-03-12 05:23:55.930793'),
(9, 'auth', '0004_alter_user_username_opts', '2025-03-12 05:23:55.930793'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-03-12 05:23:56.029763'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-03-12 05:23:56.029763'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-03-12 05:23:56.045395'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-03-12 05:23:56.061016'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-03-12 05:23:56.076643'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-03-12 05:23:56.107881'),
(16, 'auth', '0011_update_proxy_permissions', '2025-03-12 05:23:56.123504'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-03-12 05:23:56.139128'),
(18, 'myapp', '0001_initial', '2025-03-12 05:23:56.394889'),
(19, 'sessions', '0001_initial', '2025-03-12 05:23:56.457375'),
(20, 'myapp', '0002_safetypoint_chatmessage_emergencynumber_and_more', '2025-03-13 06:41:11.616469'),
(21, 'myapp', '0003_chat_delete_chatmessage', '2025-03-13 09:09:58.625660'),
(22, 'myapp', '0004_safetypoint_user', '2025-03-14 08:24:15.877260'),
(23, 'myapp', '0005_emergencynumber_is_alerted_and_more', '2025-03-14 09:59:11.213015'),
(24, 'myapp', '0006_remove_emergencyrequest_status', '2025-03-15 09:44:36.863388'),
(25, 'myapp', '0007_remove_safetypoint_latitude_and_more', '2025-03-17 05:27:16.380317'),
(26, 'myapp', '0008_emergencycontact_delete_emergencynumber', '2025-03-17 07:08:59.940425'),
(27, 'myapp', '0009_emergencyclick', '2025-03-17 08:54:30.402906'),
(28, 'myapp', '0010_complaint', '2025-03-18 04:46:24.586980'),
(29, 'myapp', '0011_emergencyrequest_status', '2025-03-18 07:29:35.557184'),
(30, 'myapp', '0012_chat_assigned_officer', '2025-03-18 08:56:52.278077');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('1aeoyy5ozvsg87tfzu3cyhmoxgeiujnc', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1tyOeh:kZonkhWvVwwW-WfvreaaxAM5dJ5MsdOKu8yGALWcSNg', '2025-04-12 05:22:51.322234'),
('7jqrgodhszixey5dnly4926auaumakhz', 'eyJwbmFtZSI6ImxhbHUxMiIsInNsb2dpZCI6MTUsInBvbGljZV9pZCI6NH0:1twDex:eHslHWMXb18XCYoshm08lhTOLjmlCOIS4YdDQFMr3Eo', '2025-04-06 05:14:07.010021'),
('nn99ys0gcxiu0q7klrf2nqn96escjw3b', 'eyJ1bmFtZSI6ImxpbGx5MTIiLCJzbG9naWQiOjMsInVzZXJfaWQiOjF9:1tyTfs:HeRMH_2MAF8jOb8ygfR1PxFduuhzC2FtEO7TGqhZbsg', '2025-04-12 10:44:24.832095'),
('to5p7bj438bsblq5hvmnhlrsdynxrbft', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1u21KK:-FX6sN9zsCz0Hj3d9LyUxSxXdBgA3YftQFJic72V-DI', '2025-04-22 05:16:48.969346');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_chat`
--

CREATE TABLE `myapp_chat` (
  `chat_id` int(11) NOT NULL,
  `date` datetime(6) NOT NULL,
  `message` longtext DEFAULT NULL,
  `reply` longtext DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `assigned_officer_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_chat`
--

INSERT INTO `myapp_chat` (`chat_id`, `date`, `message`, `reply`, `user_id`, `assigned_officer_id`) VALUES
(1, '2025-03-13 09:27:31.526364', 'Hai', 'hlo', 1, NULL),
(2, '2025-03-18 09:08:58.965121', 'nmjnb mj', NULL, 1, 2),
(3, '2025-03-18 09:11:16.100486', 'ghfnbg', 'ok', 1, 2),
(4, '2025-03-18 09:42:11.645693', 'jkoiuy', NULL, 2, 3),
(5, '2025-03-18 09:53:35.259390', 'bhnbvn', NULL, 1, 3);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_complaint`
--

CREATE TABLE `myapp_complaint` (
  `complaint_id` int(11) NOT NULL,
  `date` datetime(6) NOT NULL,
  `complaint` longtext DEFAULT NULL,
  `reply` longtext DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_complaint`
--

INSERT INTO `myapp_complaint` (`complaint_id`, `date`, `complaint`, `reply`, `user_id`) VALUES
(1, '2025-03-18 05:08:50.402801', 'huughj', 'ok', 1),
(2, '2025-03-20 05:16:39.517331', 'bhnhvhnggvn', NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_emergencyclick`
--

CREATE TABLE `myapp_emergencyclick` (
  `click_id` int(11) NOT NULL,
  `reply` varchar(50) DEFAULT NULL,
  `contact_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_emergencyclick`
--

INSERT INTO `myapp_emergencyclick` (`click_id`, `reply`, `contact_id`, `user_id`) VALUES
(1, 'ok', 1, 1),
(2, NULL, 1, 1),
(4, NULL, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_emergencycontact`
--

CREATE TABLE `myapp_emergencycontact` (
  `emergency_id` int(11) NOT NULL,
  `emergency_number` bigint(20) NOT NULL,
  `description` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_emergencycontact`
--

INSERT INTO `myapp_emergencycontact` (`emergency_id`, `emergency_number`, `description`) VALUES
(1, 1111, 'Child Line '),
(6, 2222, 'Women Safety'),
(8, 3333, 'Women Rights and Legal');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_emergencyrequest`
--

CREATE TABLE `myapp_emergencyrequest` (
  `er_id` int(11) NOT NULL,
  `description` longtext NOT NULL,
  `location` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `assigned_officer_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_emergencyrequest`
--

INSERT INTO `myapp_emergencyrequest` (`er_id`, `description`, `location`, `created_at`, `assigned_officer_id`, `user_id`, `status`) VALUES
(2, 'hvfghngvbg', 'pandalam', '2025-03-18 08:37:59.664831', 2, 1, 'Accepted'),
(3, 'help', 'pathanamthitta', '2025-03-20 05:11:15.622436', 3, 2, 'Accepted');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_login`
--

CREATE TABLE `myapp_login` (
  `login_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` longtext NOT NULL,
  `Usertype` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_login`
--

INSERT INTO `myapp_login` (`login_id`, `username`, `password`, `Usertype`) VALUES
(1, 'karthik', 'karthik', 'Police'),
(2, 'unni12', 'unni', 'Police'),
(3, 'lilly12', 'lilly', 'User'),
(4, 'nithin12', 'nithin', 'Police'),
(5, 'karthik12', 'karthik', 'Police'),
(6, 'paru12', 'paru', 'User'),
(7, 'jijo12', 'jijo', 'User'),
(8, 'Nandhana12', 'Nithin', 'User'),
(9, 'akku12', 'jui', 'User'),
(10, 'khj,', 'hmj hn', 'User'),
(11, 'hbn', 'nnnnnnnnnnb', 'User'),
(12, 'jhj', 'jjjjjjjjjjjjjj', 'User'),
(13, 'preetha12', 'yuh', 'User'),
(14, 'jhk', 'ju', 'User'),
(15, 'lalu12', 'lalu', 'Police');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_policeregister`
--

CREATE TABLE `myapp_policeregister` (
  `police_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `login_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_policeregister`
--

INSERT INTO `myapp_policeregister` (`police_id`, `Name`, `phone_number`, `Email`, `Address`, `login_id`) VALUES
(2, 'nithin', 9087567809, 'nithin@gmail.com', 'pandalam', 4),
(3, 'karthik', 9087564323, 'karthik@gmail.com', 'Trivandrum', 5),
(4, 'lalu', 8976542345, 'lalu@gmail.com', 'pandalam', 15);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_safetypoint`
--

CREATE TABLE `myapp_safetypoint` (
  `sp_id` int(11) NOT NULL,
  `location` varchar(255) NOT NULL,
  `is_dangerous` tinyint(1) NOT NULL,
  `description` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_safetypoint`
--

INSERT INTO `myapp_safetypoint` (`sp_id`, `location`, `is_dangerous`, `description`) VALUES
(1, 'pandalam', 1, 'hjuyhhm'),
(2, 'pathanamthitta', 0, 'fvrgdcvg'),
(3, 'kozhenchery', 0, 'safe'),
(4, 'adoor', 0, 'safe'),
(5, 'mannar', 1, 'danger'),
(6, 'muttukudukka', 1, 'ghfh');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_userregister`
--

CREATE TABLE `myapp_userregister` (
  `user_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `login_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_userregister`
--

INSERT INTO `myapp_userregister` (`user_id`, `Name`, `phone_number`, `Email`, `Address`, `login_id`) VALUES
(1, 'lilly', 9087654567, 'lilly@gmail.com', 'pandalam', 3),
(2, 'paru', 8976564390, 'paru@gmail.com', 'pandalam', 6),
(3, 'jijo', 9087564509, 'jijo@gmail.com', 'pandalam', 7),
(4, 'Nandhana', 8909764532, 'nandhana@gmail.com', 'pandalam', 8);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_vehicle`
--

CREATE TABLE `myapp_vehicle` (
  `vehicle_id` int(11) NOT NULL,
  `plate_number` varchar(20) NOT NULL,
  `model` varchar(100) NOT NULL,
  `assigned_officer_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_vehicle`
--

INSERT INTO `myapp_vehicle` (`vehicle_id`, `plate_number`, `model`, `assigned_officer_id`) VALUES
(3, '900', 'car', 2),
(4, '300', 'jeep', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `myapp_chat`
--
ALTER TABLE `myapp_chat`
  ADD PRIMARY KEY (`chat_id`),
  ADD KEY `myapp_chat_user_id_4a684788_fk_myapp_userregister_user_id` (`user_id`),
  ADD KEY `myapp_chat_assigned_officer_id_dccc13b9_fk_myapp_pol` (`assigned_officer_id`);

--
-- Indexes for table `myapp_complaint`
--
ALTER TABLE `myapp_complaint`
  ADD PRIMARY KEY (`complaint_id`),
  ADD KEY `myapp_complaint_user_id_5c342b76_fk_myapp_userregister_user_id` (`user_id`);

--
-- Indexes for table `myapp_emergencyclick`
--
ALTER TABLE `myapp_emergencyclick`
  ADD PRIMARY KEY (`click_id`),
  ADD KEY `myapp_emergencyclick_contact_id_82090e9d_fk_myapp_eme` (`contact_id`),
  ADD KEY `myapp_emergencyclick_user_id_6193226b_fk_myapp_use` (`user_id`);

--
-- Indexes for table `myapp_emergencycontact`
--
ALTER TABLE `myapp_emergencycontact`
  ADD PRIMARY KEY (`emergency_id`);

--
-- Indexes for table `myapp_emergencyrequest`
--
ALTER TABLE `myapp_emergencyrequest`
  ADD PRIMARY KEY (`er_id`),
  ADD KEY `myapp_emergencyreque_assigned_officer_id_22f2ee7a_fk_myapp_pol` (`assigned_officer_id`),
  ADD KEY `myapp_emergencyreque_user_id_7f4513c7_fk_myapp_use` (`user_id`);

--
-- Indexes for table `myapp_login`
--
ALTER TABLE `myapp_login`
  ADD PRIMARY KEY (`login_id`);

--
-- Indexes for table `myapp_policeregister`
--
ALTER TABLE `myapp_policeregister`
  ADD PRIMARY KEY (`police_id`),
  ADD KEY `myapp_policeregister_login_id_31a7cdda_fk_myapp_login_login_id` (`login_id`);

--
-- Indexes for table `myapp_safetypoint`
--
ALTER TABLE `myapp_safetypoint`
  ADD PRIMARY KEY (`sp_id`);

--
-- Indexes for table `myapp_userregister`
--
ALTER TABLE `myapp_userregister`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `myapp_userregister_login_id_61a38354_fk_myapp_login_login_id` (`login_id`);

--
-- Indexes for table `myapp_vehicle`
--
ALTER TABLE `myapp_vehicle`
  ADD PRIMARY KEY (`vehicle_id`),
  ADD UNIQUE KEY `plate_number` (`plate_number`),
  ADD KEY `myapp_vehicle_assigned_officer_id_7703032b_fk_myapp_pol` (`assigned_officer_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `myapp_chat`
--
ALTER TABLE `myapp_chat`
  MODIFY `chat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `myapp_complaint`
--
ALTER TABLE `myapp_complaint`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `myapp_emergencyclick`
--
ALTER TABLE `myapp_emergencyclick`
  MODIFY `click_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `myapp_emergencycontact`
--
ALTER TABLE `myapp_emergencycontact`
  MODIFY `emergency_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `myapp_emergencyrequest`
--
ALTER TABLE `myapp_emergencyrequest`
  MODIFY `er_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `myapp_login`
--
ALTER TABLE `myapp_login`
  MODIFY `login_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `myapp_policeregister`
--
ALTER TABLE `myapp_policeregister`
  MODIFY `police_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `myapp_safetypoint`
--
ALTER TABLE `myapp_safetypoint`
  MODIFY `sp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `myapp_userregister`
--
ALTER TABLE `myapp_userregister`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `myapp_vehicle`
--
ALTER TABLE `myapp_vehicle`
  MODIFY `vehicle_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `myapp_chat`
--
ALTER TABLE `myapp_chat`
  ADD CONSTRAINT `myapp_chat_assigned_officer_id_dccc13b9_fk_myapp_pol` FOREIGN KEY (`assigned_officer_id`) REFERENCES `myapp_policeregister` (`police_id`),
  ADD CONSTRAINT `myapp_chat_user_id_4a684788_fk_myapp_userregister_user_id` FOREIGN KEY (`user_id`) REFERENCES `myapp_userregister` (`user_id`);

--
-- Constraints for table `myapp_complaint`
--
ALTER TABLE `myapp_complaint`
  ADD CONSTRAINT `myapp_complaint_user_id_5c342b76_fk_myapp_userregister_user_id` FOREIGN KEY (`user_id`) REFERENCES `myapp_userregister` (`user_id`);

--
-- Constraints for table `myapp_emergencyclick`
--
ALTER TABLE `myapp_emergencyclick`
  ADD CONSTRAINT `myapp_emergencyclick_contact_id_82090e9d_fk_myapp_eme` FOREIGN KEY (`contact_id`) REFERENCES `myapp_emergencycontact` (`emergency_id`),
  ADD CONSTRAINT `myapp_emergencyclick_user_id_6193226b_fk_myapp_use` FOREIGN KEY (`user_id`) REFERENCES `myapp_userregister` (`user_id`);

--
-- Constraints for table `myapp_emergencyrequest`
--
ALTER TABLE `myapp_emergencyrequest`
  ADD CONSTRAINT `myapp_emergencyreque_assigned_officer_id_22f2ee7a_fk_myapp_pol` FOREIGN KEY (`assigned_officer_id`) REFERENCES `myapp_policeregister` (`police_id`),
  ADD CONSTRAINT `myapp_emergencyreque_user_id_7f4513c7_fk_myapp_use` FOREIGN KEY (`user_id`) REFERENCES `myapp_userregister` (`user_id`);

--
-- Constraints for table `myapp_policeregister`
--
ALTER TABLE `myapp_policeregister`
  ADD CONSTRAINT `myapp_policeregister_login_id_31a7cdda_fk_myapp_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `myapp_login` (`login_id`);

--
-- Constraints for table `myapp_userregister`
--
ALTER TABLE `myapp_userregister`
  ADD CONSTRAINT `myapp_userregister_login_id_61a38354_fk_myapp_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `myapp_login` (`login_id`);

--
-- Constraints for table `myapp_vehicle`
--
ALTER TABLE `myapp_vehicle`
  ADD CONSTRAINT `myapp_vehicle_assigned_officer_id_7703032b_fk_myapp_pol` FOREIGN KEY (`assigned_officer_id`) REFERENCES `myapp_policeregister` (`police_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
