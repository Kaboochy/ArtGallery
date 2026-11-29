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
-- Table structure for table `galleries`
--

DROP TABLE IF EXISTS `galleries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `galleries` (
  `GalleryID` int(11) NOT NULL AUTO_INCREMENT,
  `GalleryName` varchar(255) DEFAULT NULL,
  `GalleryNativeName` varchar(255) DEFAULT NULL,
  `GalleryCity` varchar(255) DEFAULT NULL,
  `GalleryCountry` varchar(255) DEFAULT NULL,
  `Latitude` double DEFAULT NULL,
  `Longitude` double DEFAULT NULL,
  `GalleryWebSite` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`GalleryID`),
  KEY `GalleryID` (`GalleryID`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `galleries`
--

LOCK TABLES `galleries` WRITE;
/*!40000 ALTER TABLE `galleries` DISABLE KEYS */;
INSERT INTO `galleries` VALUES (2,'Prado Museum','Museo del Prado','Madrid','Spain',40.413722,3.692412,'http://www.museodelprado.es/'),(3,'State Museum (Berlin)','Staatliche Museen','Berlin','Germany',52.50861,13.36472,'http://www.smb.museum/'),(4,'Uffizi Museum','Galleria degli Uffizi','Florence','Italy',43.76863888,11.25521,'http://www.polomuseale.firenze.it/en/musei/?m=uffizi'),(5,'National Gallery','National Gallery','London','UK',51.5086,-0.1283,'http://www.nationalgallery.org.uk/'),(6,'Metropolitan Museum of Art','Metropolitan Museum of Art','New York City','USA',40.7794472,-73.963111,'http://www.metmuseum.org'),(7,'National Gallery of Art','National Gallery of Art','Washington, DC','USA',38.89147,-77.02001,'http://www.nga.gov/content/ngaweb.html'),(11,'The Art Institute of Chicago','The Art Institute of Chicago','Chicago','USA',41.8794444,-87.62388,'http://www.artic.edu/'),(13,'Philadelphia Museum of Art','Philadelphia Museum of Art','Philadelphia','USA',39.966,-75.181,'http://www.philamuseum.org/'),(16,'Louvre Museum','Musée du Louvre','Paris','France',48.8611,2.33638,'http://www.louvre.fr/'),(17,'Tate Britain','Tate Britain','London','UK',51.490833,-0.127222,'http://www.tate.org.uk/visit/tate-britain'),(18,'Art History Museum (Vienna)','Kunsthistorisches Museum','Vienna','Austria',48.2037,16.3614,'http://www.khm.at/'),(19,'Musée d\'Orsay','Musée d\'Orsay','Paris','France',48.86,2.327,'http://www.musee-orsay.fr/'),(20,'Museum of Modern Art','Museum of Modern Art','New York','USA',40.761484,73.977664,'http://www.moma.org/'),(22,'Belvedere Gallery','Österreichische Galerie Belvedere','Vienna','Austria',48.19138,16.38,'http://www.belvedere.at/'),(24,'Hermitage Museum','Hermitage Museum','St. Petersburg','Russia',59.941,30.3129,'http://www.hermitagemuseum.org/'),(27,'J. Paul Getty Museum','J. Paul Getty Museum','Los Angeles','USA',34.0775,-118.475,'http://www.getty.edu/museum/'),(28,'National Gallery of Norway','Nationalgalleriet','Oslo','Norway',59.9162,10.7375,'http://www.nasjonalmuseet.no/'),(29,'Van Gogh Museum','Van Gogh Museum','Amsterdam','Netherlands',52.358417,4.881083,'http://www.vangoghmuseum.nl/'),(30,'Rijksmuseum','Rijksmuseum','Amsterdam','Netherlands',52.36,4.885278,'http://www.rijksmuseum.nl/'),(32,'Royal Picture Gallery Mauritshuis','Royal Picture Gallery Mauritshuis','The Hague','Netherlands',52.080556,4.314444,'http://www.mauritshuis.nl/'),(34,'Musée du Petit Palais','Petit Palais','Paris','France',48.866084,2.314759,'http://www.parismusees.paris.fr/'),(35,'Solomon R. Guggenheim Museum','Solomon R. Guggenheim Museum','New York','USA',40.782975,-73.958992,'http://www.guggenheim.org/new-york'),(36,'The Courtauld Institute of Art','The Courtauld Institute of Art','London','UK',51.510833,-0.117222,'http://www.courtauld.ac.uk/'),(37,'Barnes Foundation','Barnes Foundation','Philadelphia','USA',39.960659,-75.172523,'http://www.barnesfoundation.org/'),(38,'Sistine Chapel','Sistine Chapel','Rome','Italy',41.903056,12.454444,'http://mv.vatican.va/'),(41,'Gemäldegalerie','Gemäldegalerie','Berlin','Germany',52.508472,13.365417,'http://www.smb.museum/'),(42,'Brooklyn Museum','Brooklyn Museum','New York','USA',40.671306,-73.96375,'http://www.brooklynmuseum.org/'),(43,'Old Masters Gallery','Gemäldegalerie Alte Meister','Dresden','Germany',51.053611,13.734722,'http://www.skd.museum/'),(49,'Museum of Fine Arts','Museum of Fine Arts','Boston','USA',42.339167,-71.094167,'http://www.mfa.org/'),(50,'National Gallery of Scotland','National Gallery of Scotland','Edinburgh','Scotland',55.950917,-3.195667,'http://www.nationalgalleries.org/'),(51,'Albright–Knox Art Gallery','Albright–Knox Art Gallery','Buffalo','USA',42.932078,-78.877072,'http://www.albrightknox.org/'),(52,'Detroit Institute of Arts','Detroit Institute of Arts','Detroit','USA',42.359292,-83.064797,'http://www.dia.org/'),(70,'Indianapolis Museum of Art','Indianapolis Museum of Art','Indianapolis','USA',39.8259,-86.1855,'http://www.imamuseum.org/'),(81,'Brera Art Gallery','Pinacoteca di Brera','Milan','Italy',45.471944,9.188056,'http://www.brera.beniculturali.it/');
/*!40000 ALTER TABLE `galleries` ENABLE KEYS */;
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
