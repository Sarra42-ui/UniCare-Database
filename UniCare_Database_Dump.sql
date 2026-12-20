-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: unicare_course_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `buildings`
--

DROP TABLE IF EXISTS `buildings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `buildings` (
  `building_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `building_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `building_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`building_id`),
  UNIQUE KEY `uq_buildings_code` (`building_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buildings`
--

LOCK TABLES `buildings` WRITE;
/*!40000 ALTER TABLE `buildings` DISABLE KEYS */;
INSERT INTO `buildings` VALUES (1,'DORM-A','East Dormitory','University Campus',1,'2026-12-02 03:50:53'),(2,'DORM-B','West Dormitory','University Campus',1,'2026-12-02 03:50:53');
/*!40000 ALTER TABLE `buildings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `uq_departments_name` (`department_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Domestic Affairs Department','Student affairs and dormitory support','dad@example.edu',1,'2026-12-02 03:50:53'),(2,'Accommodation Department','University accommodation management','accommodation@example.edu',1,'2026-12-02 03:50:53'),(3,'Maintenance Department','Dormitory repair and maintenance','maintenance@example.edu',1,'2026-12-02 03:50:53'),(4,'University Management','University-level administration','management@example.edu',1,'2026-12-02 03:50:53');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report_categories`
--

DROP TABLE IF EXISTS `report_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `report_categories` (
  `category_id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `category_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_sensitive` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uq_report_categories_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report_categories`
--

LOCK TABLES `report_categories` WRITE;
/*!40000 ALTER TABLE `report_categories` DISABLE KEYS */;
INSERT INTO `report_categories` VALUES (1,'Maintenance and Repair','Repairs involving dormitory facilities',0,1),(2,'Roommate and Shared-Living Issues','Concerns involving shared living arrangements',1,1),(3,'Cleanliness and Hygiene','Cleanliness concerns in shared facilities',0,1),(4,'Dormitory Regulations and Conduct','Reports concerning possible rule violations',1,1),(5,'General Dormitory Issues','Other dormitory-related concerns',0,1);
/*!40000 ALTER TABLE `report_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report_statuses`
--

DROP TABLE IF EXISTS `report_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `report_statuses` (
  `status_id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `status_code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_terminal` tinyint(1) NOT NULL DEFAULT '0',
  `display_order` tinyint unsigned NOT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `uq_report_statuses_code` (`status_code`),
  UNIQUE KEY `uq_report_statuses_name` (`status_name`),
  UNIQUE KEY `uq_report_statuses_order` (`display_order`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report_statuses`
--

LOCK TABLES `report_statuses` WRITE;
/*!40000 ALTER TABLE `report_statuses` DISABLE KEYS */;
INSERT INTO `report_statuses` VALUES (1,'SUBMITTED','Submitted',0,1),(2,'UNDER_REVIEW','Under Review',0,2),(3,'MORE_INFO_NEEDED','More Information Needed',0,3),(4,'ASSIGNED','Assigned',0,4),(5,'IN_PROGRESS','In Progress',0,5),(6,'REFERRED','Referred',0,6),(7,'RESOLVED','Resolved',1,7),(8,'CLOSED','Closed',1,8);
/*!40000 ALTER TABLE `report_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `report_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `submitted_by_student_user_id` bigint unsigned NOT NULL,
  `category_id` smallint unsigned NOT NULL,
  `status_id` tinyint unsigned NOT NULL,
  `assigned_to_staff_user_id` bigint unsigned DEFAULT NULL,
  `room_id` bigint unsigned DEFAULT NULL,
  `title` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` enum('low','normal','high','urgent') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `confidentiality_level` enum('standard','restricted') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'standard',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `resolved_at` datetime DEFAULT NULL,
  PRIMARY KEY (`report_id`),
  UNIQUE KEY `uq_reports_reference` (`reference_no`),
  KEY `idx_reports_student_created` (`submitted_by_student_user_id`,`created_at`),
  KEY `idx_reports_status_created` (`status_id`,`created_at`),
  KEY `idx_reports_category_created` (`category_id`,`created_at`),
  KEY `idx_reports_assigned_staff` (`assigned_to_staff_user_id`),
  KEY `idx_reports_room` (`room_id`),
  CONSTRAINT `fk_reports_assigned_staff` FOREIGN KEY (`assigned_to_staff_user_id`) REFERENCES `staff` (`user_id`),
  CONSTRAINT `fk_reports_category` FOREIGN KEY (`category_id`) REFERENCES `report_categories` (`category_id`),
  CONSTRAINT `fk_reports_room` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`),
  CONSTRAINT `fk_reports_status` FOREIGN KEY (`status_id`) REFERENCES `report_statuses` (`status_id`),
  CONSTRAINT `fk_reports_student` FOREIGN KEY (`submitted_by_student_user_id`) REFERENCES `students` (`user_id`),
  CONSTRAINT `chk_reports_resolved_time` CHECK (((`resolved_at` is null) or (`resolved_at` >= `created_at`)))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
INSERT INTO `reports` VALUES (1,'UC-2026-0001',1,1,5,5,1,'Broken air conditioner','The air conditioner in the room is not working and needs inspection.','high','standard','2026-12-02 03:50:53','2026-12-02 03:50:53',NULL),(2,'UC-2026-0002',2,2,2,4,2,'Roommate communication concern','The student requests assistance with a shared-living concern.','normal','restricted','2026-12-02 03:50:53','2026-12-02 03:50:53',NULL),(3,'UC-2026-0003',3,3,1,NULL,3,'Cleanliness issue in shared area','The shared area requires cleaning and follow-up.','normal','standard','2026-12-02 03:50:53','2026-12-02 03:50:53',NULL),(4,'UC-2026-0004',1,4,7,6,1,'Repeated late-night disturbance','A dormitory conduct concern was reviewed and resolved.','high','restricted','2026-12-02 03:50:53','2026-12-02 03:50:53','2026-12-02 03:50:53');
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `role_id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `uq_roles_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Student','University student account'),(2,'DAD Ambassador','Assists students with approved reporting tasks'),(3,'DAD Coordinator','Reviews and assigns student reports'),(4,'DAD Teacher','Supervises student-support matters'),(5,'Maintenance Staff','Handles assigned maintenance requests'),(6,'University Management','Reviews matters within management responsibility'),(7,'System Administrator','Manages technical settings and accounts');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `room_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `building_id` bigint unsigned NOT NULL,
  `room_number` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `floor_number` smallint NOT NULL,
  `room_type` enum('single','double','shared','other') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'shared',
  `capacity` tinyint unsigned NOT NULL,
  `room_status` enum('available','occupied','maintenance','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  PRIMARY KEY (`room_id`),
  UNIQUE KEY `uq_room_building_number` (`building_id`,`room_number`),
  KEY `idx_rooms_status` (`room_status`),
  CONSTRAINT `fk_rooms_building` FOREIGN KEY (`building_id`) REFERENCES `buildings` (`building_id`),
  CONSTRAINT `chk_rooms_capacity` CHECK ((`capacity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,1,'A101',1,'double',2,'occupied'),(2,1,'A102',1,'double',2,'occupied'),(3,2,'B201',2,'shared',4,'occupied'),(4,2,'B202',2,'single',1,'available');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `user_id` bigint unsigned NOT NULL,
  `staff_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department_id` bigint unsigned NOT NULL,
  `job_title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `employment_status` enum('active','inactive','on_leave','terminated') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uq_staff_number` (`staff_number`),
  KEY `idx_staff_department` (`department_id`),
  CONSTRAINT `fk_staff_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `fk_staff_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (4,'STAFF-001',1,'DAD Coordinator','active'),(5,'STAFF-002',3,'Maintenance Technician','active'),(6,'STAFF-003',1,'DAD Teacher','active');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `user_id` bigint unsigned NOT NULL,
  `student_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `school` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `major` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cohort_year` smallint unsigned NOT NULL,
  `room_id` bigint unsigned DEFAULT NULL,
  `enrollment_status` enum('enrolled','graduated','withdrawn','suspended') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'enrolled',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uq_students_number` (`student_number`),
  KEY `idx_students_cohort` (`cohort_year`),
  KEY `idx_students_room` (`room_id`),
  CONSTRAINT `fk_students_room` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`),
  CONSTRAINT `fk_students_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `chk_students_cohort` CHECK ((`cohort_year` between 2000 and 2100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'STU-2026-001','School of Computer Science','Computer Science and Technology',2026,1,'enrolled'),(2,'STU-2025-014','School of Computer Science','Software Engineering',2025,2,'enrolled'),(3,'STU-2024-027','School of Information Science','Information Management',2024,3,'enrolled');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `role_id` smallint unsigned NOT NULL,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_type` enum('student','staff') COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_status` enum('active','inactive','suspended') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uq_users_email` (`email`),
  KEY `idx_users_role` (`role_id`),
  KEY `idx_users_status` (`account_status`),
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,1,'Student One','student1@example.edu',NULL,'student',NULL,'active','2026-12-02 03:50:53','2026-12-02 03:50:53'),(2,1,'Student Two','student2@example.edu',NULL,'student',NULL,'active','2026-12-02 03:50:53','2026-12-02 03:50:53'),(3,1,'Student Three','student3@example.edu',NULL,'student',NULL,'active','2026-12-02 03:50:53','2026-12-02 03:50:53'),(4,3,'DAD Coordinator One','coordinator@example.edu',NULL,'staff',NULL,'active','2026-12-02 03:50:53','2026-12-02 03:50:53'),(5,5,'Maintenance Staff One','maintenance1@example.edu',NULL,'staff',NULL,'active','2026-12-02 03:50:53','2026-12-02 03:50:53'),(6,4,'DAD Teacher One','teacher@example.edu',NULL,'staff',NULL,'active','2026-12-02 03:50:53','2026-12-02 03:50:53');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-05  2:04:19
