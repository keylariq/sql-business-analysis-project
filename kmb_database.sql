-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: kmb_detailing
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `AppointmentID` int NOT NULL AUTO_INCREMENT,
  `CustomerID` int DEFAULT NULL,
  `ServiceID` int DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `Time` time DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`AppointmentID`),
  KEY `CustomerID` (`CustomerID`),
  KEY `ServiceID` (`ServiceID`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `customers` (`CustomerID`),
  CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`ServiceID`) REFERENCES `services` (`ServiceID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,1,1,'2025-03-01','09:00:00','Completed'),(2,2,4,'2025-03-02','10:30:00','Completed'),(3,3,3,'2025-03-03','14:00:00','Scheduled'),(4,4,2,'2025-03-04','11:00:00','Completed'),(5,5,5,'2025-03-05','13:00:00','Scheduled'),(6,6,6,'2025-03-06','15:30:00','Canceled'),(7,7,7,'2025-03-07','08:45:00','Completed'),(8,8,8,'2025-03-08','16:00:00','Scheduled'),(9,9,9,'2025-03-09','12:30:00','Completed'),(10,10,10,'2025-03-10','09:15:00','Scheduled');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `CustomerID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CustomerID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'John Doe','123-456-7890','john.doe@example.com','123 Main St, Newark, NJ'),(2,'Jane Smith','234-567-8901','jane.smith@example.com','456 Oak Ave, Bloomfield, NJ'),(3,'Chris Johnson','345-678-9012','chris.johnson@example.com','789 Pine Rd, Clifton, NJ'),(4,'Linda Park','456-789-0123','linda.park@example.com','321 Elm St, Belleville, NJ'),(5,'Mark Lee','567-890-1234','mark.lee@example.com','654 Maple Dr, Montclair, NJ'),(6,'Emily Davis','678-901-2345','emily.davis@example.com','987 Cedar Ln, Nutley, NJ'),(7,'Kevin Brown','789-012-3456','kevin.brown@example.com','159 Spruce Way, East Orange, NJ'),(8,'Sophia Garcia','890-123-4567','sophia.garcia@example.com','753 Birch Blvd, Irvington, NJ'),(9,'Daniel Adams','901-234-5678','daniel.adams@example.com','852 Walnut St, Orange, NJ'),(10,'Olivia Wilson','012-345-6789','olivia.wilson@example.com','147 Chestnut Ct, West Orange, NJ');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `EmployeeID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) DEFAULT NULL,
  `Role` varchar(50) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`EmployeeID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Carlos Rivera','Technician','555-101-2020','carlos@kmb.com'),(2,'Maria Gomez','Manager','555-202-3030','maria@kmb.com'),(3,'Derek Wong','Technician','555-303-4040','derek@kmb.com'),(4,'Ashley Thompson','Technician','555-404-5050','ashley@kmb.com'),(5,'Tyrone Hill','Cleaner','555-505-6060','tyrone@kmb.com'),(6,'Brianna Lee','Scheduler','555-606-7070','brianna@kmb.com'),(7,'Jamal Green','Technician','555-707-8080','jamal@kmb.com'),(8,'Nina Patel','Admin','555-808-9090','nina@kmb.com'),(9,'Tony Alvarez','Detailer','555-909-0001','tony@kmb.com'),(10,'Haley King','Technician','555-000-1111','haley@kmb.com');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `PaymentID` int NOT NULL AUTO_INCREMENT,
  `AppointmentID` int DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `Method` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`PaymentID`),
  KEY `AppointmentID` (`AppointmentID`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`AppointmentID`) REFERENCES `appointments` (`AppointmentID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,60.00,'2025-03-01','Credit Card'),(2,2,120.00,'2025-03-02','Cash'),(3,3,75.00,'2025-03-03','Venmo'),(4,4,40.00,'2025-03-04','Credit Card'),(5,5,85.00,'2025-03-05','Zelle'),(6,6,35.00,'2025-03-06','Cash'),(7,7,50.00,'2025-03-07','Credit Card'),(8,8,55.00,'2025-03-08','Cash'),(9,9,70.00,'2025-03-09','Apple Pay'),(10,10,150.00,'2025-03-10','Credit Card');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `ServiceID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL,
  `Duration` int DEFAULT NULL,
  PRIMARY KEY (`ServiceID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (1,'Interior Cleaning',60.00,45),(2,'Exterior Wash',40.00,30),(3,'Wax & Polish',75.00,60),(4,'Full-Service Detailing',120.00,90),(5,'Engine Cleaning',85.00,50),(6,'Headlight Restoration',35.00,25),(7,'Pet Hair Removal',50.00,40),(8,'Odor Removal',55.00,35),(9,'Clay Bar Treatment',70.00,50),(10,'Ceramic Coating',150.00,120);
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `view_appointments_per_month`
--

DROP TABLE IF EXISTS `view_appointments_per_month`;
/*!50001 DROP VIEW IF EXISTS `view_appointments_per_month`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_appointments_per_month` AS SELECT 
 1 AS `month`,
 1 AS `total_appointments`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_customer_total_spending`
--

DROP TABLE IF EXISTS `view_customer_total_spending`;
/*!50001 DROP VIEW IF EXISTS `view_customer_total_spending`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_customer_total_spending` AS SELECT 
 1 AS `customer_name`,
 1 AS `total_spent`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_top_services`
--

DROP TABLE IF EXISTS `view_top_services`;
/*!50001 DROP VIEW IF EXISTS `view_top_services`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_top_services` AS SELECT 
 1 AS `service_name`,
 1 AS `times_booked`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_total_revenue_per_service`
--

DROP TABLE IF EXISTS `view_total_revenue_per_service`;
/*!50001 DROP VIEW IF EXISTS `view_total_revenue_per_service`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_total_revenue_per_service` AS SELECT 
 1 AS `service_name`,
 1 AS `total_revenue`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_unpaid_appointments`
--

DROP TABLE IF EXISTS `view_unpaid_appointments`;
/*!50001 DROP VIEW IF EXISTS `view_unpaid_appointments`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_unpaid_appointments` AS SELECT 
 1 AS `AppointmentID`,
 1 AS `Date`,
 1 AS `Time`,
 1 AS `customer_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `view_appointments_per_month`
--

/*!50001 DROP VIEW IF EXISTS `view_appointments_per_month`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_appointments_per_month` AS select month(`appointments`.`Date`) AS `month`,count(0) AS `total_appointments` from `appointments` group by month(`appointments`.`Date`) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_customer_total_spending`
--

/*!50001 DROP VIEW IF EXISTS `view_customer_total_spending`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_customer_total_spending` AS select `c`.`Name` AS `customer_name`,sum(`p`.`Amount`) AS `total_spent` from ((`customers` `c` join `appointments` `a` on((`c`.`CustomerID` = `a`.`CustomerID`))) join `payments` `p` on((`a`.`AppointmentID` = `p`.`AppointmentID`))) group by `c`.`Name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_top_services`
--

/*!50001 DROP VIEW IF EXISTS `view_top_services`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_top_services` AS select `s`.`Name` AS `service_name`,count(0) AS `times_booked` from (`appointments` `a` join `services` `s` on((`a`.`ServiceID` = `s`.`ServiceID`))) group by `s`.`Name` order by `times_booked` desc limit 3 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_total_revenue_per_service`
--

/*!50001 DROP VIEW IF EXISTS `view_total_revenue_per_service`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_total_revenue_per_service` AS select `s`.`Name` AS `service_name`,sum(`p`.`Amount`) AS `total_revenue` from ((`payments` `p` join `appointments` `a` on((`p`.`AppointmentID` = `a`.`AppointmentID`))) join `services` `s` on((`a`.`ServiceID` = `s`.`ServiceID`))) group by `s`.`Name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_unpaid_appointments`
--

/*!50001 DROP VIEW IF EXISTS `view_unpaid_appointments`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_unpaid_appointments` AS select `a`.`AppointmentID` AS `AppointmentID`,`a`.`Date` AS `Date`,`a`.`Time` AS `Time`,`c`.`Name` AS `customer_name` from ((`appointments` `a` join `customers` `c` on((`a`.`CustomerID` = `c`.`CustomerID`))) left join `payments` `p` on((`a`.`AppointmentID` = `p`.`AppointmentID`))) where (`p`.`AppointmentID` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-11 15:13:48
