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
-- Table structure for table `customerlogon`
--

DROP TABLE IF EXISTS `customerlogon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customerlogon` (
  `CustomerID` int(11) NOT NULL AUTO_INCREMENT,
  `UserName` varchar(255) DEFAULT NULL,
  `Pass` varchar(255) DEFAULT NULL,
  `Salt` varchar(255) DEFAULT NULL,
  `State` int(11) DEFAULT NULL,
  `DateJoined` datetime DEFAULT NULL,
  `DateLastModified` datetime DEFAULT NULL,
  PRIMARY KEY (`CustomerID`),
  UNIQUE KEY `UserName` (`UserName`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customerlogon`
--

LOCK TABLES `customerlogon` WRITE;
/*!40000 ALTER TABLE `customerlogon` DISABLE KEYS */;
INSERT INTO `customerlogon` VALUES (1,'luisg@embraer.com.br','81c71e87e09e4310e3b974c79a8f817b','HoGiVlunac11vDbbFHpoB0OdDOEkA6Uk',1,'2012-10-08 00:00:00','2012-11-15 00:00:00'),(2,'leonekohler@surfeu.de','5a2b2e0fcff2d5d36bd0f988b1acfe41','VubVwUzwUC29gpVff7iZm3Aoe6LWba57',1,'2012-08-22 00:00:00','2012-10-15 00:00:00'),(3,'ftremblay@gmail.com','cdcabbb42c07586007f367353c2bd241','YP6aWNCsANhgpmQ8vrrmZBb6L54sOxkp',1,'2012-10-28 00:00:00','2012-11-16 00:00:00'),(4,'bjorn.hansen@yahoo.no','9cad8e966c8b47a27e2703e51a75d23e','vFDJ8jISdVfCIMkTpbze5ECLMeritDe8',1,'2012-07-31 00:00:00','2012-08-14 00:00:00'),(5,'frantisekw@jetbrains.com','6d465b9782c5a1ffd5e64b8be43a25f1','t5llWFtASh1LwDjbSuAcA7gZ7d8MBz2J',1,'2012-08-06 00:00:00','2012-09-25 00:00:00'),(6,'hholy@gmail.com','7eb81f3fdd0c1c96951b85905da420f2','VoTVT17OHoGxaZwmit3g07uwwdx0FoFE',1,'2012-11-01 00:00:00','2012-12-14 00:00:00'),(7,'astrid.gruber@apple.at','6f8c4eed1a70ab63cc010e49157871fb','eWGrN16jTtprvlNS3ynaUUIZwYZSaYv3',1,'2012-06-05 00:00:00','2013-01-10 00:00:00'),(8,'fharris@google.com','e62798b951bab59d58bcbd6b49159bed','8kLYNpRXd57yHh2NG8xeMedFLb9q3v4V',1,'2012-09-25 00:00:00','2012-11-18 00:00:00'),(9,'jacksmith@microsoft.com','3ce9cf0d08e544eaace1f5280b7e79ad','WLwDFTyhbHpBFySCJ8a6pqgpXkHM1oAV',1,'2012-11-16 00:00:00','2013-01-18 00:00:00'),(10,'michelleb@aol.com','badc7aadfb35a97f503d2d0643fc48aa','LYRv2m2DkHT0er5GqAtnX4DiZ7pAKtA4',1,'2012-12-07 00:00:00','2013-03-07 00:00:00'),(11,'tgoyer@apple.com','9ebc2309a19d8b6cc30a78b627d2a8d0','PgJBPfjDqmY30b6w38H0QBqolgyAQPpE',1,'2013-01-14 00:00:00','2013-04-19 00:00:00'),(12,'robbrown@shaw.ca','acb354fef1df68cea98f75bfb4e11efe','NeNAmefofIuB18TsKSlySz8hTLw4NJXv',1,'2013-02-07 00:00:00','2013-06-11 00:00:00'),(13,'edfrancis@yachoo.ca','d1b76d1c9e9a0af1b243348d6aa208db','CdQkKYIAH7784lUQ7CbJtXDwcgCuVnql',1,'2012-12-20 00:00:00','2013-01-11 00:00:00'),(14,'mphilips12@shaw.ca','4d5df99ea28d85bee1943057c0fa5af1','5JD3H7F7FCgA3XySfVUqn7IvZRRvkyLD',1,'2012-05-21 00:00:00','2012-10-28 00:00:00'),(15,'marthasilk@gmail.com','701a6c379457427da2109b6a5cc4db4e','rh5PWxACiKkaWhL8XjRoEiTB4vOjjnRH',1,'2012-11-17 00:00:00','2012-12-01 00:00:00'),(16,'aaronmitchell@yahoo.ca','cad0020cfe7be03ec30799f3a555614a','G2tZArYb7JR25d02apafzwZ0GFFb6tIP',1,'2013-02-12 00:00:00','2013-03-21 00:00:00'),(17,'ellie.sullivan@shaw.ca','6edddf2a896de8586087175dfff26b25','re1Hjavg48wRI7Kt0GOA8HquU2fczMY1',1,'2012-09-10 00:00:00','2012-11-05 00:00:00'),(18,'jfernandes@yahoo.pt','44494012fa8815059890b206d78b15e4','1pUQJIlNVYAAPv0HYmkt8hWrErMfJKAg',1,'2012-08-27 00:00:00','2012-09-03 00:00:00'),(19,'masampaio@sapo.pt','3d708043f9b48cbf0b6906609864659f','KxWAVWa3dtIEFg9smi8v0vX0lii8vHBI',1,'2012-07-29 00:00:00','2012-12-10 00:00:00'),(20,'hannah.schneider@yahoo.de','5b07a28fc054211e3ca3b1ea79fdd5e4','TMBUkDfMyv6hRez3KVDnCfjLht3yLvJX',1,'2012-08-01 00:00:00','2012-11-02 00:00:00'),(21,'camille.bernard@yahoo.fr','417ea2d71b3d61dd12c7bf126fc8e83d','p3L5I7yj8OSnR43VFi8jKGHSeNY7MpsI',1,'2012-10-29 00:00:00','2012-12-07 00:00:00'),(22,'isabelle_mercier@apple.fr','0ccc0904c901d7bf847c42a70f7fb187','aIP5DI349uWKfng6V084FTAauGKCKhnI',1,'2012-11-12 00:00:00','2013-01-21 00:00:00'),(23,'emma_jones@hotmail.com','02982989b8ceb5e2276e85633ff7fe02','tCr41u0Ap5wwyjki778lGcV9hYVHHOwg',1,'2013-05-14 00:00:00','2013-05-14 00:00:00'),(24,'phil.hughes@gmail.com','4f3a9fa4ab53fd6d486e1825d0923e13','9A9GY16GX7LY02Y3M9vWV0ruYZHToRQT',1,'2013-05-24 00:00:00','2013-05-24 00:00:00'),(25,'manoj.pareek@rediff.com','57a618989f36d9a360b28a3137d21ea7','VIlh0rsTTk16V9zcxqLvh2gclZyQOUqS',1,'2013-05-07 00:00:00','2013-05-07 00:00:00'),(26,'puja_srivastava@yahoo.in','40df37ea86d9eca113d9792920ea8f5f','yRh5Y1wmaitivmZquChMWdmsw7Qp7Zlm',1,'2013-06-01 00:00:00','2013-06-01 00:00:00'),(27,'mark.taylor@yahoo.au','01a5da61e8b9cfa23fc60d755ae9dd41','MPNdWXkMvW2lUfD4B1GCjjc897xQGodV',1,'2013-05-17 00:00:00','2013-05-17 00:00:00'),(28,'ricunningham@hotmail.com','f67ea90a2e7d22c2a1f1efb5db58cbb9','gfFw77kT6E2cujRF4k40Eekp0374PqXk',1,'2013-05-21 00:00:00','2013-05-21 00:00:00'),(29,'patrick.gray@aol.com','7824ba805eb58f0d8b5e4607f3d70b09','RwdSqVGvp4hfSSsVLGhpbKoJwUmv7vG1',1,'2013-05-27 00:00:00','2013-05-27 00:00:00'),(30,'terhi.hamalainen@apple.fi','be8ecb3abe6abd9a83235cd731d3b3f3','LnirideCAMlz2LoILM2fb7nPE8yiqnRT',1,'2013-05-24 00:00:00','2013-05-26 00:00:00'),(31,'stanisław.wójcik@wp.pl','50096c8cc2ee2915e26989554bf7b190','cDw2VtsHAFhyQlOoc7nYCHyivicq1mzG',1,'2013-05-25 00:00:00','2013-06-25 00:00:00'),(32,'nschroder@surfeu.de','81c71e87e09e4310e3b974c79a8f817b','HoGiVlunac11vDbbFHpoB0OdDOEkA6Uk',1,'2013-07-01 00:00:00','2013-07-01 00:00:00'),(33,'dominiquelefebvre@gmail.com','5a2b2e0fcff2d5d36bd0f988b1acfe41','VubVwUzwUC29gpVff7iZm3Aoe6LWba57',1,'2013-07-01 00:00:00','2013-07-01 00:00:00'),(34,'diego.gutierrez@yahoo.ar','cdcabbb42c07586007f367353c2bd241','YP6aWNCsANhgpmQ8vrrmZBb6L54sOxkp',1,'2013-07-05 00:00:00','2013-07-05 00:00:00'),(35,'ladislav_kovacs@apple.hu','9cad8e966c8b47a27e2703e51a75d23e','vFDJ8jISdVfCIMkTpbze5ECLMeritDe8',1,'2013-07-06 00:00:00','2013-07-08 00:00:00'),(36,'lucas.mancini@yahoo.it','6d465b9782c5a1ffd5e64b8be43a25f1','t5llWFtASh1LwDjbSuAcA7gZ7d8MBz2J',1,'2013-07-11 00:00:00','2013-07-11 00:00:00'),(37,'johavanderberg@yahoo.nl','7eb81f3fdd0c1c96951b85905da420f2','VoTVT17OHoGxaZwmit3g07uwwdx0FoFE',1,'2013-07-13 00:00:00','2013-07-13 00:00:00'),(38,'enrique_munoz@yahoo.es','6f8c4eed1a70ab63cc010e49157871fb','eWGrN16jTtprvlNS3ynaUUIZwYZSaYv3',1,'2013-07-13 00:00:00','2013-07-13 00:00:00'),(39,'joakim.johansson@yahoo.se','e62798b951bab59d58bcbd6b49159bed','8kLYNpRXd57yHh2NG8xeMedFLb9q3v4V',1,'2013-07-15 00:00:00','2013-07-15 00:00:00'),(40,'jubarnett@gmail.com','3ce9cf0d08e544eaace1f5280b7e79ad','WLwDFTyhbHpBFySCJ8a6pqgpXkHM1oAV',1,'2013-07-16 00:00:00','2013-07-16 00:00:00'),(41,'fralston@gmail.com','badc7aadfb35a97f503d2d0643fc48aa','LYRv2m2DkHT0er5GqAtnX4DiZ7pAKtA4',1,'2013-07-17 00:00:00','2013-07-17 00:00:00'),(42,'johngordon22@yahoo.com','9ebc2309a19d8b6cc30a78b627d2a8d0','PgJBPfjDqmY30b6w38H0QBqolgyAQPpE',1,'2013-07-17 00:00:00','2013-07-17 00:00:00'),(43,'hleacock@gmail.com','acb354fef1df68cea98f75bfb4e11efe','NeNAmefofIuB18TsKSlySz8hTLw4NJXv',1,'2013-07-17 00:00:00','2013-07-17 00:00:00'),(48,'jenniferp@rogers.ca','d1b76d1c9e9a0af1b243348d6aa208db','CdQkKYIAH7784lUQ7CbJtXDwcgCuVnql',1,'2013-07-18 00:00:00','2013-07-18 00:00:00'),(49,'michael@chinookcorp.com','4d5df99ea28d85bee1943057c0fa5af1','5JD3H7F7FCgA3XySfVUqn7IvZRRvkyLD',1,'2013-07-18 00:00:00','2013-07-18 00:00:00'),(50,'steve@chinookcorp.com','701a6c379457427da2109b6a5cc4db4e','rh5PWxACiKkaWhL8XjRoEiTB4vOjjnRH',1,'2013-07-19 00:00:00','2013-07-20 00:00:00'),(51,'kara.nielsen@jubii.dk','cad0020cfe7be03ec30799f3a555614a','G2tZArYb7JR25d02apafzwZ0GFFb6tIP',1,'2013-08-22 00:00:00','2013-08-22 00:00:00'),(52,'kachase@hotmail.com','6edddf2a896de8586087175dfff26b25','re1Hjavg48wRI7Kt0GOA8HquU2fczMY1',1,'2013-08-23 00:00:00','2013-08-23 00:00:00'),(53,'hughoreilly@apple.ie','44494012fa8815059890b206d78b15e4','1pUQJIlNVYAAPv0HYmkt8hWrErMfJKAg',1,'2013-08-26 00:00:00','2013-08-26 00:00:00'),(54,'luisrojas@yahoo.cl','3d708043f9b48cbf0b6906609864659f','KxWAVWa3dtIEFg9smi8v0vX0lii8vHBI',1,'2013-08-27 00:00:00','2013-08-27 00:00:00');
/*!40000 ALTER TABLE `customerlogon` ENABLE KEYS */;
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
