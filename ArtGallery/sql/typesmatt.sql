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
-- Table structure for table `typesmatt`
--

DROP TABLE IF EXISTS `typesmatt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `typesmatt` (
  `MattID` int(11) NOT NULL AUTO_INCREMENT,
  `Title` varchar(255) DEFAULT NULL,
  `ColorCode` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`MattID`),
  KEY `ColorCode` (`ColorCode`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `typesmatt`
--

LOCK TABLES `typesmatt` WRITE;
/*!40000 ALTER TABLE `typesmatt` DISABLE KEYS */;
INSERT INTO `typesmatt` VALUES (1,'Double Thick White','fbf6f3'),(2,'Bright White','f4f2ee'),(3,'Linen Off White','f0ece6'),(4,'Polar White','f5f0ea'),(5,'Soft White','f4ede2'),(6,'Double Thick Cream','f5ece0'),(7,'Silver Mist','eeeae2'),(8,'Flamingo Pink','fcd4d4'),(9,'Linen Cream','f5e6ca'),(10,'Pale Yellow','ece9d5'),(11,'Vanilla','f7ebbe'),(12,'Pumice Gray','dfddd9'),(13,'Lilac','d8d0de'),(14,'Ballerina Pink','e7d0be'),(15,'Dawn Gray','d9d7d3'),(16,'Linen Silver Gray','d7d3c7'),(17,'Honeydew Green','d8e2c2'),(18,'Soft Yellow','f8e8a8'),(19,'French Vanilla','fadba8'),(20,'Fountain Blue','c1d2d4'),(21,'Pale Laurel','d9d2b3'),(22,'Frosted Gold','f1e29c'),(23,'Frosted Silver','c6c6c6'),(24,'Khaki','d1bd9d'),(25,'Gold','f1a54a'),(26,'Bright Yellow','ffe14a'),(27,'Russet Red','ce533e'),(28,'Deep Red','be2f31'),(29,'Ocean Blue','256083'),(30,'Autumn Brown','93704d'),(31,'Suede Red','9e0f14'),(32,'Dill','6d703a'),(33,'Hunter Green','49613a'),(34,'Black','21211e'),(35,'[None]',NULL);
/*!40000 ALTER TABLE `typesmatt` ENABLE KEYS */;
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
