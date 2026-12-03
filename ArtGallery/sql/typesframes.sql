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
-- Table structure for table `typesframes`
--

DROP TABLE IF EXISTS `typesframes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `typesframes` (
  `FrameID` int(11) NOT NULL AUTO_INCREMENT,
  `Title` varchar(255) DEFAULT NULL,
  `Price` decimal(19,4) DEFAULT NULL,
  `Color` varchar(255) DEFAULT NULL,
  `Syle` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`FrameID`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `typesframes`
--

LOCK TABLES `typesframes` WRITE;
/*!40000 ALTER TABLE `typesframes` DISABLE KEYS */;
INSERT INTO `typesframes` VALUES (1,'Deco',35.0000,'Black','Contemporary'),(2,'Chelsea',55.0000,'Black','Contemporary'),(3,'Prospect',155.0000,'Black','Rustic'),(4,'Midnight',170.0000,'Black','Contemporary'),(5,'Lava Black',400.0000,'Black','Ornate'),(6,'Soho',40.0000,'Brown','Contemporary'),(7,'Rhine',120.0000,'Brown','Rustic'),(8,'Spada',225.0000,'Brown','Contemporary'),(9,'Ansley',40.0000,'Gray','Contemporary'),(10,'Canyon',170.0000,'Gray','Contemporary'),(11,'Foil Gold',43.0000,'Metallic','Contemporary'),(12,'Foil Pewter',43.0000,'Metallic','Contemporary'),(13,'Roma',100.0000,'Metallic','Contemporary'),(14,'Esprit',180.0000,'Metallic','Contemporary'),(15,'Ramino',300.0000,'Metallic','Ornate'),(16,'Metro',86.0000,'White','Contemporary'),(17,'Shabby',190.0000,'White','Contemporary'),(18,'[None]',0.0000,NULL,NULL);
/*!40000 ALTER TABLE `typesframes` ENABLE KEYS */;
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
