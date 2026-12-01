-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: event_management
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `event_management`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `event_management` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `event_management`;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `event_id` int DEFAULT NULL,
  `booking_date` date DEFAULT NULL,
  `number_of_tickets` int DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `booking_status` varchar(20) DEFAULT 'Confirmed',
  PRIMARY KEY (`booking_id`),
  KEY `customer_id` (`customer_id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `event` (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES (1,1,1,'2026-11-20',2,2000.00,'Confirmed'),(2,2,2,'2026-11-21',3,4500.00,'Cancelled'),(3,3,3,'2026-11-22',2,3000.00,'Confirmed'),(4,4,4,'2026-11-23',4,4000.00,'Confirmed'),(5,5,5,'2026-11-24',3,3600.00,'Confirmed'),(6,1,1,'2026-11-26',2,2000.00,'Confirmed'),(7,2,3,'2026-11-27',2,3000.00,'Confirmed'),(8,3,4,'2026-11-28',3,3000.00,'Confirmed'),(9,4,5,'2026-11-29',2,2400.00,'Pending'),(10,5,2,'2026-11-30',4,6000.00,'Confirmed');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `booking_details`
--

DROP TABLE IF EXISTS `booking_details`;
/*!50001 DROP VIEW IF EXISTS `booking_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `booking_details` AS SELECT 
 1 AS `booking_id`,
 1 AS `customer_name`,
 1 AS `event_name`,
 1 AS `venue_name`,
 1 AS `booking_date`,
 1 AS `number_of_tickets`,
 1 AS `total_amount`,
 1 AS `booking_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_customer_city` (`city`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'Rafi','rafi@gmail.com','9876543210','Anantapur'),(2,'Rahul','rahul@gmail.com','9876543211','Hyderabad'),(3,'Kiran','kiran@gmail.com','9876543212','Bangalore'),(4,'Arjun','arjun@gmail.com','9876543213','Hyderabad'),(5,'Priya','priya@gmail.com','9876543214','Vijayawada'),(7,'Rahul Sharma','rahul.sharma@gmail.com','9876543210','Hyderabad'),(8,'Transaction Test','transaction@gmail.com','9876501234','Hyderabad'),(10,'Trigger Test','trigger@gmail.com','9876512345','Hyderabad'),(11,'Sneha','sneha@gmail.com','9876543215','Hyderabad'),(12,'Vikram','vikram@gmail.com','9876543216','Bangalore'),(13,'Ananya','ananya@gmail.com','9876543217','Chennai');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_customer_insert` AFTER INSERT ON `customer` FOR EACH ROW BEGIN
    INSERT INTO customer_audit (customer_id, action_type)
    VALUES (NEW.customer_id, 'INSERT');
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `customer_audit`
--

DROP TABLE IF EXISTS `customer_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_audit` (
  `audit_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `action_type` varchar(20) DEFAULT NULL,
  `action_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`audit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_audit`
--

LOCK TABLES `customer_audit` WRITE;
/*!40000 ALTER TABLE `customer_audit` DISABLE KEYS */;
INSERT INTO `customer_audit` VALUES (1,10,'INSERT','2026-11-30 04:54:32'),(2,11,'INSERT','2026-11-30 06:16:32'),(3,12,'INSERT','2026-11-30 06:16:32'),(4,13,'INSERT','2026-11-30 06:21:43'),(5,1,'TRANSACTION TEST','2026-11-30 06:30:24');
/*!40000 ALTER TABLE `customer_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `customer_details`
--

DROP TABLE IF EXISTS `customer_details`;
/*!50001 DROP VIEW IF EXISTS `customer_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `customer_details` AS SELECT 
 1 AS `customer_id`,
 1 AS `customer_name`,
 1 AS `email`,
 1 AS `mobile`,
 1 AS `city`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event` (
  `event_id` int NOT NULL AUTO_INCREMENT,
  `event_name` varchar(100) NOT NULL,
  `event_type` varchar(50) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `organizer_id` int DEFAULT NULL,
  `venue_id` int DEFAULT NULL,
  PRIMARY KEY (`event_id`),
  KEY `organizer_id` (`organizer_id`),
  KEY `venue_id` (`venue_id`),
  CONSTRAINT `event_ibfk_1` FOREIGN KEY (`organizer_id`) REFERENCES `organizer` (`organizer_id`),
  CONSTRAINT `event_ibfk_2` FOREIGN KEY (`venue_id`) REFERENCES `venue` (`venue_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (1,'Music Festival','Music','2026-12-15',1,1),(2,'Tech Conference','Technology','2026-12-20',2,2),(3,'Wedding Ceremony','Wedding','2026-12-25',3,3),(4,'Food Festival','Food','2027-01-05',4,4),(5,'Sports Meet','Sports','2027-01-10',5,5),(6,'Business Summit','Business','2027-01-15',6,6),(7,'Cultural Festival','Cultural','2027-01-20',7,7),(8,'Education Expo','Education','2027-01-25',8,8),(9,'Fashion Show','Fashion','2027-02-05',9,9),(10,'Startup Meetup','Technology','2027-02-10',10,10);
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `event_details`
--

DROP TABLE IF EXISTS `event_details`;
/*!50001 DROP VIEW IF EXISTS `event_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `event_details` AS SELECT 
 1 AS `event_id`,
 1 AS `event_name`,
 1 AS `event_type`,
 1 AS `event_date`,
 1 AS `organizer_id`,
 1 AS `venue_id`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `event_revenue`
--

DROP TABLE IF EXISTS `event_revenue`;
/*!50001 DROP VIEW IF EXISTS `event_revenue`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `event_revenue` AS SELECT 
 1 AS `event_name`,
 1 AS `total_revenue`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `organizer`
--

DROP TABLE IF EXISTS `organizer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organizer` (
  `organizer_id` int NOT NULL AUTO_INCREMENT,
  `organizer_name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`organizer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organizer`
--

LOCK TABLES `organizer` WRITE;
/*!40000 ALTER TABLE `organizer` DISABLE KEYS */;
INSERT INTO `organizer` VALUES (1,'Suresh Events','suresh@gmail.com','9123456780'),(2,'Dream Events','dream@gmail.com','9123456781'),(3,'Royal Events','royal@gmail.com','9123456782'),(4,'Star Events','star@gmail.com','9123456783'),(5,'Grand Events','grand@gmail.com','9123456784'),(6,'Elite Events','elite@gmail.com','9123456785'),(7,'Bright Events','bright@gmail.com','9123456786'),(8,'Galaxy Events','galaxy@gmail.com','9123456787'),(9,'Dreamland Events','dreamland@gmail.com','9123456788'),(10,'Victory Events','victory@gmail.com','9123456789');
/*!40000 ALTER TABLE `organizer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_amount` decimal(10,2) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,'2026-11-20',2000.00,'Completed','UPI'),(2,2,'2026-11-21',4500.00,'Completed','Card'),(3,3,'2026-11-22',3000.00,'Pending','UPI'),(4,4,'2026-11-23',4000.00,'Completed','Cash'),(5,5,'2026-11-24',3600.00,'Pending','Card'),(6,6,'2026-11-26',2000.00,'Completed','UPI'),(7,7,'2026-11-27',3000.00,'Completed','Card'),(8,8,'2026-11-28',3000.00,'Pending','UPI'),(9,9,'2026-11-29',2400.00,'Completed','Cash'),(10,10,'2026-11-30',6000.00,'Completed','Card');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `validate_payment` BEFORE INSERT ON `payment` FOR EACH ROW BEGIN
    DECLARE v_total DECIMAL(10,2);
    DECLARE v_paid DECIMAL(10,2);
    DECLARE v_status VARCHAR(20);

    IF NEW.payment_amount IS NULL OR NEW.payment_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment amount';
    END IF;

    SELECT total_amount, booking_status
    INTO v_total, v_status
    FROM booking
    WHERE booking_id = NEW.booking_id;

    IF v_status = 'Cancelled' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot pay for cancelled booking';
    END IF;

    SELECT COALESCE(SUM(payment_amount), 0)
    INTO v_paid
    FROM payment
    WHERE booking_id = NEW.booking_id
    AND payment_status = 'Completed';

    IF NEW.payment_status = 'Completed'
       AND v_paid + NEW.payment_amount > v_total THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment exceeds booking amount';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `payment_details`
--

DROP TABLE IF EXISTS `payment_details`;
/*!50001 DROP VIEW IF EXISTS `payment_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `payment_details` AS SELECT 
 1 AS `payment_id`,
 1 AS `booking_id`,
 1 AS `customer_name`,
 1 AS `payment_amount`,
 1 AS `payment_date`,
 1 AS `payment_method`,
 1 AS `payment_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `refund`
--

DROP TABLE IF EXISTS `refund`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refund` (
  `refund_id` int NOT NULL AUTO_INCREMENT,
  `payment_id` int DEFAULT NULL,
  `refund_date` date DEFAULT NULL,
  `refund_amount` decimal(10,2) DEFAULT NULL,
  `refund_status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`refund_id`),
  KEY `payment_id` (`payment_id`),
  CONSTRAINT `refund_ibfk_1` FOREIGN KEY (`payment_id`) REFERENCES `payment` (`payment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refund`
--

LOCK TABLES `refund` WRITE;
/*!40000 ALTER TABLE `refund` DISABLE KEYS */;
INSERT INTO `refund` VALUES (1,2,'2026-11-26',4500.00,'Completed'),(2,1,'2026-11-27',500.00,'Completed'),(3,4,'2026-11-28',1000.00,'Completed'),(4,6,'2026-11-29',2000.00,'Pending'),(5,9,'2026-11-30',1200.00,'Completed');
/*!40000 ALTER TABLE `refund` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `refund_details`
--

DROP TABLE IF EXISTS `refund_details`;
/*!50001 DROP VIEW IF EXISTS `refund_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `refund_details` AS SELECT 
 1 AS `refund_id`,
 1 AS `payment_id`,
 1 AS `booking_id`,
 1 AS `customer_name`,
 1 AS `refund_amount`,
 1 AS `refund_date`,
 1 AS `refund_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `venue`
--

DROP TABLE IF EXISTS `venue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venue` (
  `venue_id` int NOT NULL AUTO_INCREMENT,
  `venue_name` varchar(100) NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`venue_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venue`
--

LOCK TABLES `venue` WRITE;
/*!40000 ALTER TABLE `venue` DISABLE KEYS */;
INSERT INTO `venue` VALUES (1,'Grand Palace','Hyderabad',1000,50000.00),(2,'Royal Convention','Bangalore',800,40000.00),(3,'City Function Hall','Anantapur',500,20000.00),(4,'Green Garden','Chennai',600,30000.00),(5,'Diamond Hall','Vijayawada',700,35000.00),(6,'Sunshine Convention Center','Hyderabad',1200,60000.00),(7,'Silver Jubilee Hall','Bangalore',900,45000.00),(8,'Pearl Function Hall','Anantapur',400,18000.00),(9,'Royal Garden Palace','Chennai',1500,75000.00),(10,'Celebration Arena','Vijayawada',1000,55000.00);
/*!40000 ALTER TABLE `venue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'event_management'
--
/*!50003 DROP PROCEDURE IF EXISTS `cancel_booking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `cancel_booking`(IN p_booking_id INT)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM booking
        WHERE booking_id = p_booking_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking not found';

    ELSE
        UPDATE booking
        SET booking_status = 'Cancelled'
        WHERE booking_id = p_booking_id
        AND booking_status = 'Confirmed';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `create_booking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `create_booking`(
    IN p_customer_id INT,
    IN p_event_id INT,
    IN p_tickets INT,
    IN p_amount DECIMAL(10,2)
)
BEGIN
    DECLARE event_capacity INT;
    DECLARE booked_tickets INT DEFAULT 0;

    IF NOT EXISTS (
        SELECT 1 FROM customer
        WHERE customer_id = p_customer_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Customer does not exist';
    END IF;

    SELECT v.capacity INTO event_capacity
    FROM event e
    JOIN venue v ON e.venue_id = v.venue_id
    WHERE e.event_id = p_event_id;

    IF event_capacity IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event does not exist';
    END IF;

    SELECT COALESCE(SUM(number_of_tickets), 0)
    INTO booked_tickets
    FROM booking
    WHERE event_id = p_event_id;

    IF p_tickets <= 0 OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid booking details';
    END IF;

    IF booked_tickets + p_tickets > event_capacity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Venue capacity exceeded';
    ELSE
        INSERT INTO booking (
            customer_id,
            event_id,
            booking_date,
            number_of_tickets,
            total_amount
        )
        VALUES (
            p_customer_id,
            p_event_id,
            CURDATE(),
            p_tickets,
            p_amount
        );
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetCustomersByCity` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetCustomersByCity`(IN city_name VARCHAR(50))
BEGIN
    SELECT *
    FROM customer
    WHERE city = city_name;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetTotalCustomers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetTotalCustomers`()
BEGIN
    SELECT COUNT(*) AS total_customers
    FROM customer;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `make_payment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `make_payment`(
    IN p_booking_id INT,
    IN p_amount DECIMAL(10,2),
    IN p_method VARCHAR(30)
)
BEGIN
    DECLARE v_total DECIMAL(10,2);
    DECLARE v_paid DECIMAL(10,2);

    SELECT total_amount
    INTO v_total
    FROM booking
    WHERE booking_id = p_booking_id;

    IF v_total IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking not found';

    ELSEIF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment amount';

    ELSE
        SELECT COALESCE(SUM(payment_amount), 0)
        INTO v_paid
        FROM payment
        WHERE booking_id = p_booking_id
        AND payment_status = 'Completed';

        IF v_paid + p_amount > v_total THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Payment exceeds remaining balance';
        ELSE
            INSERT INTO payment
            (booking_id, payment_date, payment_amount,
             payment_status, payment_method)
            VALUES
            (p_booking_id, CURDATE(), p_amount,
             'Completed', p_method);
        END IF;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `process_refund` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `process_refund`(
    IN p_payment_id INT,
    IN p_amount DECIMAL(10,2)
)
BEGIN
    DECLARE v_booking_id INT;
    DECLARE v_payment_amount DECIMAL(10,2);
    DECLARE v_payment_status VARCHAR(20);
    DECLARE v_booking_status VARCHAR(20);
    DECLARE v_refunded DECIMAL(10,2);

    IF NOT EXISTS (
        SELECT 1 FROM payment
        WHERE payment_id = p_payment_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment not found';

    ELSE
        SELECT booking_id, payment_amount, payment_status
        INTO v_booking_id, v_payment_amount, v_payment_status
        FROM payment
        WHERE payment_id = p_payment_id;

        SELECT booking_status
        INTO v_booking_status
        FROM booking
        WHERE booking_id = v_booking_id;

        SELECT COALESCE(SUM(refund_amount), 0)
        INTO v_refunded
        FROM refund
        WHERE payment_id = p_payment_id
        AND refund_status = 'Completed';

        IF v_booking_status <> 'Cancelled' THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Booking is not cancelled';

        ELSEIF v_payment_status <> 'Completed' THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Payment is not completed';

        ELSEIF p_amount IS NULL OR p_amount <= 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid refund amount';

        ELSEIF v_refunded + p_amount > v_payment_amount THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Refund exceeds amount paid';

        ELSE
            INSERT INTO refund (
                payment_id,
                refund_date,
                refund_amount,
                refund_status
            )
            VALUES (
                p_payment_id,
                CURDATE(),
                p_amount,
                'Completed'
            );
        END IF;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `event_management`
--

USE `event_management`;

--
-- Final view structure for view `booking_details`
--

/*!50001 DROP VIEW IF EXISTS `booking_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `booking_details` AS select `b`.`booking_id` AS `booking_id`,`c`.`customer_name` AS `customer_name`,`e`.`event_name` AS `event_name`,`v`.`venue_name` AS `venue_name`,`b`.`booking_date` AS `booking_date`,`b`.`number_of_tickets` AS `number_of_tickets`,`b`.`total_amount` AS `total_amount`,`b`.`booking_status` AS `booking_status` from (((`booking` `b` join `customer` `c` on((`b`.`customer_id` = `c`.`customer_id`))) join `event` `e` on((`b`.`event_id` = `e`.`event_id`))) join `venue` `v` on((`e`.`venue_id` = `v`.`venue_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `customer_details`
--

/*!50001 DROP VIEW IF EXISTS `customer_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `customer_details` AS select `customer`.`customer_id` AS `customer_id`,`customer`.`customer_name` AS `customer_name`,`customer`.`email` AS `email`,`customer`.`mobile` AS `mobile`,`customer`.`city` AS `city` from `customer` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `event_details`
--

/*!50001 DROP VIEW IF EXISTS `event_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `event_details` AS select `event`.`event_id` AS `event_id`,`event`.`event_name` AS `event_name`,`event`.`event_type` AS `event_type`,`event`.`event_date` AS `event_date`,`event`.`organizer_id` AS `organizer_id`,`event`.`venue_id` AS `venue_id` from `event` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `event_revenue`
--

/*!50001 DROP VIEW IF EXISTS `event_revenue`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `event_revenue` AS select `e`.`event_name` AS `event_name`,coalesce(sum((case when (`p`.`payment_status` = 'Completed') then `p`.`payment_amount` else 0 end)),0) AS `total_revenue` from ((`event` `e` left join `booking` `b` on((`e`.`event_id` = `b`.`event_id`))) left join `payment` `p` on((`b`.`booking_id` = `p`.`booking_id`))) group by `e`.`event_id`,`e`.`event_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `payment_details`
--

/*!50001 DROP VIEW IF EXISTS `payment_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `payment_details` AS select `p`.`payment_id` AS `payment_id`,`p`.`booking_id` AS `booking_id`,`c`.`customer_name` AS `customer_name`,`p`.`payment_amount` AS `payment_amount`,`p`.`payment_date` AS `payment_date`,`p`.`payment_method` AS `payment_method`,`p`.`payment_status` AS `payment_status` from ((`payment` `p` join `booking` `b` on((`p`.`booking_id` = `b`.`booking_id`))) join `customer` `c` on((`b`.`customer_id` = `c`.`customer_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `refund_details`
--

/*!50001 DROP VIEW IF EXISTS `refund_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `refund_details` AS select `r`.`refund_id` AS `refund_id`,`p`.`payment_id` AS `payment_id`,`p`.`booking_id` AS `booking_id`,`c`.`customer_name` AS `customer_name`,`r`.`refund_amount` AS `refund_amount`,`r`.`refund_date` AS `refund_date`,`r`.`refund_status` AS `refund_status` from (((`refund` `r` join `payment` `p` on((`r`.`payment_id` = `p`.`payment_id`))) join `booking` `b` on((`p`.`booking_id` = `b`.`booking_id`))) join `customer` `c` on((`b`.`customer_id` = `c`.`customer_id`))) */;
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

-- Dump completed on 2026-11-30 12:12:13
