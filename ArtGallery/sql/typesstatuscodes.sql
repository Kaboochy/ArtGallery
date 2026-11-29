-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: art
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `typesstatuscodes`
--

DROP TABLE IF EXISTS `typesstatuscodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `typesstatuscodes` (
  `StatusID` int(11) NOT NULL,
  `Status` varchar(100) NOT NULL,
  PRIMARY KEY (`StatusID`),
  KEY `StatusID` (`StatusID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `typesstatuscodes`
--

LOCK TABLES `typesstatuscodes` WRITE;
/*!40000 ALTER TABLE `typesstatuscodes` DISABLE KEYS */;
INSERT INTO `typesstatuscodes` VALUES (0,'Unknown'),(11,'Order Received'),(12,'Credit Card Validated'),(13,'Card expired'),(14,'Insufficient credit availability'),(15,'Expiration date mismatch'),(16,'Cardholder ZIP Code mismatch'),(17,'Cardholder name mismatch'),(18,'Card type mismatch'),(19,'Bad card number'),(21,'Inventory Checked (Local)'),(22,'Inventory Checked (Distributor)'),(23,'Out-of-Stock Notice Sent'),(24,'Extended Shipment OK'),(25,'Partial Shipment OK'),(31,'Order to Warehouse (Commit)'),(32,'Order to Distributor'),(40,'Item Backordered'),(41,'Item Shipped from Warehouse'),(42,'Item Shipped by Distributor'),(51,'Partial Shipment 1'),(52,'Partial Shipment 2'),(53,'Partial Shipment 3'),(54,'Partial Shipment 4'),(55,'Partial Shipment 5'),(59,'Shipment Complete'),(61,'Credit Card Debit Applied'),(88,'Order Cancelled'),(91,'Invoice Contested'),(92,'Credit Card Payment Revoked'),(99,'Processing Error');
/*!40000 ALTER TABLE `typesstatuscodes` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
