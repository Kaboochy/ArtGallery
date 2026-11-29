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
-- Table structure for table `typesshippers`
--

DROP TABLE IF EXISTS `typesshippers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `typesshippers` (
  `shipperID` int(11) NOT NULL AUTO_INCREMENT,
  `shipperName` varchar(200) DEFAULT NULL,
  `shipperDescription` varchar(127) DEFAULT NULL,
  `shipperAvgTime` varchar(50) DEFAULT NULL,
  `shipperClass` int(11) DEFAULT 0,
  `shipperBaseFee` decimal(19,4) DEFAULT 0.0000,
  `shipperWeightFee` decimal(19,4) DEFAULT 0.0000,
  PRIMARY KEY (`shipperID`),
  KEY `shipperID` (`shipperID`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `typesshippers`
--

LOCK TABLES `typesshippers` WRITE;
/*!40000 ALTER TABLE `typesshippers` DISABLE KEYS */;
INSERT INTO `typesshippers` VALUES (62,'Regular parcel','A little more time, a lot less money','2 to 9 days',2,3.0000,3.0000),(63,'Expedited Parcel','Cost effective ground service for business','1 to 7 days',2,5.0000,4.0000),(81,'Xpresspost','The smart alternative to costly courier','1 to 2 days',2,9.0000,5.0000),(83,'Priority Courier','When time is money','Noon next day to 1 day',1,50.0000,0.0000),(85,'International Surface Parcel',NULL,'Varies',2,7.0000,18.0000),(86,'Xpresspost USA',NULL,'4-7 days',2,12.0000,6.0000),(87,'Surface Parcel USA',NULL,'7-14 days',1,14.0000,0.0000),(88,'Purolator USA',NULL,'Next AM delivery to most cities',1,50.0000,0.0000),(89,'International Air Parcel',NULL,'Varies',2,10.0000,17.0000),(90,'Purolator International',NULL,'Varies',1,70.0000,0.0000);
/*!40000 ALTER TABLE `typesshippers` ENABLE KEYS */;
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
