-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: Hospital_database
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
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `appointment_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `appointment_date` datetime NOT NULL,
  `status` varchar(20) NOT NULL,
  PRIMARY KEY (`appointment_id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient_list` (`patient_id`),
  CONSTRAINT `appointment_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor_list` (`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO `appointment` VALUES (1,358,12,'2027-01-06 10:20:00','Confirmed'),(2,271,62,'2027-01-06 13:00:00','Confirmed'),(3,32,44,'2027-01-06 14:00:00','Confirmed'),(4,503,35,'2027-01-06 15:00:00','Confirmed'),(5,116,39,'2027-01-07 09:20:00','Scheduled'),(6,257,68,'2027-01-07 09:40:00','Scheduled'),(7,197,74,'2027-01-07 11:00:00','Scheduled'),(8,425,99,'2027-01-07 15:40:00','Confirmed'),(9,12,32,'2027-01-07 16:00:00','Scheduled'),(10,149,65,'2027-01-07 16:40:00','Confirmed'),(11,367,38,'2027-01-08 14:40:00','Scheduled'),(12,282,57,'2027-01-08 15:40:00','Confirmed'),(13,421,22,'2027-01-11 10:40:00','Confirmed'),(14,290,91,'2027-01-11 15:20:00','Confirmed'),(15,101,34,'2027-01-12 15:20:00','Confirmed'),(16,274,62,'2027-01-12 15:20:00','Confirmed'),(17,276,86,'2027-01-12 15:20:00','Scheduled'),(18,127,89,'2027-01-13 13:20:00','Rescheduled'),(19,90,28,'2027-01-14 13:00:00','Scheduled'),(20,538,77,'2027-01-15 09:20:00','Rescheduled'),(21,430,59,'2027-01-15 09:40:00','Confirmed'),(22,85,82,'2027-01-15 09:40:00','Confirmed'),(23,593,96,'2027-01-15 16:20:00','Confirmed'),(24,321,89,'2027-01-18 10:20:00','Confirmed'),(25,392,64,'2027-01-18 11:00:00','Confirmed'),(26,262,53,'2027-01-18 11:40:00','Scheduled'),(27,104,87,'2027-01-18 14:40:00','Confirmed'),(28,88,65,'2027-01-19 10:00:00','Scheduled'),(29,483,48,'2027-01-19 10:40:00','Confirmed'),(30,232,26,'2027-01-19 11:00:00','Scheduled'),(31,461,70,'2027-01-19 16:20:00','Scheduled'),(32,175,83,'2027-01-20 09:00:00','Confirmed'),(33,78,13,'2027-01-20 12:20:00','Scheduled'),(34,389,53,'2027-01-20 16:40:00','Confirmed'),(35,270,26,'2027-01-21 11:20:00','Scheduled'),(36,569,53,'2027-01-21 12:00:00','Confirmed'),(37,427,78,'2027-01-21 13:00:00','Confirmed'),(38,413,41,'2027-01-21 14:00:00','Scheduled'),(39,13,63,'2027-01-21 16:20:00','Scheduled'),(40,29,75,'2027-01-21 16:20:00','Confirmed'),(41,473,28,'2027-01-22 10:40:00','Scheduled'),(42,568,83,'2027-01-22 11:20:00','Scheduled'),(43,19,23,'2027-01-22 16:20:00','Rescheduled'),(44,486,7,'2027-01-25 11:00:00','Scheduled'),(45,457,72,'2027-01-26 12:40:00','Confirmed'),(46,188,39,'2027-01-26 13:20:00','Confirmed'),(47,166,29,'2027-01-26 15:00:00','Scheduled'),(48,105,18,'2027-01-27 09:20:00','Confirmed'),(49,497,48,'2027-01-27 13:20:00','Scheduled'),(50,111,78,'2027-01-27 16:40:00','Scheduled'),(51,479,65,'2027-01-28 09:00:00','Confirmed'),(52,553,95,'2027-01-28 09:20:00','Confirmed'),(53,167,100,'2027-01-28 10:00:00','Scheduled'),(54,397,79,'2027-01-28 13:40:00','Scheduled'),(55,118,80,'2027-01-28 16:40:00','Rescheduled'),(56,353,11,'2027-01-29 10:00:00','Scheduled'),(57,137,68,'2027-01-29 11:20:00','Scheduled'),(58,113,67,'2027-01-29 15:40:00','Confirmed'),(59,354,14,'2027-02-01 11:00:00','Scheduled'),(60,256,56,'2027-02-01 15:20:00','Confirmed'),(61,209,75,'2027-02-02 09:20:00','Rescheduled'),(62,68,18,'2027-02-02 10:40:00','Rescheduled'),(63,420,45,'2027-02-02 12:20:00','Scheduled'),(64,169,6,'2027-02-02 14:00:00','Confirmed'),(65,54,1,'2027-02-02 15:20:00','Confirmed'),(66,474,90,'2027-02-03 13:40:00','Confirmed'),(67,480,59,'2027-02-03 14:40:00','Confirmed'),(68,571,12,'2027-02-03 16:00:00','Scheduled'),(69,549,38,'2027-02-04 10:20:00','Scheduled'),(70,327,68,'2027-02-04 13:20:00','Rescheduled'),(71,361,47,'2027-02-05 12:20:00','Confirmed'),(72,489,70,'2027-02-05 16:40:00','Scheduled'),(73,322,83,'2027-02-08 11:00:00','Scheduled'),(74,278,1,'2027-02-08 12:20:00','Confirmed'),(75,551,61,'2027-02-08 13:20:00','Rescheduled'),(76,174,72,'2027-02-09 13:00:00','Scheduled'),(77,275,84,'2027-02-09 14:40:00','Rescheduled'),(78,286,87,'2027-02-10 10:40:00','Scheduled'),(79,21,82,'2027-02-10 11:00:00','Scheduled'),(80,342,86,'2027-02-10 16:20:00','Confirmed'),(81,91,25,'2027-02-11 09:40:00','Scheduled'),(82,484,9,'2027-02-11 10:00:00','Scheduled'),(83,20,3,'2027-02-11 12:20:00','Confirmed'),(84,505,74,'2027-02-11 16:40:00','Scheduled'),(85,79,32,'2027-02-12 15:40:00','Confirmed'),(86,418,73,'2027-02-15 09:00:00','Scheduled'),(87,371,12,'2027-02-15 09:20:00','Scheduled'),(88,200,40,'2027-02-15 10:40:00','Rescheduled'),(89,546,24,'2027-02-15 12:00:00','Confirmed'),(90,268,86,'2027-02-16 14:40:00','Scheduled'),(91,77,8,'2027-02-17 10:40:00','Confirmed'),(92,83,13,'2027-02-17 11:00:00','Confirmed'),(93,208,72,'2027-02-17 11:40:00','Rescheduled'),(94,24,52,'2027-02-18 09:40:00','Confirmed'),(95,416,90,'2027-02-18 13:40:00','Scheduled'),(96,395,44,'2027-02-19 11:00:00','Scheduled'),(97,120,89,'2027-02-19 15:20:00','Scheduled'),(98,401,25,'2027-02-22 14:40:00','Rescheduled'),(99,419,8,'2027-02-23 09:40:00','Scheduled'),(100,289,32,'2027-02-23 10:20:00','Scheduled'),(101,255,91,'2027-02-23 12:20:00','Confirmed'),(102,324,94,'2027-02-24 12:20:00','Scheduled'),(103,494,16,'2027-02-24 16:00:00','Scheduled'),(104,444,72,'2027-02-24 16:00:00','Scheduled'),(105,403,70,'2027-02-25 10:00:00','Confirmed'),(106,25,31,'2027-02-25 13:20:00','Confirmed'),(107,429,70,'2027-02-26 09:00:00','Scheduled'),(108,586,92,'2027-03-01 12:20:00','Scheduled'),(109,304,96,'2027-03-01 14:20:00','Scheduled'),(110,236,26,'2027-03-01 15:20:00','Scheduled'),(111,123,72,'2027-03-02 13:40:00','Scheduled'),(112,491,62,'2027-03-02 16:00:00','Scheduled'),(113,540,54,'2027-03-03 14:20:00','Confirmed'),(114,179,23,'2027-03-04 16:00:00','Confirmed'),(115,556,15,'2027-03-05 10:20:00','Scheduled'),(116,390,90,'2027-03-05 15:00:00','Confirmed'),(117,573,36,'2027-03-08 12:00:00','Scheduled'),(118,133,51,'2027-03-08 12:20:00','Confirmed'),(119,17,91,'2027-03-08 13:00:00','Confirmed'),(120,238,18,'2027-03-08 13:20:00','Confirmed'),(121,550,25,'2027-03-09 11:20:00','Confirmed'),(122,355,89,'2027-03-09 13:20:00','Scheduled'),(123,347,66,'2027-03-09 15:00:00','Confirmed'),(124,376,63,'2027-03-10 09:00:00','Confirmed'),(125,440,43,'2027-03-15 12:00:00','Rescheduled'),(126,578,85,'2027-03-15 12:40:00','Rescheduled'),(127,398,21,'2027-03-15 16:20:00','Scheduled'),(128,261,21,'2027-03-16 09:40:00','Confirmed'),(129,415,47,'2027-03-16 11:00:00','Scheduled'),(130,219,19,'2027-03-16 13:00:00','Confirmed'),(131,143,11,'2027-03-17 13:20:00','Scheduled'),(132,140,13,'2027-03-17 15:20:00','Confirmed'),(133,185,95,'2027-03-17 16:40:00','Confirmed'),(134,303,46,'2027-03-18 14:20:00','Scheduled'),(135,264,56,'2027-03-19 12:20:00','Confirmed'),(136,171,26,'2027-03-22 13:00:00','Confirmed'),(137,346,79,'2027-03-22 15:20:00','Confirmed'),(138,441,79,'2027-03-23 10:20:00','Confirmed'),(139,151,53,'2027-03-23 12:40:00','Confirmed'),(140,196,44,'2027-03-23 16:20:00','Confirmed'),(141,202,5,'2027-03-24 09:00:00','Scheduled'),(142,406,65,'2027-03-24 09:00:00','Scheduled'),(143,182,28,'2027-03-24 09:40:00','Confirmed'),(144,94,74,'2027-03-24 10:20:00','Scheduled'),(145,372,34,'2027-03-24 15:00:00','Scheduled'),(146,237,38,'2027-03-25 10:00:00','Scheduled'),(147,331,2,'2027-03-25 15:40:00','Rescheduled'),(148,173,55,'2027-03-26 11:00:00','Rescheduled'),(149,124,58,'2027-03-26 15:40:00','Confirmed'),(150,43,98,'2027-03-26 16:00:00','Scheduled'),(151,141,33,'2027-03-29 11:00:00','Scheduled'),(152,291,85,'2027-03-29 12:20:00','Confirmed'),(153,312,43,'2027-03-29 15:20:00','Scheduled'),(154,492,29,'2027-03-30 12:00:00','Confirmed'),(155,561,31,'2027-03-30 13:00:00','Confirmed'),(156,584,61,'2027-03-30 15:00:00','Scheduled'),(157,115,24,'2027-03-30 15:20:00','Confirmed'),(158,399,27,'2027-03-31 11:40:00','Rescheduled'),(159,456,59,'2027-03-31 12:00:00','Scheduled'),(160,138,2,'2027-03-31 15:40:00','Rescheduled'),(161,599,30,'2027-04-01 13:40:00','Scheduled'),(162,163,50,'2027-04-01 14:20:00','Rescheduled'),(163,249,71,'2027-04-05 13:00:00','Rescheduled'),(164,499,75,'2027-04-06 13:40:00','Scheduled'),(165,8,92,'2027-04-06 16:20:00','Scheduled'),(166,126,66,'2027-04-07 09:40:00','Scheduled'),(167,194,94,'2027-04-07 13:40:00','Scheduled'),(168,50,9,'2027-04-08 12:20:00','Scheduled'),(169,95,52,'2027-04-09 15:20:00','Scheduled'),(170,428,51,'2027-04-09 15:40:00','Confirmed'),(171,129,21,'2027-04-12 09:40:00','Confirmed'),(172,244,55,'2027-04-13 09:40:00','Scheduled'),(173,108,18,'2027-04-13 16:20:00','Scheduled'),(174,363,36,'2027-04-15 09:40:00','Scheduled'),(175,263,39,'2027-04-15 15:40:00','Rescheduled'),(176,155,54,'2027-04-15 16:00:00','Scheduled'),(177,475,21,'2027-04-16 11:20:00','Scheduled'),(178,63,6,'2027-04-16 11:40:00','Confirmed'),(179,566,14,'2027-04-19 11:00:00','Scheduled'),(180,87,20,'2027-04-19 12:40:00','Confirmed'),(181,260,58,'2027-04-20 09:20:00','Confirmed'),(182,512,4,'2027-04-20 10:40:00','Scheduled'),(183,147,10,'2027-04-20 14:40:00','Confirmed'),(184,482,82,'2027-04-21 11:20:00','Scheduled'),(185,62,33,'2027-04-21 11:40:00','Scheduled'),(186,121,30,'2027-04-21 14:00:00','Scheduled'),(187,536,43,'2027-04-21 14:00:00','Scheduled'),(188,295,69,'2027-04-21 15:20:00','Scheduled'),(189,458,16,'2027-04-26 11:20:00','Scheduled'),(190,269,56,'2027-04-26 11:20:00','Scheduled'),(191,562,82,'2027-04-26 12:00:00','Confirmed'),(192,506,14,'2027-04-27 09:40:00','Scheduled'),(193,426,36,'2027-04-27 11:20:00','Rescheduled'),(194,288,100,'2027-04-28 09:00:00','Confirmed'),(195,158,10,'2027-04-28 14:40:00','Scheduled'),(196,377,88,'2027-04-28 14:40:00','Scheduled'),(197,344,88,'2027-04-29 10:00:00','Scheduled'),(198,251,47,'2027-04-30 09:20:00','Confirmed'),(199,360,66,'2027-04-30 09:40:00','Scheduled'),(200,180,59,'2027-04-30 11:00:00','Rescheduled'),(201,189,93,'2027-04-30 11:20:00','Confirmed'),(202,341,77,'2027-04-30 13:00:00','Scheduled'),(203,447,20,'2027-04-30 13:40:00','Scheduled'),(204,488,7,'2027-05-03 10:00:00','Confirmed'),(205,597,81,'2027-05-04 15:00:00','Confirmed'),(206,60,78,'2027-05-04 16:20:00','Confirmed'),(207,328,86,'2027-05-10 12:20:00','Scheduled'),(208,44,17,'2027-05-11 12:00:00','Confirmed'),(209,414,61,'2027-05-11 12:00:00','Confirmed'),(210,493,20,'2027-05-11 13:00:00','Rescheduled'),(211,554,6,'2027-05-12 15:20:00','Scheduled'),(212,114,57,'2027-05-13 13:00:00','Confirmed'),(213,296,29,'2027-05-13 13:20:00','Scheduled'),(214,1,84,'2027-05-14 14:40:00','Rescheduled'),(215,490,35,'2027-05-14 15:00:00','Scheduled'),(216,588,94,'2027-05-17 10:20:00','Rescheduled'),(217,495,20,'2027-05-17 14:20:00','Confirmed'),(218,332,61,'2027-05-18 09:40:00','Rescheduled'),(219,99,24,'2027-05-18 15:40:00','Scheduled'),(220,302,12,'2027-05-19 13:00:00','Scheduled'),(221,589,91,'2027-05-19 16:20:00','Confirmed'),(222,548,97,'2027-05-19 16:20:00','Scheduled'),(223,501,3,'2027-05-20 15:20:00','Scheduled'),(224,280,43,'2027-05-21 14:20:00','Scheduled'),(225,557,75,'2027-05-21 15:40:00','Scheduled'),(226,364,69,'2027-05-24 11:00:00','Scheduled'),(227,192,69,'2027-05-24 13:00:00','Rescheduled'),(228,435,32,'2027-05-24 15:00:00','Scheduled'),(229,128,6,'2027-05-24 16:00:00','Scheduled'),(230,136,35,'2027-05-25 09:00:00','Rescheduled'),(231,214,60,'2027-05-25 10:40:00','Scheduled'),(232,422,81,'2027-05-25 12:00:00','Confirmed'),(233,564,67,'2027-05-25 14:00:00','Rescheduled'),(234,226,49,'2027-05-26 09:40:00','Scheduled'),(235,504,49,'2027-05-26 10:20:00','Scheduled'),(236,410,81,'2027-05-26 13:40:00','Scheduled'),(237,15,26,'2027-05-26 15:20:00','Confirmed'),(238,436,46,'2027-05-27 09:00:00','Rescheduled'),(239,531,33,'2027-05-27 09:20:00','Confirmed'),(240,142,64,'2027-05-27 10:20:00','Scheduled'),(241,552,47,'2027-05-27 16:20:00','Confirmed'),(242,293,78,'2027-05-27 16:40:00','Confirmed'),(243,45,14,'2027-05-28 09:40:00','Confirmed'),(244,23,93,'2027-05-28 10:40:00','Confirmed'),(245,405,60,'2027-05-28 14:40:00','Rescheduled'),(246,316,90,'2027-05-28 15:00:00','Scheduled'),(247,382,2,'2027-05-28 16:40:00','Scheduled'),(248,227,29,'2027-05-28 16:40:00','Scheduled'),(249,313,45,'2027-05-31 10:20:00','Confirmed'),(250,92,88,'2027-05-31 14:40:00','Confirmed'),(251,587,69,'2027-06-01 11:20:00','Scheduled'),(252,437,84,'2027-06-01 14:00:00','Rescheduled'),(253,131,89,'2027-06-02 13:00:00','Scheduled'),(254,470,33,'2027-06-02 16:00:00','Confirmed'),(255,514,71,'2027-06-02 16:40:00','Scheduled'),(256,570,13,'2027-06-03 09:00:00','Confirmed'),(257,112,4,'2027-06-03 15:00:00','Scheduled'),(258,186,20,'2027-06-03 15:20:00','Scheduled'),(259,585,24,'2027-06-04 13:20:00','Scheduled'),(260,199,61,'2027-06-07 14:00:00','Confirmed'),(261,438,83,'2027-06-08 11:00:00','Confirmed'),(262,383,94,'2027-06-08 11:20:00','Confirmed'),(263,125,27,'2027-06-08 13:20:00','Scheduled'),(264,595,55,'2027-06-09 14:40:00','Rescheduled'),(265,117,92,'2027-06-09 14:40:00','Scheduled'),(266,432,27,'2027-06-10 11:00:00','Scheduled'),(267,424,96,'2027-06-10 12:20:00','Scheduled'),(268,580,100,'2027-06-10 13:40:00','Rescheduled'),(269,384,100,'2027-06-11 14:00:00','Confirmed'),(270,222,57,'2027-06-11 15:20:00','Confirmed'),(271,170,91,'2027-06-11 16:00:00','Scheduled'),(272,36,99,'2027-06-15 12:40:00','Scheduled'),(273,145,31,'2027-06-16 10:20:00','Scheduled'),(274,560,16,'2027-06-17 09:40:00','Scheduled'),(275,527,1,'2027-06-17 10:00:00','Rescheduled'),(276,161,37,'2027-06-17 14:40:00','Scheduled'),(277,35,86,'2027-06-18 13:40:00','Scheduled'),(278,464,71,'2027-06-21 09:00:00','Scheduled'),(279,187,38,'2027-06-21 11:40:00','Confirmed'),(280,279,44,'2027-06-21 15:20:00','Confirmed'),(281,203,22,'2027-06-22 16:00:00','Scheduled'),(282,294,9,'2027-06-23 10:00:00','Scheduled'),(283,204,62,'2027-06-24 09:20:00','Scheduled'),(284,165,18,'2027-06-24 13:20:00','Scheduled'),(285,201,92,'2027-06-25 13:00:00','Confirmed'),(286,537,34,'2027-06-28 09:00:00','Scheduled'),(287,582,69,'2027-06-28 12:40:00','Confirmed'),(288,139,78,'2027-06-28 14:00:00','Scheduled'),(289,47,13,'2027-06-29 10:20:00','Scheduled'),(290,287,8,'2027-06-29 10:40:00','Rescheduled'),(291,460,19,'2027-06-29 12:40:00','Confirmed'),(292,508,45,'2027-06-30 10:00:00','Confirmed'),(293,477,19,'2027-06-30 12:20:00','Scheduled'),(294,55,96,'2027-06-30 12:40:00','Rescheduled'),(295,407,45,'2027-06-30 13:20:00','Rescheduled'),(296,306,54,'2027-06-30 14:40:00','Confirmed'),(297,463,50,'2027-07-01 10:00:00','Scheduled'),(298,330,17,'2027-07-01 11:20:00','Scheduled'),(299,76,76,'2027-07-01 16:20:00','Scheduled'),(300,93,10,'2027-07-02 12:20:00','Scheduled');
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disease_list`
--

DROP TABLE IF EXISTS `disease_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disease_list` (
  `disease_id` int NOT NULL,
  `disease_name` varchar(40) NOT NULL,
  PRIMARY KEY (`disease_id`),
  UNIQUE KEY `disease_name` (`disease_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disease_list`
--

LOCK TABLES `disease_list` WRITE;
/*!40000 ALTER TABLE `disease_list` DISABLE KEYS */;
INSERT INTO `disease_list` VALUES (2,'Asthma'),(8,'Atrial Fibrillation'),(17,'Breast Cancer'),(14,'Chronic Kidney Disease'),(4,'COPD'),(6,'Coronary Artery Disease'),(15,'Depression'),(16,'Epilepsy'),(12,'Gastro-oesophageal Reflux Disease'),(7,'Heart Failure'),(3,'Hypertension'),(9,'Hypothyroidism'),(13,'Irritable Bowel Syndrome'),(10,'Osteoarthritis'),(5,'Pneumonia'),(18,'Prostate Cancer'),(19,'Psoriasis'),(11,'Rheumatoid Arthritis'),(1,'Type 2 Diabetes'),(20,'Urinary Tract Infection');
/*!40000 ALTER TABLE `disease_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disease_medication`
--

DROP TABLE IF EXISTS `disease_medication`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disease_medication` (
  `disease_id` int NOT NULL,
  `medication_id` int NOT NULL,
  PRIMARY KEY (`disease_id`,`medication_id`),
  KEY `medication_id` (`medication_id`),
  CONSTRAINT `disease_medication_ibfk_1` FOREIGN KEY (`disease_id`) REFERENCES `disease_list` (`disease_id`),
  CONSTRAINT `disease_medication_ibfk_2` FOREIGN KEY (`medication_id`) REFERENCES `medication_list` (`medication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disease_medication`
--

LOCK TABLES `disease_medication` WRITE;
/*!40000 ALTER TABLE `disease_medication` DISABLE KEYS */;
INSERT INTO `disease_medication` VALUES (5,1),(10,1),(11,1),(13,1),(17,1),(18,1),(20,1),(1,2),(2,3),(4,3),(1,4),(6,4),(14,4),(3,5),(14,5),(3,6),(7,6),(14,6),(12,7),(9,8),(5,9),(20,9),(10,10),(11,10),(6,11),(6,12),(12,13),(3,14),(6,14),(7,14),(8,14),(6,15),(1,16),(15,17),(17,18),(10,19),(2,20),(4,20),(11,20),(17,20),(7,21),(14,21),(8,22),(3,23),(7,23),(14,23),(15,24),(19,25),(2,26),(4,26),(4,27),(5,27),(18,28),(16,29),(1,30);
/*!40000 ALTER TABLE `disease_medication` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disease_specialist`
--

DROP TABLE IF EXISTS `disease_specialist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disease_specialist` (
  `disease_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  PRIMARY KEY (`disease_id`,`doctor_id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `disease_specialist_ibfk_1` FOREIGN KEY (`disease_id`) REFERENCES `disease_list` (`disease_id`),
  CONSTRAINT `disease_specialist_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor_list` (`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disease_specialist`
--

LOCK TABLES `disease_specialist` WRITE;
/*!40000 ALTER TABLE `disease_specialist` DISABLE KEYS */;
INSERT INTO `disease_specialist` VALUES (3,1),(6,1),(7,1),(8,1),(17,2),(18,2),(16,3),(2,4),(4,4),(5,4),(1,5),(9,5),(12,6),(13,6),(19,7),(1,8),(2,8),(3,8),(9,8),(12,8),(15,8),(20,8),(14,9),(18,9),(20,9),(1,10),(2,10),(3,10),(9,10),(12,10),(15,10),(20,10),(3,11),(6,11),(7,11),(8,11),(3,12),(6,12),(7,12),(8,12),(17,13),(18,13),(2,14),(4,14),(5,14),(1,15),(9,15),(16,16),(12,17),(13,17),(19,18),(14,19),(18,19),(20,19),(12,20),(13,20),(1,21),(2,21),(3,21),(9,21),(12,21),(15,21),(20,21),(1,22),(2,22),(3,22),(9,22),(12,22),(15,22),(20,22),(1,23),(9,23),(1,24),(2,24),(3,24),(9,24),(12,24),(15,24),(20,24),(10,25),(11,25),(19,26),(1,27),(2,27),(3,27),(9,27),(12,27),(15,27),(20,27),(16,28),(3,29),(6,29),(7,29),(8,29),(14,30),(18,30),(20,30),(17,31),(18,31),(1,32),(9,32),(19,33),(2,34),(4,34),(5,34),(12,35),(13,35),(3,36),(6,36),(7,36),(8,36),(14,37),(18,37),(20,37),(1,38),(2,38),(3,38),(9,38),(12,38),(15,38),(20,38),(17,39),(18,39),(17,40),(18,40),(10,41),(11,41),(3,42),(6,42),(7,42),(8,42),(19,43),(1,44),(9,44),(1,45),(2,45),(3,45),(9,45),(12,45),(15,45),(20,45),(17,46),(18,46),(16,47),(12,48),(13,48),(2,49),(4,49),(5,49),(1,50),(9,50),(10,51),(11,51),(19,52),(14,53),(18,53),(20,53),(14,54),(18,54),(20,54),(2,55),(4,55),(5,55),(19,56),(1,57),(2,57),(3,57),(9,57),(12,57),(15,57),(20,57),(10,58),(11,58),(10,59),(11,59),(12,60),(13,60),(19,61),(3,62),(6,62),(7,62),(8,62),(1,63),(9,63),(2,64),(4,64),(5,64),(17,65),(18,65),(16,66),(10,67),(11,67),(14,68),(18,68),(20,68),(1,69),(2,69),(3,69),(9,69),(12,69),(15,69),(20,69),(16,70),(14,71),(18,71),(20,71),(1,72),(2,72),(3,72),(9,72),(12,72),(15,72),(20,72),(1,73),(9,73),(1,74),(2,74),(3,74),(9,74),(12,74),(15,74),(20,74),(3,75),(6,75),(7,75),(8,75),(10,76),(11,76),(17,77),(18,77),(14,78),(18,78),(20,78),(19,79),(2,80),(4,80),(5,80),(12,81),(13,81),(1,82),(2,82),(3,82),(9,82),(12,82),(15,82),(20,82),(1,83),(2,83),(3,83),(9,83),(12,83),(15,83),(20,83),(2,84),(4,84),(5,84),(12,85),(13,85),(14,86),(18,86),(20,86),(10,87),(11,87),(16,88),(3,89),(6,89),(7,89),(8,89),(12,90),(13,90),(1,91),(2,91),(3,91),(9,91),(12,91),(15,91),(20,91),(16,92),(16,93),(19,94),(2,95),(4,95),(5,95),(1,96),(2,96),(3,96),(9,96),(12,96),(15,96),(20,96),(17,97),(18,97),(1,98),(9,98),(10,99),(11,99),(14,100),(18,100),(20,100);
/*!40000 ALTER TABLE `disease_specialist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_list`
--

DROP TABLE IF EXISTS `doctor_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_list` (
  `doctor_id` int NOT NULL,
  `first_name` varchar(20) DEFAULT NULL,
  `last_name` varchar(20) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `specialty` varchar(20) DEFAULT NULL,
  `hospital_id` int NOT NULL,
  PRIMARY KEY (`doctor_id`),
  KEY `hospital_id` (`hospital_id`),
  CONSTRAINT `doctor_list_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospital_list` (`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_list`
--

LOCK TABLES `doctor_list` WRITE;
/*!40000 ALTER TABLE `doctor_list` DISABLE KEYS */;
INSERT INTO `doctor_list` VALUES (1,'Eleanor','Whitfield','1974-03-12','14 Birch Road, Northmere, NM2 5TD','Cardiology',1),(2,'Rajesh','Patel','1969-11-02','7 Orchard Close, Northmere, NM3 8QL','Oncology',1),(3,'Fiona','Mackenzie','1981-07-24','52 Lambton Street, Northmere, NM1 6HP','Neurology',1),(4,'Thomas','Hargreaves','1977-01-30','3 Croft Avenue, Northmere, NM4 2EW','Respiratory Medicine',1),(5,'Amara','Okafor','1985-09-15','91 Station Parade, Northmere, NM2 9BY','Endocrinology',1),(6,'Daniel','Prescott','1972-05-08','28 Hollis Gardens, Northmere, NM5 1JT','Gastroenterology',1),(7,'Sophie','Brannigan','1990-12-19','Flat 4, 16 Quay Court, Northmere, NM1 3RA','Dermatology',1),(8,'Marcus','Ellery','1979-04-03','21 Priory Gardens, Aldwick Green, AG2 4NS','General Practice',2),(9,'Priya','Nair','1983-08-27','8 Weaver Row, Aldwick Green, AG1 7DF','Urology',2),(10,'Gareth','Llewellyn','1968-10-11','45 Mill Lane, Wexcombe, WX3 2PH','General Practice',3),(11,'Helen','Throssell','1971-02-21','12 Cardigan Way, Harrowfield, HF5 3LB','Cardiology',4),(12,'Oluwaseun','Adeyemi','1980-06-14','37 Pinfold Road, Harrowfield, HF2 6QZ','Cardiology',4),(13,'Catherine','Rowntree','1975-12-05','6 University Mews, Brackenridge, BR6 1UA','Oncology',5),(14,'Imran','Siddiqui','1982-03-29','19 Fairview Drive, Brackenridge, BR4 8HT','Respiratory Medicine',5),(15,'Laura','Hendry','1988-10-09','73 Cedar Street, Brackenridge, BR2 5MX','Endocrinology',5),(16,'Benedict','Aldous','1966-07-18','2 The Chantry, Brackenridge, BR6 9EG','Neurology',5),(17,'Mei Ling','Chen','1984-01-22','40 Hartley Road, Brackenridge, BR3 7SD','Gastroenterology',5),(18,'Jack','Moorcroft','1991-05-31','Flat 9, 5 Dyer Street, Brackenridge, BR1 4PN','Dermatology',5),(19,'Nadia','Rahman','1978-09-02','58 Kestrel Close, Brackenridge, BR5 2YW','Urology',5),(20,'Peter','Danvers','1973-11-26','11 Vale Terrace, Thornbury Vale, TV4 3KC','Gastroenterology',6),(21,'Rebecca','Tolliver','1986-04-17','64 Ashby Road, Thornbury Vale, TV2 9RL','General Practice',6),(22,'Alistair','Gray','1964-08-08','4 Cross Lane, Marlowe Cross, MC1 5HJ','General Practice',7),(23,'Ruth','Abernathy','1976-02-14','33 Kingsmere Parade, Kingsmere, KM7 2BQ','Endocrinology',8),(24,'Samuel','Obi','1989-06-06','15 Linnet Road, Kingsmere, KM3 6TD','General Practice',8),(25,'Jonathan','Kerslake','1970-10-23','82 Park Terrace, Ashworth, AP9 1WE','Orthopaedics',9),(26,'Hannah','Pritchard','1987-12-01','9 Willow Walk, Ashworth, AP5 7NA','Dermatology',9),(27,'Callum','Dewhurst','1993-03-15','26 Harbour Row, Fenwick Bay, FB2 4GS','General Practice',10),(28,'Margaret','Ingleby','1967-01-09','17 Royal Crescent, Ravensholt, RH8 3PF','Neurology',11),(29,'Vikram','Desai','1974-07-30','48 Elmfield Road, Ravensholt, RH4 6YB','Cardiology',11),(30,'Oliver','Strickland','1981-11-12','5 Thorne Gardens, Ravensholt, RH2 9LU','Urology',11),(31,'Abigail','Cartwright','1979-05-25','61 Bellfield Avenue, Ravensholt, RH7 1DR','Oncology',11),(32,'Kwame','Mensah','1985-08-04','23 Sutton Lane, Ravensholt, RH5 8QT','Endocrinology',11),(33,'Isla','Thornton','1992-02-27','Flat 2, 30 Market Place, Ravensholt, RH1 2NG','Dermatology',11),(34,'Neil','Bannister','1972-09-19','14 Station Road, Ellesby, EL3 5HZ','Respiratory Medicine',12),(35,'Fatima','Hussain','1983-04-11','69 Cranmer Street, Ellesby, EL1 8WK','Gastroenterology',12),(36,'George','Whitaker','1965-12-28','3 Glebe Close, Ellesby, EL4 2AD','Cardiology',12),(37,'Charlotte','Aspinall','1988-06-20','27 Bramley Road, Ellesby, EL2 7PS','Urology',12),(38,'Dennis','Fairclough','1962-03-07','10 Church Lane, Cobbleton, CB4 6EN','General Practice',13),(39,'Annabel','Crichton','1976-10-16','8 Hawthorn Close, Oakhampton, OK5 2TX','Oncology',14),(40,'Mohammed','Yusuf','1980-01-05','55 Meadow Drive, Oakhampton, OK3 9BU','Oncology',14),(41,'Stuart','Penhaligon','1978-07-13','36 Bridge Street, Stonebridge, SB6 1RG','Orthopaedics',15),(42,'Elizabeth','Marsden','1971-04-22','92 Tanners Row, Stonebridge, SB2 5YE','Cardiology',15),(43,'Rosalind','Quinn','1984-11-08','20 Abbey Road, Dunmore, DM2 3LF','Dermatology',16),(44,'Tariq','Mahmood','1977-08-31','7 Rowan Way, Dunmore, DM4 8JA','Endocrinology',16),(45,'Beth','Calloway','1990-05-02','13 Linden Way, Lindenhurst, LH1 7QC','General Practice',17),(46,'Alexander','Pemberley','1968-02-17','4 Campus Gardens, Westerleigh, WL3 5SB','Oncology',19),(47,'Sunita','Kapoor','1975-06-09','31 Moorside Road, Westerleigh, WL1 2HD','Neurology',19),(48,'William','Hartnell','1982-10-28','85 Lime Avenue, Westerleigh, WL5 9NT','Gastroenterology',19),(49,'Grace','Oyelaran','1986-03-03','22 Foxglove Close, Westerleigh, WL2 6PX','Respiratory Medicine',19),(50,'Ewan','Cairns','1979-12-14','47 Holt Road, Westerleigh, WL4 1AY','Endocrinology',19),(51,'Lucy','Brightwell','1991-09-21','Flat 6, 12 Mill Court, Westerleigh, WL1 8EQ','Orthopaedics',19),(52,'Anthony','Redfern','1973-01-26','68 Beechwood Drive, Pennington, PN2 4HR','Dermatology',18),(53,'Zara','Qureshi','1987-07-07','9 Ferndale Street, Westerleigh, WL5 4GH','Urology',19),(54,'Philip','Ashdown','1969-05-19','29 Moorland Avenue, Carrowdale, CD8 2KT','Urology',20),(55,'Joanna','Merriweather','1981-02-10','15 Heron Close, Carrowdale, CD3 6RB','Respiratory Medicine',20),(56,'Rhys','Davenport','1994-08-23','Flat 3, 7 Dale Street, Carrowdale, CD1 9FN','Dermatology',20),(57,'Susan','Holroyd','1966-11-30','18 Elm Grove, Hollinsworth, HW4 3PE','General Practice',21),(58,'Martin','Wetherby','1972-03-25','34 Alder Street, Alderbrook, AB6 5JD','Orthopaedics',22),(59,'Anjali','Mehta','1985-10-01','5 Brook Meadow, Alderbrook, AB2 8LQ','Orthopaedics',22),(60,'Robert','Lockwood','1970-07-04','12 Quayside, Saltmarsh, SM2 4YA','Gastroenterology',23),(61,'Emily','Sandford','1989-01-18','41 Marsh Lane, Saltmarsh, SM1 7TS','Dermatology',23),(62,'Duncan','Fitzgerald','1967-09-12','102 Greystoke Road, Greystoke Vale, GV5 2HX','Cardiology',24),(63,'Yasmin','Karim','1978-04-06','16 Beacon Close, Greystoke Vale, GV3 9NR','Endocrinology',24),(64,'Harold','Pickersgill','1963-06-27','3 The Paddock, Greystoke Vale, GV1 4LE','Respiratory Medicine',24),(65,'Naomi','Eastwood','1983-12-09','59 Ridgeway, Greystoke Vale, GV4 6QB','Oncology',24),(66,'Christopher','Vance','1976-02-02','24 Oakley Road, Greystoke Vale, GV2 8DP','Neurology',24),(67,'Megan','Roper','1990-10-14','Flat 11, 8 High Row, Greystoke Vale, GV5 7YC','Orthopaedics',24),(68,'Ibrahim','Sheikh','1981-08-18','37 Whinfield Drive, Greystoke Vale, GV3 1FT','Urology',24),(69,'Tracey','Winterbourne','1985-05-29','9 Meadow Lane, Meadowfield, MF3 5WZ','General Practice',25),(70,'Adrian','Blackwood','1974-11-15','60 High Street, Tarnbury, TB1 3PN','Neurology',26),(71,'Kelly','Ormerod','1987-03-20','18 Chapel Lane, Tarnbury, TB2 9AG','Urology',26),(72,'Patricia','Oldfield','1969-01-31','27 Eleanor Place, Kingsmere, KM2 6HU','General Practice',27),(73,'Sanjay','Venkatesh','1980-09-26','44 Ladywell Road, Kingsmere, KM4 1SE','Endocrinology',27),(74,'Mark','Tennant','1975-07-21','14 Orchard Road, Whitcombe, WC9 7BD','General Practice',28),(75,'Victoria','Langford','1977-10-05','73 Fields Road, Beaumont Fields, BF4 2NQ','Cardiology',29),(76,'David','Okonkwo','1984-02-08','21 Sycamore Avenue, Beaumont Fields, BF2 8RJ','Orthopaedics',29),(77,'Francesca','Moretti','1973-06-16','5 Foundry Lane, Ironbridge, IB1 9TA','Oncology',30),(78,'Henry','Calderbank','1966-12-22','38 Central Square, Ironbridge, IB1 2WP','Urology',30),(79,'Leah','Goldsmith','1988-04-30','Flat 7, 19 Forge Street, Ironbridge, IB3 5LY','Dermatology',30),(80,'Rohan','Bhatt','1982-11-03','66 Telford Road, Ironbridge, IB2 4ES','Respiratory Medicine',30),(81,'Alice','Thackeray','1979-08-13','11 Gorse Close, Ironbridge, IB4 7DU','Gastroenterology',30),(82,'Lawrence','Pemble','1971-03-18','23 Larkspur Drive, Larkspur, LK6 3HN','General Practice',31),(83,'Chloe','Ratcliffe','1992-06-25','8 Rose Lane, Rosedale, RD2 9QB','General Practice',32),(84,'Gordon','Tweedie','1968-09-07','52 Eastgrove Avenue, Eastgrove, EG7 4FD','Respiratory Medicine',33),(85,'Aisha','Bello','1986-01-14','17 Parkside, Eastgrove, EG3 8TX','Gastroenterology',33),(86,'Nathan','Culpepper','1990-07-29','29 Grove Road, Eastgrove, EG5 2JL','Urology',33),(87,'Brenda','Haworth','1964-04-12','31 Moor Road, Cheswick, CM3 6AP','Orthopaedics',34),(88,'Ian','Kingsley','1970-02-23','19 Winifred Street, Wexcombe, WX1 8DS','Neurology',35),(89,'Shirin','Moradi','1981-05-17','6 Beacon Hill, Wexcombe, WX2 4NF','Cardiology',35),(90,'Toby','Anstruther','1989-11-24','Flat 5, 14 Mill Row, Wexcombe, WX3 7GE','Gastroenterology',35),(91,'Joan','Greenhalgh','1965-10-02','13 Haven Close, Havenbury, HB5 9LR','General Practice',36),(92,'Leonard','Ashcroft','1969-08-15','26 Synapse Way, Kelsworth, KW4 5BT','Neurology',37),(93,'Deepa','Krishnan','1978-12-11','4 Linwood Gardens, Kelsworth, KW2 3YQ','Neurology',37),(94,'Gemma','Holbrook','1991-03-04','45 Heath Road, Pemberton Heath, PH8 1UD','Dermatology',38),(95,'Terence','Bagshaw','1973-09-30','12 Birkdale Close, Pemberton Heath, PH3 6WH','Respiratory Medicine',38),(96,'Dorothy','Wainwright','1967-05-06','7 Yarrow Street, Yarrowby, YB2 2KE','General Practice',39),(97,'Julian','Pascoe','1975-01-20','88 Trevanion Hill, Trevanion, TR9 4PA','Oncology',40),(98,'Bethan','Rowlands','1983-07-17','15 Harbour Lane, Trevanion, TR4 7DX','Endocrinology',40),(99,'Kieran','Tregear','1987-10-26','34 Chapel Street, Trevanion, TR2 1LJ','Orthopaedics',40),(100,'Salma','Haddad','1980-03-09','21 Penrose Road, Trevanion, TR6 8SN','Urology',40);
/*!40000 ALTER TABLE `doctor_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hospital_list`
--

DROP TABLE IF EXISTS `hospital_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospital_list` (
  `hospital_id` int NOT NULL,
  `hospital_name` varchar(50) NOT NULL,
  `address` varchar(50) NOT NULL,
  `number_of_beds` int NOT NULL,
  `hospital_type` varchar(50) NOT NULL,
  `accreditation_date` date NOT NULL,
  `emergency_services` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospital_list`
--

LOCK TABLES `hospital_list` WRITE;
/*!40000 ALTER TABLE `hospital_list` DISABLE KEYS */;
INSERT INTO `hospital_list` VALUES (1,'Northmere Royal Infirmary','1 Infirmary Way, Northmere, NM1 4AB',940,'Teaching','2012-03-14','Yes'),(2,'St Aldric\'s General Hospital','22 Priory Road, Aldwick Green, AG2 7LQ',520,'General','2015-06-22','Yes'),(3,'Wexcombe Community Hospital','5 Mill Lane, Wexcombe, WX3 9PD',140,'Community','2018-09-05','No'),(4,'Harrowfield Specialist Heart Centre','90 Cardiac Drive, Harrowfield, HF5 1TZ',220,'Specialist','2019-02-11','No'),(5,'Brackenridge University Hospital','300 University Avenue, Brackenridge, BR6 3NE',870,'Teaching','2011-11-30','Yes'),(6,'Thornbury Vale General Hospital','14 Vale Street, Thornbury Vale, TV4 8HS',460,'General','2016-04-19','Yes'),(7,'Marlowe Cross Community Hospital','3 Cross Road, Marlowe Cross, MC1 2YU',118,'Community','2020-07-08','No'),(8,'Kingsmere Children\'s Hospital','48 Kingsmere Parade, Kingsmere, KM7 5RB',310,'Specialist','2014-10-02','Yes'),(9,'Ashworth Park Hospital','67 Park Terrace, Ashworth, AP9 4GF',380,'General','2013-05-16','Yes'),(10,'Fenwick Bay Community Hospital','8 Harbour View, Fenwick Bay, FB2 6WA',105,'Community','2022-01-27','No'),(11,'Ravensholt Royal Hospital','2 Royal Crescent, Ravensholt, RH8 1JN',780,'Teaching','2010-08-12','Yes'),(12,'Ellesby District General Hospital','115 Station Road, Ellesby, EL3 7DX',610,'General','2017-03-03','Yes'),(13,'Cobbleton Community Hospital','19 Church Lane, Cobbleton, CB4 2MT',160,'Community','2021-05-20','Yes'),(14,'Oakhampton Cancer Centre','7 Hawthorn Close, Oakhampton, OK5 9QL',240,'Specialist','2018-12-14','No'),(15,'Stonebridge General Hospital','41 Bridge Street, Stonebridge, SB6 4EP',540,'General','2012-09-25','Yes'),(16,'Dunmore St Columba Hospital','26 Abbey Road, Dunmore, DM2 8UH',430,'General','2019-06-30','Yes'),(17,'Lindenhurst Community Hospital','12 Linden Way, Lindenhurst, LH1 3BZ',130,'Community','2023-02-09','No'),(18,'Pennington Eye & Ear Hospital','33 Vision Row, Pennington, PN7 6CS',150,'Specialist','2015-11-18','No'),(19,'Westerleigh University Hospital','500 Campus Road, Westerleigh, WL3 2AR',990,'Teaching','2010-04-07','Yes'),(20,'Carrowdale General Hospital','72 Moorland Avenue, Carrowdale, CD8 5NY',690,'General','2014-07-23','Yes'),(21,'Hollinsworth Community Hospital','9 Elm Grove, Hollinsworth, HW4 1KF',190,'Community','2016-10-13','Yes'),(22,'Alderbrook Orthopaedic Hospital','58 Alder Street, Alderbrook, AB6 7TQ',200,'Specialist','2020-03-26','No'),(23,'Saltmarsh Royal Infirmary','4 Quayside, Saltmarsh, SM2 9LD',570,'General','2013-01-31','Yes'),(24,'Greystoke Vale Teaching Hospital','210 Greystoke Road, Greystoke Vale, GV5 4HW',820,'Teaching','2011-06-17','Yes'),(25,'Meadowfield Community Hospital','16 Meadow Lane, Meadowfield, MF3 8SA',112,'Community','2024-04-15','No'),(26,'Tarnbury General Hospital','85 High Street, Tarnbury, TB1 6PJ',480,'General','2017-08-29','Yes'),(27,'Queen Eleanor Maternity Hospital','1 Eleanor Place, Kingsmere, KM2 3XD',280,'Specialist','2012-12-05','No'),(28,'Whitcombe Community Hospital','21 Orchard Road, Whitcombe, WC9 2RE',145,'Community','2019-09-12','No'),(29,'Beaumont Fields General Hospital','130 Fields Road, Beaumont Fields, BF4 7GN',650,'General','2015-02-24','Yes'),(30,'Ironbridge Central Teaching Hospital','1 Central Square, Ironbridge, IB1 5UT',910,'Teaching','2010-10-21','Yes'),(31,'Larkspur Mental Health Hospital','44 Larkspur Drive, Larkspur, LK6 8FB',350,'Specialist','2016-05-09','No'),(32,'Rosedale Community Hospital','6 Rose Lane, Rosedale, RD2 4NH',175,'Community','2021-11-03','Yes'),(33,'Eastgrove General Hospital','99 Eastgrove Avenue, Eastgrove, EG7 1CY',400,'General','2018-03-21','Yes'),(34,'Cheswick Moor Hospital','27 Moor Road, Cheswick, CM3 9WB',330,'General','2022-08-17','No'),(35,'St Winifred\'s Teaching Hospital','15 Winifred Street, Wexcombe, WX1 6JP',760,'Teaching','2013-09-10','Yes'),(36,'Havenbury Community Hospital','11 Haven Close, Havenbury, HB5 3TL',125,'Community','2023-10-24','No'),(37,'Kelsworth Neurological Centre','62 Synapse Way, Kelsworth, KW4 2EA',180,'Specialist','2017-01-18','No'),(38,'Pemberton Heath General Hospital','78 Heath Road, Pemberton Heath, PH8 5QS',590,'General','2014-04-01','Yes'),(39,'Yarrowby Community Hospital','3 Yarrow Street, Yarrowby, YB2 7DN',155,'Community','2020-12-08','Yes'),(40,'Trevanion Royal Teaching Hospital','250 Trevanion Hill, Trevanion, TR9 1LH',850,'Teaching','2011-02-28','Yes');
/*!40000 ALTER TABLE `hospital_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lab_results`
--

DROP TABLE IF EXISTS `lab_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lab_results` (
  `lab_result_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `test_type` varchar(30) NOT NULL,
  `result_value` decimal(10,1) NOT NULL,
  `test_date` date NOT NULL,
  PRIMARY KEY (`lab_result_id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `lab_results_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient_list` (`patient_id`),
  CONSTRAINT `lab_results_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor_list` (`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lab_results`
--

LOCK TABLES `lab_results` WRITE;
/*!40000 ALTER TABLE `lab_results` DISABLE KEYS */;
INSERT INTO `lab_results` VALUES (1,204,62,'Kidney Function Test',59.0,'2024-11-12'),(2,537,34,'Liver Function Test',75.0,'2024-11-13'),(3,196,44,'Blood Glucose',5.9,'2024-11-14'),(4,114,57,'Blood Glucose',4.9,'2024-12-02'),(5,171,26,'Liver Function Test',19.0,'2024-12-02'),(6,478,58,'Blood Glucose',6.3,'2024-12-02'),(7,7,12,'Blood Glucose',5.4,'2024-12-03'),(8,486,7,'Liver Function Test',52.0,'2024-12-04'),(9,88,65,'Liver Function Test',42.0,'2024-12-06'),(10,192,69,'Blood Glucose',5.7,'2024-12-10'),(11,245,36,'Kidney Function Test',108.0,'2024-12-10'),(12,533,30,'Blood Glucose',6.7,'2024-12-18'),(13,136,35,'Liver Function Test',16.0,'2024-12-23'),(14,510,82,'Liver Function Test',27.0,'2024-12-25'),(15,74,8,'Blood Glucose',6.5,'2024-12-26'),(16,482,82,'Cholesterol',4.6,'2024-12-26'),(17,471,7,'Full Blood Count',134.0,'2024-12-30'),(18,190,14,'Full Blood Count',120.0,'2025-01-01'),(19,451,7,'Liver Function Test',56.0,'2025-01-01'),(20,393,72,'Blood Glucose',5.0,'2025-01-03'),(21,381,1,'Liver Function Test',17.0,'2025-01-07'),(22,337,87,'Full Blood Count',120.0,'2025-01-13'),(23,163,50,'Blood Glucose',5.5,'2025-01-17'),(24,253,57,'Full Blood Count',146.0,'2025-01-22'),(25,121,30,'Kidney Function Test',29.0,'2025-01-23'),(26,228,70,'Full Blood Count',125.0,'2025-01-29'),(27,143,11,'Full Blood Count',151.0,'2025-01-31'),(28,238,18,'Full Blood Count',145.0,'2025-02-03'),(29,322,83,'Full Blood Count',146.0,'2025-02-05'),(30,237,38,'Liver Function Test',30.0,'2025-02-10'),(31,57,42,'Cholesterol',4.4,'2025-02-13'),(32,330,17,'Liver Function Test',18.0,'2025-02-13'),(33,375,93,'Full Blood Count',162.0,'2025-02-14'),(34,532,80,'Full Blood Count',143.0,'2025-02-14'),(35,67,47,'Full Blood Count',160.0,'2025-02-19'),(36,200,40,'Full Blood Count',124.0,'2025-02-19'),(37,209,75,'Cholesterol',5.2,'2025-02-20'),(38,219,19,'Kidney Function Test',73.0,'2025-02-21'),(39,435,32,'HbA1c',46.0,'2025-02-26'),(40,171,26,'Kidney Function Test',72.0,'2025-03-03'),(41,355,89,'Cholesterol',4.0,'2025-03-03'),(42,380,42,'Full Blood Count',133.0,'2025-03-04'),(43,80,43,'Kidney Function Test',93.0,'2025-03-05'),(44,125,27,'Blood Glucose',7.6,'2025-03-06'),(45,202,5,'Cholesterol',4.0,'2025-03-13'),(46,39,30,'Kidney Function Test',93.0,'2025-03-18'),(47,598,97,'Liver Function Test',32.0,'2025-03-19'),(48,358,12,'Blood Glucose',3.9,'2025-03-24'),(49,115,24,'Blood Glucose',6.0,'2025-03-28'),(50,543,9,'Kidney Function Test',71.0,'2025-03-28'),(51,161,37,'Liver Function Test',27.0,'2025-04-04'),(52,148,46,'Kidney Function Test',109.0,'2025-04-11'),(53,360,66,'Liver Function Test',23.0,'2025-04-11'),(54,490,35,'Blood Glucose',6.8,'2025-04-11'),(55,448,49,'Cholesterol',4.0,'2025-04-15'),(56,497,48,'Kidney Function Test',119.0,'2025-04-15'),(57,196,44,'Blood Glucose',6.3,'2025-05-01'),(58,410,81,'Kidney Function Test',65.0,'2025-05-01'),(59,389,53,'Kidney Function Test',46.0,'2025-05-02'),(60,459,67,'Blood Glucose',5.1,'2025-05-08'),(61,476,60,'Full Blood Count',145.0,'2025-05-09'),(62,257,68,'Kidney Function Test',125.0,'2025-05-12'),(63,22,22,'Blood Glucose',4.3,'2025-05-13'),(64,513,11,'Liver Function Test',31.0,'2025-05-15'),(65,345,34,'Full Blood Count',146.0,'2025-05-19'),(66,434,7,'Kidney Function Test',76.0,'2025-05-19'),(67,426,36,'Kidney Function Test',102.0,'2025-05-20'),(68,401,25,'Kidney Function Test',59.0,'2025-05-22'),(69,385,66,'Blood Glucose',4.8,'2025-05-23'),(70,37,38,'HbA1c',34.0,'2025-05-27'),(71,288,100,'Liver Function Test',11.0,'2025-05-28'),(72,306,54,'Kidney Function Test',70.0,'2025-05-29'),(73,354,14,'Full Blood Count',165.0,'2025-05-29'),(74,50,9,'Blood Glucose',6.2,'2025-06-06'),(75,78,13,'Full Blood Count',143.0,'2025-06-10'),(76,2,9,'Liver Function Test',50.0,'2025-06-16'),(77,146,26,'Full Blood Count',124.0,'2025-06-17'),(78,395,44,'HbA1c',52.0,'2025-06-18'),(79,569,53,'Kidney Function Test',67.0,'2025-06-18'),(80,328,86,'Blood Glucose',6.4,'2025-06-19'),(81,473,28,'Liver Function Test',53.0,'2025-06-20'),(82,493,20,'Full Blood Count',138.0,'2025-06-23'),(83,205,58,'Full Blood Count',132.0,'2025-06-24'),(84,279,44,'Cholesterol',5.0,'2025-06-24'),(85,39,30,'Kidney Function Test',93.0,'2025-06-25'),(86,444,72,'Full Blood Count',158.0,'2025-06-26'),(87,91,25,'Full Blood Count',138.0,'2025-06-27'),(88,316,90,'Liver Function Test',46.0,'2025-06-30'),(89,499,75,'Cholesterol',3.1,'2025-06-30'),(90,526,50,'Kidney Function Test',54.0,'2025-07-01'),(91,555,23,'Blood Glucose',6.1,'2025-07-01'),(92,119,24,'Full Blood Count',129.0,'2025-07-04'),(93,189,93,'Liver Function Test',95.0,'2025-07-04'),(94,119,24,'Liver Function Test',17.0,'2025-07-09'),(95,307,91,'Cholesterol',4.2,'2025-07-14'),(96,144,29,'Liver Function Test',14.0,'2025-07-16'),(97,589,91,'Full Blood Count',159.0,'2025-07-17'),(98,382,2,'Liver Function Test',30.0,'2025-07-23'),(99,344,88,'Liver Function Test',56.0,'2025-07-25'),(100,494,16,'Blood Glucose',5.0,'2025-08-01'),(101,254,96,'HbA1c',34.0,'2025-08-04'),(102,468,77,'Full Blood Count',115.0,'2025-08-04'),(103,402,58,'Full Blood Count',133.0,'2025-08-12'),(104,530,76,'Liver Function Test',32.0,'2025-08-14'),(105,564,67,'Liver Function Test',20.0,'2025-08-15'),(106,442,77,'Kidney Function Test',111.0,'2025-08-19'),(107,530,76,'Full Blood Count',120.0,'2025-08-19'),(108,400,30,'Full Blood Count',113.0,'2025-08-21'),(109,453,92,'Kidney Function Test',70.0,'2025-08-22'),(110,69,85,'Full Blood Count',123.0,'2025-08-25'),(111,500,57,'Blood Glucose',5.2,'2025-08-25'),(112,548,97,'Kidney Function Test',83.0,'2025-08-25'),(113,545,13,'Liver Function Test',47.0,'2025-08-26'),(114,578,85,'Liver Function Test',22.0,'2025-08-29'),(115,372,34,'Blood Glucose',6.1,'2025-09-03'),(116,59,53,'Kidney Function Test',51.0,'2025-09-05'),(117,346,79,'Blood Glucose',7.3,'2025-09-12'),(118,312,43,'Blood Glucose',7.8,'2025-09-15'),(119,253,57,'Cholesterol',4.7,'2025-09-16'),(120,438,83,'Kidney Function Test',99.0,'2025-09-18'),(121,467,59,'Full Blood Count',147.0,'2025-09-18'),(122,281,31,'Kidney Function Test',72.0,'2025-09-19'),(123,334,63,'Cholesterol',5.4,'2025-09-19'),(124,251,47,'Full Blood Count',120.0,'2025-09-22'),(125,433,31,'Full Blood Count',139.0,'2025-09-23'),(126,1,84,'Full Blood Count',144.0,'2025-09-24'),(127,8,92,'Kidney Function Test',86.0,'2025-09-24'),(128,216,1,'Cholesterol',6.4,'2025-09-26'),(129,226,49,'Kidney Function Test',74.0,'2025-09-26'),(130,332,61,'Liver Function Test',54.0,'2025-09-26'),(131,354,14,'Full Blood Count',149.0,'2025-09-26'),(132,111,78,'Full Blood Count',124.0,'2025-10-01'),(133,371,12,'Blood Glucose',7.4,'2025-10-02'),(134,185,95,'Full Blood Count',121.0,'2025-10-03'),(135,544,37,'Kidney Function Test',114.0,'2025-10-06'),(136,477,19,'Kidney Function Test',88.0,'2025-10-08'),(137,204,62,'Cholesterol',5.0,'2025-10-09'),(138,5,95,'Kidney Function Test',125.0,'2025-10-14'),(139,398,21,'Cholesterol',5.8,'2025-10-14'),(140,248,4,'Full Blood Count',146.0,'2025-10-15'),(141,69,85,'Blood Glucose',6.5,'2025-10-17'),(142,468,77,'Kidney Function Test',88.0,'2025-10-17'),(143,185,95,'Full Blood Count',129.0,'2025-10-20'),(144,487,97,'Kidney Function Test',92.0,'2025-10-29'),(145,111,78,'Full Blood Count',144.0,'2025-10-30'),(146,271,62,'Cholesterol',5.2,'2025-11-10'),(147,507,50,'Blood Glucose',4.7,'2025-11-12'),(148,499,75,'Cholesterol',5.6,'2025-11-18'),(149,118,80,'Full Blood Count',141.0,'2025-11-19'),(150,131,89,'Full Blood Count',132.0,'2025-11-20'),(151,139,78,'Kidney Function Test',70.0,'2025-11-20'),(152,295,69,'Cholesterol',5.0,'2025-11-21'),(153,53,44,'HbA1c',24.0,'2025-12-05'),(154,278,1,'Cholesterol',4.5,'2025-12-05'),(155,596,64,'Liver Function Test',17.0,'2025-12-05'),(156,283,28,'Liver Function Test',45.0,'2025-12-09'),(157,92,88,'Full Blood Count',128.0,'2025-12-15'),(158,233,80,'Full Blood Count',165.0,'2025-12-18'),(159,425,99,'Liver Function Test',72.0,'2025-12-18'),(160,574,28,'Kidney Function Test',61.0,'2025-12-18'),(161,130,55,'Full Blood Count',149.0,'2025-12-22'),(162,242,7,'Kidney Function Test',112.0,'2025-12-23'),(163,284,63,'HbA1c',54.0,'2025-12-29'),(164,333,25,'Liver Function Test',17.0,'2025-12-30'),(165,402,58,'Full Blood Count',141.0,'2025-12-30'),(166,488,7,'Blood Glucose',6.6,'2026-01-01'),(167,543,9,'Kidney Function Test',71.0,'2026-01-01'),(168,540,54,'Liver Function Test',26.0,'2026-01-02'),(169,582,69,'Kidney Function Test',69.0,'2026-01-02'),(170,20,3,'Blood Glucose',6.8,'2026-01-05'),(171,257,68,'Kidney Function Test',108.0,'2026-01-07'),(172,534,66,'Liver Function Test',35.0,'2026-01-07'),(173,343,35,'Kidney Function Test',57.0,'2026-01-12'),(174,223,96,'Kidney Function Test',63.0,'2026-01-14'),(175,161,37,'Liver Function Test',38.0,'2026-01-16'),(176,374,5,'Kidney Function Test',61.0,'2026-01-19'),(177,68,18,'Blood Glucose',7.3,'2026-01-22'),(178,297,50,'Blood Glucose',4.1,'2026-01-22'),(179,531,33,'Liver Function Test',43.0,'2026-01-26'),(180,588,94,'Liver Function Test',27.0,'2026-01-27'),(181,525,55,'Cholesterol',4.7,'2026-01-29'),(182,403,70,'Liver Function Test',46.0,'2026-01-30'),(183,21,82,'Liver Function Test',14.0,'2026-02-03'),(184,93,10,'Blood Glucose',11.6,'2026-02-05'),(185,522,60,'Liver Function Test',28.0,'2026-02-05'),(186,426,36,'Kidney Function Test',100.0,'2026-02-09'),(187,506,14,'Full Blood Count',131.0,'2026-02-10'),(188,154,19,'Kidney Function Test',52.0,'2026-02-13'),(189,228,70,'Liver Function Test',24.0,'2026-02-13'),(190,303,46,'Liver Function Test',28.0,'2026-02-19'),(191,528,48,'Full Blood Count',168.0,'2026-02-19'),(192,299,85,'Blood Glucose',5.4,'2026-02-20'),(193,376,63,'HbA1c',26.0,'2026-02-23'),(194,15,26,'Full Blood Count',128.0,'2026-02-25'),(195,512,4,'Full Blood Count',157.0,'2026-02-25'),(196,41,99,'Kidney Function Test',120.0,'2026-03-02'),(197,46,40,'Full Blood Count',127.0,'2026-03-02'),(198,255,91,'Blood Glucose',3.6,'2026-03-02'),(199,368,49,'Full Blood Count',130.0,'2026-03-09'),(200,298,30,'Full Blood Count',139.0,'2026-03-10'),(201,134,6,'Full Blood Count',151.0,'2026-03-12'),(202,129,21,'Cholesterol',6.6,'2026-03-13'),(203,197,74,'Liver Function Test',27.0,'2026-03-24'),(204,500,57,'Blood Glucose',6.7,'2026-03-24'),(205,520,8,'Full Blood Count',125.0,'2026-03-24'),(206,246,21,'Liver Function Test',23.0,'2026-03-27'),(207,542,49,'Kidney Function Test',78.0,'2026-03-27'),(208,258,65,'Full Blood Count',129.0,'2026-03-30'),(209,336,63,'HbA1c',45.0,'2026-03-31'),(210,489,70,'Liver Function Test',30.0,'2026-04-01'),(211,224,64,'Full Blood Count',152.0,'2026-04-09'),(212,450,46,'Full Blood Count',136.0,'2026-04-10'),(213,362,14,'Blood Glucose',6.7,'2026-04-21'),(214,379,34,'Cholesterol',4.1,'2026-04-21'),(215,397,79,'Liver Function Test',36.0,'2026-04-24'),(216,124,58,'Full Blood Count',133.0,'2026-04-27'),(217,128,6,'Full Blood Count',132.0,'2026-05-06'),(218,35,86,'Liver Function Test',21.0,'2026-05-08'),(219,496,59,'Liver Function Test',19.0,'2026-05-11'),(220,99,24,'Full Blood Count',134.0,'2026-05-12'),(221,229,16,'Blood Glucose',4.6,'2026-05-15'),(222,248,4,'Full Blood Count',124.0,'2026-05-18'),(223,557,75,'Cholesterol',3.9,'2026-05-19'),(224,169,6,'Blood Glucose',6.3,'2026-05-22'),(225,406,65,'Kidney Function Test',75.0,'2026-05-27'),(226,437,84,'Full Blood Count',126.0,'2026-05-27'),(227,412,80,'Full Blood Count',138.0,'2026-06-03'),(228,417,80,'Full Blood Count',124.0,'2026-06-05'),(229,120,89,'Cholesterol',7.1,'2026-06-08'),(230,234,5,'Blood Glucose',3.0,'2026-06-08'),(231,336,63,'Cholesterol',3.2,'2026-06-10'),(232,548,97,'Full Blood Count',131.0,'2026-06-12'),(233,317,35,'Full Blood Count',125.0,'2026-06-17'),(234,549,38,'Blood Glucose',5.9,'2026-06-19'),(235,132,79,'Liver Function Test',37.0,'2026-06-24'),(236,378,22,'HbA1c',40.0,'2026-06-25'),(237,571,12,'Cholesterol',5.6,'2026-06-30'),(238,230,6,'Full Blood Count',142.0,'2026-07-01'),(239,1,84,'Liver Function Test',10.0,'2026-07-03'),(240,550,25,'Cholesterol',6.6,'2026-07-06'),(241,385,66,'Kidney Function Test',81.0,'2026-07-13'),(242,126,66,'Liver Function Test',53.0,'2026-07-14'),(243,551,61,'Full Blood Count',137.0,'2026-07-15'),(244,33,73,'Kidney Function Test',83.0,'2026-07-17'),(245,568,83,'Kidney Function Test',125.0,'2026-07-17'),(246,262,53,'Kidney Function Test',47.0,'2026-07-20'),(247,572,46,'Kidney Function Test',64.0,'2026-07-21'),(248,137,68,'Kidney Function Test',56.0,'2026-07-22'),(249,476,60,'Blood Glucose',4.3,'2026-07-23'),(250,280,43,'Liver Function Test',44.0,'2026-07-27'),(251,262,53,'Full Blood Count',135.0,'2026-07-28'),(252,412,80,'Liver Function Test',18.0,'2026-07-30'),(253,17,91,'Full Blood Count',114.0,'2026-07-31'),(254,112,4,'Cholesterol',3.8,'2026-07-31'),(255,478,58,'Kidney Function Test',96.0,'2026-07-31'),(256,226,49,'Blood Glucose',4.8,'2026-08-04'),(257,106,57,'Full Blood Count',146.0,'2026-08-05'),(258,473,28,'Full Blood Count',124.0,'2026-08-05'),(259,440,43,'Liver Function Test',37.0,'2026-08-06'),(260,50,9,'Liver Function Test',24.0,'2026-08-10'),(261,278,1,'Cholesterol',4.6,'2026-08-13'),(262,361,47,'Liver Function Test',103.0,'2026-08-13'),(263,458,16,'Full Blood Count',163.0,'2026-08-14'),(264,112,4,'Liver Function Test',13.0,'2026-08-17'),(265,190,14,'Full Blood Count',124.0,'2026-08-18'),(266,343,35,'Full Blood Count',127.0,'2026-08-28'),(267,247,41,'Liver Function Test',51.0,'2026-09-02'),(268,255,91,'Liver Function Test',24.0,'2026-09-02'),(269,60,78,'Blood Glucose',4.3,'2026-09-03'),(270,139,78,'Full Blood Count',140.0,'2026-09-03'),(271,191,15,'Blood Glucose',4.8,'2026-09-07'),(272,379,34,'Full Blood Count',122.0,'2026-09-11'),(273,416,90,'Liver Function Test',29.0,'2026-09-14'),(274,307,91,'Full Blood Count',146.0,'2026-09-16'),(275,128,6,'Kidney Function Test',108.0,'2026-09-17'),(276,532,80,'Full Blood Count',169.0,'2026-09-18'),(277,538,77,'Full Blood Count',126.0,'2026-09-18'),(278,41,99,'Full Blood Count',133.0,'2026-09-21'),(279,397,79,'Liver Function Test',35.0,'2026-09-23'),(280,173,55,'Full Blood Count',127.0,'2026-10-05'),(281,280,43,'Liver Function Test',35.0,'2026-10-05'),(282,365,17,'Liver Function Test',19.0,'2026-10-05'),(283,78,13,'Full Blood Count',162.0,'2026-10-07'),(284,557,75,'Cholesterol',4.8,'2026-10-08'),(285,363,36,'Blood Glucose',5.1,'2026-10-09'),(286,439,87,'Kidney Function Test',94.0,'2026-10-09'),(287,195,100,'Kidney Function Test',72.0,'2026-10-13'),(288,73,88,'Blood Glucose',5.8,'2026-10-14'),(289,292,48,'Liver Function Test',49.0,'2026-10-15'),(290,546,24,'Kidney Function Test',106.0,'2026-10-21'),(291,106,57,'Full Blood Count',147.0,'2026-10-22'),(292,224,64,'Full Blood Count',122.0,'2026-10-22'),(293,229,16,'Blood Glucose',5.0,'2026-10-22'),(294,498,41,'Full Blood Count',137.0,'2026-10-22'),(295,189,93,'Full Blood Count',141.0,'2026-10-29'),(296,329,76,'Full Blood Count',125.0,'2026-11-02'),(297,370,2,'Kidney Function Test',101.0,'2026-11-04'),(298,35,86,'Blood Glucose',5.1,'2026-11-05'),(299,89,87,'Full Blood Count',131.0,'2026-11-05'),(300,28,87,'Liver Function Test',34.0,'2026-11-09');
/*!40000 ALTER TABLE `lab_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `list_all_prescription_by_patient_name`
--

DROP TABLE IF EXISTS `list_all_prescription_by_patient_name`;
/*!50001 DROP VIEW IF EXISTS `list_all_prescription_by_patient_name`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `list_all_prescription_by_patient_name` AS SELECT 
 1 AS `prescription_id`,
 1 AS `patient_last_name`,
 1 AS `patient_first_name`,
 1 AS `medication_name`,
 1 AS `dosage`,
 1 AS `doctor_name`,
 1 AS `prescription_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `list_doctor_at_largest_hospital`
--

DROP TABLE IF EXISTS `list_doctor_at_largest_hospital`;
/*!50001 DROP VIEW IF EXISTS `list_doctor_at_largest_hospital`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `list_doctor_at_largest_hospital` AS SELECT 
 1 AS `doctor_id`,
 1 AS `Doctor Name`,
 1 AS `specialty`,
 1 AS `hospital_name`,
 1 AS `number_of_beds`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `list_doctor_teaching_hospital_accredited_2015_2024`
--

DROP TABLE IF EXISTS `list_doctor_teaching_hospital_accredited_2015_2024`;
/*!50001 DROP VIEW IF EXISTS `list_doctor_teaching_hospital_accredited_2015_2024`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `list_doctor_teaching_hospital_accredited_2015_2024` AS SELECT 
 1 AS `doctor_id`,
 1 AS `doctor_name`,
 1 AS `specialty`,
 1 AS `hospital_name`,
 1 AS `accreditation_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `list_lab_result_hospital_accredited_2013_2020`
--

DROP TABLE IF EXISTS `list_lab_result_hospital_accredited_2013_2020`;
/*!50001 DROP VIEW IF EXISTS `list_lab_result_hospital_accredited_2013_2020`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `list_lab_result_hospital_accredited_2013_2020` AS SELECT 
 1 AS `lab_result_id`,
 1 AS `test_type`,
 1 AS `result_value`,
 1 AS `test_date`,
 1 AS `Patient Name`,
 1 AS `hospital_name`,
 1 AS `accreditation_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `list_lab_result_patient_over_age_60`
--

DROP TABLE IF EXISTS `list_lab_result_patient_over_age_60`;
/*!50001 DROP VIEW IF EXISTS `list_lab_result_patient_over_age_60`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `list_lab_result_patient_over_age_60` AS SELECT 
 1 AS `lab_result_id`,
 1 AS `patient_name`,
 1 AS `PatientAge`,
 1 AS `test_type`,
 1 AS `result_value`,
 1 AS `test_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `list_patient_at_small_hospital`
--

DROP TABLE IF EXISTS `list_patient_at_small_hospital`;
/*!50001 DROP VIEW IF EXISTS `list_patient_at_small_hospital`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `list_patient_at_small_hospital` AS SELECT 
 1 AS `patient_id`,
 1 AS `Patient Name`,
 1 AS `Address`,
 1 AS `Doctor Name`,
 1 AS `hospital_name`,
 1 AS `number_of_beds`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `list_pre2015_emergency_hospital`
--

DROP TABLE IF EXISTS `list_pre2015_emergency_hospital`;
/*!50001 DROP VIEW IF EXISTS `list_pre2015_emergency_hospital`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `list_pre2015_emergency_hospital` AS SELECT 
 1 AS `hospital_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `medication_list`
--

DROP TABLE IF EXISTS `medication_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medication_list` (
  `medication_id` int NOT NULL,
  `medication_name` varchar(20) NOT NULL,
  `dosage` varchar(30) NOT NULL,
  PRIMARY KEY (`medication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medication_list`
--

LOCK TABLES `medication_list` WRITE;
/*!40000 ALTER TABLE `medication_list` DISABLE KEYS */;
INSERT INTO `medication_list` VALUES (1,'Paracetamol','500mg tablet'),(2,'Metformin','500mg tablet'),(3,'Salbutamol','100mcg inhaler'),(4,'Atorvastatin','20mg tablet'),(5,'Amlodipine','5mg tablet'),(6,'Ramipril','5mg capsule'),(7,'Omeprazole','20mg capsule'),(8,'Levothyroxine','50mcg tablet'),(9,'Amoxicillin','500mg capsule'),(10,'Ibuprofen','400mg tablet'),(11,'Aspirin','75mg tablet'),(12,'Simvastatin','40mg tablet'),(13,'Lansoprazole','30mg capsule'),(14,'Bisoprolol','2.5mg tablet'),(15,'Clopidogrel','75mg tablet'),(16,'Gliclazide','80mg tablet'),(17,'Sertraline','50mg tablet'),(18,'Codeine phosphate','30mg tablet'),(19,'Co-codamol','30mg/500mg tablet'),(20,'Prednisolone','5mg tablet'),(21,'Furosemide','40mg tablet'),(22,'Warfarin','3mg tablet'),(23,'Losartan','50mg tablet'),(24,'Citalopram','20mg tablet'),(25,'Cetirizine','10mg tablet'),(26,'Beclometasone','200mcg inhaler'),(27,'Doxycycline','100mg capsule'),(28,'Tamsulosin','400mcg capsule'),(29,'Gabapentin','300mg capsule'),(30,'Insulin glargine','100units/ml injection');
/*!40000 ALTER TABLE `medication_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_list`
--

DROP TABLE IF EXISTS `patient_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_list` (
  `patient_id` int NOT NULL,
  `first_name` varchar(20) NOT NULL,
  `last_name` varchar(20) NOT NULL,
  `date_of_birth` date NOT NULL,
  `address` varchar(50) DEFAULT NULL,
  `doctor_id` int NOT NULL,
  PRIMARY KEY (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `patient_list_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctor_list` (`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_list`
--

LOCK TABLES `patient_list` WRITE;
/*!40000 ALTER TABLE `patient_list` DISABLE KEYS */;
INSERT INTO `patient_list` VALUES (1,'Samuel','Walker','1987-07-20','133 Windsor Close, Eastgrove, EG1 8EA',84),(2,'Joseph','Hunt','1942-07-05','114 Elm Grove, Aldwick Green, AG2 8XL',9),(3,'Matilda','Knight','1943-01-09','80 Park Avenue, Westerleigh, WL7 3ZG',50),(4,'Joan','Mason','1946-10-01','91 School Lane, Brackenridge, BR2 7YH',15),(5,'Florence','Adeyemi','2022-09-26','101 Victoria Road, Pemberton Heath, PH3 2TH',95),(6,'Olivia','Collins','1975-12-05','40 Lime Tree Avenue, Ravensholt, RH3 5WH',28),(7,'Charlotte','Gardner','1980-02-19','129 Meadow Way, Harrowfield, HF2 8FN',12),(8,'Amelia','Jenkins','1987-01-08','18 Beech Road, Kelsworth, KW5 4DS',92),(9,'Anika','Ward','2001-10-09','101 Bridge Street, Northmere, NM5 9YZ',3),(10,'Poppy','Price','2012-03-04','30 Willow Drive, Whitcombe, WC7 9AQ',74),(11,'Henry','O\'Connor','2021-07-16','107 Oak Avenue, Kingsmere, KM9 2HJ',23),(12,'Noah','Nicholson','1974-01-11','136 The Crescent, Ravensholt, RH2 2ZY',32),(13,'Liam','Murray','1972-01-03','18 George Street, Greystoke Vale, GV7 3NG',63),(14,'Ryan','Carter','1987-03-30','78 Queens Road, Wexcombe, WX7 6ZB',89),(15,'Diane','Marshall','1985-04-08','112 Oak Avenue, Ashworth, AP6 2TE',26),(16,'Daniel','Rees','2001-07-31','106 Rectory Lane, Stonebridge, SB4 9RB',41),(17,'Fatima','Trewin','1979-11-16','58 Station Road, Havenbury, HB3 1ZU',91),(18,'Joshua','Hill','2001-04-30','12 Elm Grove, Brackenridge, BR9 4JR',18),(19,'Samuel','Griffiths','2019-04-09','139 Mill Lane, Kingsmere, KM8 7HR',23),(20,'Niamh','Reid','1942-02-17','77 Victoria Road, Northmere, NM1 5LG',3),(21,'Terry','Cook','1971-07-30','35 Highfield Road, Larkspur, LK5 6FH',82),(22,'Thomas','Khan','2010-12-03','12 Mill Lane, Marlowe Cross, MC6 8WS',22),(23,'Abena','Bevan','1945-03-02','42 Cedar Close, Kelsworth, KW7 5JZ',93),(24,'Ryan','Wilson','1995-12-10','93 Hillside Road, Pennington, PN7 6RN',52),(25,'Thomas','Boateng','1975-07-24','122 Church Road, Ravensholt, RH5 2AZ',31),(26,'Alfie','Harrison','1942-06-11','125 Hillside Road, Brackenridge, BR9 4RY',19),(27,'Jacob','Ford','1936-04-07','78 Park Avenue, Lindenhurst, LH3 8UP',45),(28,'Bethan','Murphy','1950-03-21','23 Common Lane, Cheswick, CM8 4XN',87),(29,'Hassan','James','1992-10-20','1 Spring Gardens, Beaumont Fields, BF9 7NJ',75),(30,'Aisha','Begum','2004-07-26','71 South Parade, Ravensholt, RH4 6NG',32),(31,'Megan','Knight','1945-09-04','105 Common Lane, Ashworth, AP5 4EH',25),(32,'Ronald','Jenkins','1976-06-28','120 Common Lane, Dunmore, DM9 4BX',44),(33,'Amira','Lloyd','1967-09-06','32 Primrose Hill, Kingsmere, KM4 1ZX',73),(34,'Harry','Richardson','1995-05-18','12 South Parade, Eastgrove, EG8 5GB',84),(35,'Janet','Hill','1947-07-07','114 South Parade, Eastgrove, EG3 7PE',86),(36,'Diane','Simpson','1985-10-03','40 School Lane, Trevanion, TR4 5TF',99),(37,'Cerys','Morris','1942-09-30','47 The Crescent, Cobbleton, CB1 4AP',38),(38,'Trevor','Webb','1973-03-03','31 Oak Avenue, Greystoke Vale, GV2 6WN',62),(39,'Joseph','Tonkin','1971-03-22','83 Beech Road, Ravensholt, RH4 8YR',30),(40,'Julie','Griffiths','2024-02-03','88 Hillside Road, Dunmore, DM5 7DD',44),(41,'Imogen','Murray','2009-07-18','113 Queens Road, Trevanion, TR3 6YY',99),(42,'Joshua','Robinson','2019-07-26','71 George Street, Northmere, NM2 4QP',3),(43,'Aoife','James','1994-01-05','16 Rectory Lane, Trevanion, TR2 6RZ',98),(44,'Sheila','Shaw','2019-05-02','65 Queens Road, Brackenridge, BR6 3XN',17),(45,'Diane','Fox','1967-08-15','10 Hillside Road, Brackenridge, BR7 9XA',14),(46,'Mia','Lawson','1952-05-16','64 Park Avenue, Oakhampton, OK6 9SJ',40),(47,'Alfie','Trewin','1944-12-13','7 Chapel Street, Brackenridge, BR3 1EH',13),(48,'Doris','Hussain','1996-12-02','89 Rectory Lane, Oakhampton, OK4 3PN',39),(49,'Susan','Shaw','1969-02-05','125 Elm Grove, Wexcombe, WX5 7UF',88),(50,'Tunde','Spencer','1933-03-20','52 School Lane, Aldwick Green, AG9 9GP',9),(51,'Pauline','Tonkin','2025-04-26','57 Fairfield Road, Greystoke Vale, GV8 3HD',62),(52,'Archie','Jenkins','2006-11-07','6 Windsor Close, Stonebridge, SB5 1RJ',42),(53,'Chloe','Taylor','1993-06-06','41 Church Road, Dunmore, DM9 2GH',44),(54,'Archie','Robinson','1958-08-13','44 Green Lane, Northmere, NM4 5UZ',1),(55,'Noah','Green','1943-04-22','6 Park Avenue, Yarrowby, YB3 3EX',96),(56,'Edith','Treloar','1974-01-09','126 Queens Road, Northmere, NM8 6PN',4),(57,'Terry','Wilson','1950-08-14','79 Lansdowne Road, Stonebridge, SB2 1NR',42),(58,'Samuel','Trewin','1978-06-25','103 Chapel Street, Carrowdale, CD4 2HT',54),(59,'Trevor','Payne','1946-04-19','27 Elm Grove, Westerleigh, WL7 4UE',53),(60,'Sandra','Mills','2008-05-17','32 Primrose Hill, Ironbridge, IB7 7XE',78),(61,'Liam','Gibson','2010-04-11','105 Queens Road, Larkspur, LK8 5NZ',82),(62,'Daniel','Adeyemi','2004-12-30','41 Bridge Street, Ravensholt, RH4 1NT',33),(63,'Ryan','Pascoe','2013-08-22','56 Hillside Road, Northmere, NM5 9NL',6),(64,'Rohan','Mason','1980-08-10','52 Bridge Street, Carrowdale, CD3 1SR',54),(65,'Ella','Nwosu','1956-09-18','107 Spring Gardens, Stonebridge, SB1 6QN',41),(66,'Noah','Ellis','1970-01-29','76 Mill Lane, Fenwick Bay, FB6 1NF',27),(67,'Roger','Barker','1968-01-15','16 Orchard Close, Westerleigh, WL2 5LW',47),(68,'William','Webb','1974-10-26','125 Chapel Street, Brackenridge, BR6 4YQ',18),(69,'Sandra','Penrose','1958-05-28','55 Common Lane, Eastgrove, EG3 1RW',85),(70,'Ava','Hussain','1995-11-28','35 Rectory Lane, Ironbridge, IB4 1YJ',81),(71,'Alice','Fletcher','1980-02-16','131 Lime Tree Avenue, Oakhampton, OK4 9PN',40),(72,'Owen','Moore','1987-08-10','7 Common Lane, Meadowfield, MF8 9UB',69),(73,'Philip','Nwosu','2011-12-30','2 Oak Avenue, Wexcombe, WX4 9YH',88),(74,'Ella','Simpson','2007-11-08','10 Orchard Close, Aldwick Green, AG1 3PT',8),(75,'Sandra','Owen','1983-08-26','113 School Lane, Eastgrove, EG1 3TW',85),(76,'Malcolm','Rose','1944-06-15','74 Elm Grove, Beaumont Fields, BF6 5HB',76),(77,'Theo','Nwosu','1999-04-08','100 South Parade, Aldwick Green, AG4 9HW',8),(78,'Owen','Davies','2003-10-05','94 George Street, Brackenridge, BR4 2JT',13),(79,'Callum','Cook','1972-11-08','64 Victoria Road, Ravensholt, RH3 3ZB',32),(80,'Florence','Okafor','1964-03-28','133 Woodland Way, Dunmore, DM5 9TL',43),(81,'Daniel','Pascoe','1957-04-04','50 Church Road, Westerleigh, WL1 5RQ',49),(82,'Noah','Walker','2004-02-19','56 Meadow Way, Cobbleton, CB9 7QS',38),(83,'Lily','Pugh','1956-07-30','94 Spring Gardens, Brackenridge, BR3 1RQ',13),(84,'Colin','Cook','2017-01-13','96 George Street, Kingsmere, KM1 6PY',23),(85,'Edith','Jones','2006-05-13','104 Harvest Way, Larkspur, LK6 4ES',82),(86,'Sandra','Okafor','2002-05-15','126 Oak Avenue, Greystoke Vale, GV1 4QN',68),(87,'Roger','Jenkins','1981-06-19','28 Beech Road, Thornbury Vale, TV8 2WY',20),(88,'Noah','Ford','2003-06-24','102 Willow Drive, Greystoke Vale, GV3 2WX',65),(89,'Anika','Fox','1987-04-11','123 Mill Lane, Cheswick, CM9 7NR',87),(90,'Malcolm','James','1967-06-12','116 Orchard Close, Ravensholt, RH3 5TJ',28),(91,'Sandra','Ward','2022-09-27','128 Brook Street, Ashworth, AP1 1DW',25),(92,'Sandra','Davis','2001-07-10','66 Highfield Road, Wexcombe, WX7 8HJ',88),(93,'Stanley','Treloar','1992-01-16','134 Green Lane, Wexcombe, WX9 3XZ',10),(94,'Charlotte','Trewin','1952-01-17','55 Hillside Road, Whitcombe, WC8 7RE',74),(95,'Holly','Rose','2007-10-06','130 Cedar Close, Pennington, PN1 6ZU',52),(96,'Connor','Moore','1949-05-29','119 Kings Road, Saltmarsh, SM2 7AA',60),(97,'Callum','Walker','1955-04-11','90 Albert Street, Northmere, NM5 1NE',2),(98,'Ahmed','Hall','1961-02-17','108 Park Avenue, Tarnbury, TB2 6SF',71),(99,'Albert','Wood','2015-09-05','10 Clover Drive, Kingsmere, KM4 5FG',24),(100,'Grace','James','1989-11-18','16 The Crescent, Beaumont Fields, BF4 6TX',76),(101,'Matilda','Gibson','1979-12-17','35 Spring Gardens, Ellesby, EL1 3NH',34),(102,'Sheila','O\'Connor','2026-05-12','10 Orchard Close, Kingsmere, KM4 5JD',23),(103,'Bethan','Phillips','1974-01-09','61 Manor Road, Carrowdale, CD2 8UL',56),(104,'Fatima','Hunt','1994-08-12','140 South Parade, Cheswick, CM1 4LB',87),(105,'Sienna','Rodgers','2000-01-28','37 Lime Tree Avenue, Brackenridge, BR1 6FP',18),(106,'George','Turner','1948-05-01','26 Woodland Way, Hollinsworth, HW8 7FU',57),(107,'Stanley','Ford','1990-06-25','47 The Crescent, Wexcombe, WX5 4TJ',90),(108,'Edward','Edwards','2010-08-07','39 Common Lane, Brackenridge, BR5 7DP',18),(109,'Frank','Jones','1964-01-29','25 Green Lane, Northmere, NM7 5ZJ',1),(110,'Malcolm','Murphy','1987-12-31','72 Chapel Street, Trevanion, TR3 2XN',100),(111,'Trevor','Ellis','1955-06-16','13 West Street, Ironbridge, IB5 5RS',78),(112,'Henry','Wright','1947-05-19','100 South Parade, Northmere, NM1 1EY',4),(113,'Harry','Ward','1996-04-28','52 Willow Drive, Greystoke Vale, GV1 4XZ',67),(114,'Edith','Griffiths','1973-01-09','76 Lime Tree Avenue, Hollinsworth, HW3 9FX',57),(115,'Dylan','Rose','2011-05-17','47 High Street, Kingsmere, KM4 3UN',24),(116,'Holly','Mason','1984-11-22','15 Fairfield Road, Oakhampton, OK3 9FG',39),(117,'Pauline','Pugh','1955-05-14','36 Station Road, Kelsworth, KW4 4UE',92),(118,'Linda','Pearson','1991-10-20','121 Harvest Way, Ironbridge, IB4 1PG',80),(119,'Amira','James','2012-06-25','15 Beech Road, Kingsmere, KM7 8RQ',24),(120,'Erin','Holmes','1987-03-12','72 Lime Tree Avenue, Wexcombe, WX6 9YT',89),(121,'Joan','Griffiths','1959-01-29','73 Primrose Hill, Ravensholt, RH7 1BL',30),(122,'Hassan','Mills','1954-02-01','118 George Street, Ellesby, EL3 9AY',34),(123,'Frank','Ward','1966-05-15','6 Mill Lane, Kingsmere, KM2 6QJ',72),(124,'Sienna','Jones','1973-11-02','66 Willow Drive, Alderbrook, AB6 3DN',58),(125,'Ahmed','Williams','1968-07-03','134 South Parade, Fenwick Bay, FB2 1YX',27),(126,'Charlotte','Kaur','2016-07-19','87 Chapel Street, Greystoke Vale, GV8 5FS',66),(127,'Ali','Webb','1979-10-05','76 Beech Road, Wexcombe, WX6 5AB',89),(128,'Maureen','Hussain','2012-06-06','11 Harvest Way, Northmere, NM1 8XY',6),(129,'Alice','Sharma','1977-01-12','6 Station Road, Thornbury Vale, TV1 3NP',21),(130,'Aoife','Green','1956-01-08','123 South Parade, Carrowdale, CD8 8WA',55),(131,'Sheila','Pearson','1962-08-17','47 Elm Grove, Wexcombe, WX2 7AA',89),(132,'Rosie','Turner','2005-03-05','98 Clover Drive, Ironbridge, IB6 7GB',79),(133,'Albert','Cooper','1945-02-09','41 Elm Grove, Westerleigh, WL1 6AN',51),(134,'Colin','Ford','1945-12-07','82 Primrose Hill, Northmere, NM2 8QR',6),(135,'Niamh','Wilson','1978-01-23','62 Harvest Way, Brackenridge, BR6 3AX',19),(136,'Thomas','Phillips','1976-04-03','60 Queens Road, Ellesby, EL1 8TX',35),(137,'Evie','Fletcher','1942-03-12','8 Windsor Close, Greystoke Vale, GV4 7QN',68),(138,'Rosie','Pearson','1965-08-09','20 Clover Drive, Northmere, NM3 4XP',2),(139,'Ahmed','Hamilton','1948-05-12','126 Elm Grove, Ironbridge, IB1 3QA',78),(140,'Sienna','Trewin','1968-09-25','21 Willow Drive, Brackenridge, BR5 2GR',13),(141,'Carol','Powell','1986-11-08','120 Brook Street, Ravensholt, RH5 2FE',33),(142,'Derek','Parker','1990-04-15','23 Station Road, Greystoke Vale, GV3 3FF',64),(143,'Archie','Tonkin','1984-08-04','10 Beech Road, Harrowfield, HF6 3FD',11),(144,'Albert','Clarke','2021-10-07','49 Lansdowne Road, Ravensholt, RH3 1PE',29),(145,'Arjun','Pugh','2006-02-17','56 Rectory Lane, Ravensholt, RH7 8HJ',31),(146,'Florence','Lloyd','1992-06-17','140 North Road, Ashworth, AP4 3ZX',26),(147,'Anika','Byrne','1972-11-17','38 Highfield Road, Wexcombe, WX5 2ZA',10),(148,'Oliver','Kelly','2011-08-20','109 Lime Tree Avenue, Westerleigh, WL9 5TQ',46),(149,'Edward','Barker','1982-10-31','126 Hillside Road, Greystoke Vale, GV8 2SL',65),(150,'Sophia','Rodgers','1977-06-27','5 Hillside Road, Kingsmere, KM5 4HP',73),(151,'Amira','Okafor','1980-10-09','24 Common Lane, Westerleigh, WL4 1SN',53),(152,'Aisha','Holmes','1974-07-21','5 Lime Tree Avenue, Beaumont Fields, BF1 6AN',75),(153,'Florence','MacDonald','1949-08-24','77 Green Lane, Pennington, PN4 1FG',52),(154,'Kenneth','Webb','1983-08-30','136 West Street, Brackenridge, BR5 5EL',19),(155,'Owen','Clarke','1997-09-03','82 George Street, Carrowdale, CD9 4YE',54),(156,'Erin','Davis','1987-09-06','5 School Lane, Tarnbury, TB6 3TA',71),(157,'Barry','Baker','2026-03-28','24 Hillside Road, Beaumont Fields, BF7 4DU',75),(158,'Kenneth','Fletcher','2023-11-02','36 Highfield Road, Wexcombe, WX2 9JS',10),(159,'Frank','Smith','1967-12-17','34 Church Road, Harrowfield, HF1 8JE',11),(160,'Susan','Thomas','1967-10-08','52 Meadow Way, Ravensholt, RH1 7UL',33),(161,'William','Ward','1971-05-25','120 Park Avenue, Ellesby, EL8 1AU',37),(162,'Ava','Tucker','1982-08-07','12 Highfield Road, Carrowdale, CD5 3GS',54),(163,'Ronald','Morris','1987-03-09','139 Church Road, Westerleigh, WL3 8YZ',50),(164,'Kofi','Begum','2000-07-17','78 Kings Road, Westerleigh, WL5 9WQ',51),(165,'Connor','Parker','2002-04-27','48 Hillside Road, Brackenridge, BR4 3FT',18),(166,'Mia','Fox','1941-06-21','83 The Crescent, Ravensholt, RH6 3QN',29),(167,'Sienna','Hill','1959-06-06','64 Willow Drive, Trevanion, TR8 6YS',100),(168,'Ngozi','Quinn','1976-01-28','69 Victoria Road, Ellesby, EL9 6DT',35),(169,'Grace','Grant','1974-10-29','41 Chapel Street, Northmere, NM5 9BL',6),(170,'Derek','Smith','1978-01-13','27 Green Lane, Havenbury, HB2 1PA',91),(171,'Derek','Tucker','1941-12-01','94 Fairfield Road, Ashworth, AP7 5NS',26),(172,'Evie','Richardson','1978-12-14','108 High Street, Eastgrove, EG7 2DN',84),(173,'Holly','Hamilton','1984-12-29','17 Common Lane, Carrowdale, CD2 6DQ',55),(174,'Noah','Bailey','1985-06-09','19 Rectory Lane, Kingsmere, KM3 9ZE',72),(175,'Imogen','Lloyd','1960-01-30','87 Oak Avenue, Rosedale, RD8 1NX',83),(176,'James','Davies','1979-10-11','33 Lansdowne Road, Trevanion, TR2 6HS',97),(177,'Owen','Johnson','1976-08-02','10 Meadow Way, Northmere, NM4 8YF',5),(178,'Ava','Mitchell','2002-04-15','25 Lime Tree Avenue, Pemberton Heath, PH1 9NJ',94),(179,'Oscar','Elliott','2020-06-09','28 North Road, Kingsmere, KM1 1BN',23),(180,'Daniel','Cooper','1961-09-12','8 Fairfield Road, Alderbrook, AB2 8FQ',59),(181,'Cerys','Kelly','2017-09-15','79 Spring Gardens, Rosedale, RD5 2QL',83),(182,'Linda','Lawson','1971-02-12','29 West Street, Ravensholt, RH6 4QJ',28),(183,'Susan','Grant','1975-06-21','105 Church Road, Tarnbury, TB3 5AL',70),(184,'Archie','Reid','1995-10-18','20 Brook Street, Beaumont Fields, BF8 8RR',76),(185,'Doris','Bennett','2006-01-12','74 Willow Drive, Pemberton Heath, PH3 5WD',95),(186,'Jack','Griffiths','1999-04-29','66 George Street, Thornbury Vale, TV6 1QR',20),(187,'Tunde','White','1972-02-22','41 West Street, Cobbleton, CB7 6QF',38),(188,'Freddie','Lloyd','2021-09-14','110 Mill Lane, Oakhampton, OK4 6BP',39),(189,'Freddie','Green','2006-08-25','23 Queens Road, Kelsworth, KW7 6DX',93),(190,'Ngozi','Fisher','2021-03-25','15 Albert Street, Brackenridge, BR4 7WH',14),(191,'Imogen','MacDonald','2008-11-22','67 North Road, Brackenridge, BR1 4YL',15),(192,'Pauline','Gibson','1958-06-28','75 Fairfield Road, Meadowfield, MF9 1RJ',69),(193,'Dylan','Ford','1958-07-31','6 Lime Tree Avenue, Greystoke Vale, GV2 9RB',64),(194,'Malcolm','Taylor','1958-11-11','23 Victoria Road, Pemberton Heath, PH3 9LY',94),(195,'Arjun','Jones','1952-06-24','139 High Street, Trevanion, TR5 3RJ',100),(196,'Keith','Douglas','2010-06-08','48 Elm Grove, Dunmore, DM4 7LP',44),(197,'Owen','Williams','1946-10-19','91 Orchard Close, Whitcombe, WC7 6QZ',74),(198,'Jack','Chapman','2007-11-11','89 Meadow Way, Saltmarsh, SM7 4PT',61),(199,'William','Phillips','1966-08-17','137 Lansdowne Road, Saltmarsh, SM8 6WU',61),(200,'Pauline','Nwosu','2009-07-13','46 Chapel Street, Oakhampton, OK1 7TY',40),(201,'Imogen','Wilson','1981-07-08','88 Primrose Hill, Kelsworth, KW5 9ER',92),(202,'Alfie','Ford','1953-03-09','7 Windsor Close, Northmere, NM6 3UF',5),(203,'Aoife','Patel','2020-11-23','82 Woodland Way, Marlowe Cross, MC3 2TL',22),(204,'Imogen','Payne','1949-03-06','117 Common Lane, Greystoke Vale, GV7 7BS',62),(205,'Alice','Pugh','1946-06-15','108 Mill Lane, Alderbrook, AB8 9PE',58),(206,'Pauline','Williams','1993-05-12','95 Common Lane, Greystoke Vale, GV7 8RD',63),(207,'Roger','Lewis','1984-11-21','13 Brook Street, Carrowdale, CD1 6UG',55),(208,'Jack','Parker','1982-03-12','5 West Street, Kingsmere, KM1 9DH',72),(209,'Linda','Boateng','1942-11-12','79 Cedar Close, Beaumont Fields, BF5 2HG',75),(210,'Abena','Pugh','1994-02-11','84 School Lane, Brackenridge, BR2 9HN',16),(211,'Julie','Green','1957-06-27','29 Green Lane, Wexcombe, WX1 6LJ',88),(212,'Rhys','Bailey','1965-08-17','33 Highfield Road, Kingsmere, KM9 6TU',73),(213,'Liam','Simpson','1966-02-04','135 Primrose Hill, Oakhampton, OK5 9RD',40),(214,'Ivy','Howells','1966-10-03','69 Church Road, Saltmarsh, SM2 1UH',60),(215,'Ella','Hunter','1978-12-30','48 Mill Lane, Ironbridge, IB1 3AT',77),(216,'Alfie','Wood','1947-02-15','14 Mill Lane, Northmere, NM6 9FP',1),(217,'Freya','Howells','1980-04-26','41 South Parade, Northmere, NM5 5YN',5),(218,'Alice','Grant','1954-04-06','36 Bridge Street, Ironbridge, IB5 2TF',81),(219,'Thomas','Baker','1968-06-08','75 Elm Grove, Brackenridge, BR9 2YD',19),(220,'Zainab','Ford','1986-02-03','132 Windsor Close, Westerleigh, WL2 2QJ',48),(221,'Holly','Sharma','1964-04-10','131 High Street, Westerleigh, WL8 6ZJ',53),(222,'Oliver','Yates','1978-11-19','81 West Street, Hollinsworth, HW5 5EJ',57),(223,'Sophia','Johnson','1937-10-10','91 Orchard Close, Yarrowby, YB7 7TE',96),(224,'Barry','Kelly','2008-04-10','126 Albert Street, Greystoke Vale, GV9 9AH',64),(225,'Colin','Pearson','1971-04-15','68 Fairfield Road, Eastgrove, EG6 3PS',84),(226,'Joseph','Campbell','1966-11-11','130 Lansdowne Road, Westerleigh, WL4 2DB',49),(227,'Oscar','Quinn','1943-06-07','136 High Street, Ravensholt, RH4 6LX',29),(228,'Sandra','Shaw','1993-04-15','125 Rectory Lane, Tarnbury, TB7 1XJ',70),(229,'Anika','Turner','1973-05-02','84 Highfield Road, Brackenridge, BR3 3TZ',16),(230,'Ivy','Pugh','1952-06-02','38 Brook Street, Northmere, NM4 1ET',6),(231,'Lucas','Rodgers','1998-10-01','58 Queens Road, Westerleigh, WL9 2TS',47),(232,'Sheila','Powell','1982-03-17','24 Elm Grove, Ashworth, AP3 6GD',26),(233,'Arjun','Hunter','1983-04-28','12 Rectory Lane, Ironbridge, IB9 8QW',80),(234,'Frank','Kaur','2023-08-12','113 South Parade, Northmere, NM6 8NS',5),(235,'Liam','Spencer','1993-09-22','40 Elm Grove, Greystoke Vale, GV1 2BH',67),(236,'Erin','Griffiths','1943-04-30','102 School Lane, Ashworth, AP1 1SQ',26),(237,'Henry','Bevan','1945-08-11','99 Victoria Road, Cobbleton, CB9 3AH',38),(238,'Philip','Grant','2005-06-14','6 Park Avenue, Brackenridge, BR1 4QS',18),(239,'Grace','Byrne','1958-02-14','120 Green Lane, Pemberton Heath, PH6 9XH',94),(240,'Sienna','Byrne','1971-06-02','72 Clover Drive, Greystoke Vale, GV3 2TP',65),(241,'Edith','Clarke','1972-03-15','63 The Crescent, Trevanion, TR4 9UJ',98),(242,'Olivia','Ford','1984-09-25','63 School Lane, Northmere, NM8 2HU',7),(243,'Harry','Hughes','1931-11-27','52 Windsor Close, Kingsmere, KM8 4TY',73),(244,'Freddie','Owen','1981-03-26','68 Queens Road, Carrowdale, CD1 3HB',55),(245,'William','Nicholson','2024-07-04','122 Lime Tree Avenue, Ellesby, EL4 7AJ',36),(246,'Chloe','Johnson','1986-02-16','122 Rectory Lane, Thornbury Vale, TV1 7HE',21),(247,'Ahmed','Cook','1976-01-31','130 George Street, Stonebridge, SB2 4YP',41),(248,'Roger','Pascoe','1970-09-13','113 Beech Road, Northmere, NM4 8NB',4),(249,'Daniel','Hunter','1944-04-28','78 Common Lane, Tarnbury, TB6 3TQ',71),(250,'Arthur','Watts','1964-03-09','132 Bridge Street, Trevanion, TR5 9UU',98),(251,'Amira','Bennett','1998-07-02','92 North Road, Westerleigh, WL6 1TW',47),(252,'Diane','Howells','1947-02-28','125 The Crescent, Greystoke Vale, GV9 6BP',66),(253,'Jacob','Treloar','2005-11-04','76 Oak Avenue, Hollinsworth, HW3 5JU',57),(254,'Phoebe','Reid','1999-09-22','50 Fairfield Road, Yarrowby, YB2 5PE',96),(255,'Linda','Thompson','1986-01-11','57 Lansdowne Road, Havenbury, HB8 1EW',91),(256,'Rohan','Palmer','1987-08-15','117 The Crescent, Carrowdale, CD5 5XL',56),(257,'Julie','Carter','2004-11-26','24 Mill Lane, Greystoke Vale, GV8 9QE',68),(258,'Amelia','Davies','1995-04-28','68 Lime Tree Avenue, Greystoke Vale, GV1 8SQ',65),(259,'Niamh','Hunter','1975-01-05','97 Rectory Lane, Ellesby, EL4 8QQ',37),(260,'Zainab','Marshall','1995-03-18','80 Woodland Way, Alderbrook, AB9 4SE',58),(261,'Julie','Webb','1948-12-23','15 South Parade, Thornbury Vale, TV6 7ZW',21),(262,'Sienna','Hughes','1962-09-02','123 George Street, Westerleigh, WL8 7EG',53),(263,'Fatima','Adeyemi','1943-10-18','39 Common Lane, Oakhampton, OK2 6LD',39),(264,'Freya','Davis','2019-05-07','95 Cedar Close, Carrowdale, CD4 6QR',56),(265,'Ivy','Barker','1998-10-12','13 Fairfield Road, Ravensholt, RH4 8NJ',29),(266,'Alice','Owen','2023-05-17','110 Station Road, Kingsmere, KM4 3LL',24),(267,'Poppy','Elliott','2015-02-09','119 Highfield Road, Westerleigh, WL7 6HS',51),(268,'Oliver','Cook','1957-07-19','44 Hillside Road, Eastgrove, EG5 4SD',86),(269,'Ivy','Sharma','1970-03-15','17 Bridge Street, Carrowdale, CD4 1AU',56),(270,'Kenneth','Clarke','2000-11-22','131 Highfield Road, Ashworth, AP5 6BB',26),(271,'Cerys','Stewart','1931-07-14','110 Clover Drive, Greystoke Vale, GV5 5XD',62),(272,'Noah','Quinn','1950-12-07','79 Primrose Hill, Harrowfield, HF6 7SF',12),(273,'Alfie','Nicholson','1983-02-01','14 Meadow Way, Alderbrook, AB1 3QD',58),(274,'Margaret','Hill','2001-09-28','74 Hillside Road, Greystoke Vale, GV3 9AX',62),(275,'Imogen','Chapman','1967-05-12','58 Oak Avenue, Eastgrove, EG8 3AB',84),(276,'Kenneth','Rodgers','1985-06-24','43 Woodland Way, Eastgrove, EG5 8AT',86),(277,'Anika','Reynolds','1940-02-19','37 High Street, Northmere, NM2 1EE',4),(278,'Lily','Ahmed','1993-07-18','129 Willow Drive, Northmere, NM2 6DS',1),(279,'Susan','Ellis','1977-08-17','83 Spring Gardens, Dunmore, DM8 9PU',44),(280,'Ngozi','Nicholson','1963-07-18','76 Church Road, Dunmore, DM8 9HJ',43),(281,'Mohammed','Marshall','1961-01-13','38 Clover Drive, Ravensholt, RH4 7SA',31),(282,'Aisha','Bailey','1957-03-05','20 Spring Gardens, Hollinsworth, HW7 7HU',57),(283,'Anika','Penrose','1987-08-23','4 Elm Grove, Ravensholt, RH7 4NJ',28),(284,'Erin','Hussain','1979-12-13','53 Cedar Close, Greystoke Vale, GV4 3UR',63),(285,'Alice','Gardner','1953-10-04','83 West Street, Brackenridge, BR1 2WT',15),(286,'Theo','Patel','1981-04-05','113 High Street, Cheswick, CM2 5AL',87),(287,'Samuel','Smith','2001-01-01','68 Common Lane, Aldwick Green, AG9 8YL',8),(288,'Albert','Rodgers','1932-06-25','23 Common Lane, Trevanion, TR8 4HT',100),(289,'Arthur','Ward','1933-02-08','132 Bridge Street, Ravensholt, RH2 1SF',32),(290,'Leo','Murray','1946-06-06','125 West Street, Havenbury, HB1 8BR',91),(291,'Harry','Stewart','1977-11-29','71 Cedar Close, Eastgrove, EG2 8GR',85),(292,'Edith','Evans','1984-01-13','137 Highfield Road, Westerleigh, WL2 4BA',48),(293,'Albert','Campbell','2013-08-26','109 Queens Road, Ironbridge, IB4 4JJ',78),(294,'Jacob','Pugh','1944-09-05','65 Clover Drive, Aldwick Green, AG7 8JJ',9),(295,'Linda','Ahmed','1936-08-16','115 Meadow Way, Meadowfield, MF1 9LL',69),(296,'Rhys','Okafor','1996-10-17','62 Manor Road, Ravensholt, RH5 8UZ',29),(297,'Susan','Jackson','1964-03-08','101 Chapel Street, Westerleigh, WL5 4FA',50),(298,'Harry','Moore','2011-11-12','131 Manor Road, Ravensholt, RH1 7UE',30),(299,'Archie','Bailey','1985-08-25','106 Oak Avenue, Eastgrove, EG1 1EH',85),(300,'Pauline','Morgan','1983-03-31','77 Victoria Road, Brackenridge, BR6 2UX',15),(301,'Lily','Polglase','2015-12-20','24 Orchard Close, Eastgrove, EG6 8JL',85),(302,'Diane','Robinson','1964-02-20','51 Victoria Road, Harrowfield, HF7 2WT',12),(303,'Benjamin','Gardner','1967-03-08','102 Common Lane, Westerleigh, WL9 5WZ',46),(304,'Connor','Mason','1947-07-27','87 Mill Lane, Yarrowby, YB8 8HL',96),(305,'Noah','James','1946-09-28','117 Hillside Road, Pemberton Heath, PH6 5SY',95),(306,'Gillian','Polglase','1957-06-11','113 Lansdowne Road, Carrowdale, CD1 8SH',54),(307,'Jacob','Nicholson','1932-12-02','35 Oak Avenue, Havenbury, HB5 2JZ',91),(308,'Roger','Morris','1977-11-18','102 Clover Drive, Harrowfield, HF7 6TR',11),(309,'Emily','Knight','1967-03-12','56 Kings Road, Beaumont Fields, BF8 3TU',76),(310,'Connor','Kennedy','1950-04-29','93 Church Road, Trevanion, TR6 3FF',99),(311,'Isla','Turner','1978-02-17','51 George Street, Brackenridge, BR3 5ND',17),(312,'Frank','Byrne','1956-08-13','65 Woodland Way, Dunmore, DM9 6DG',43),(313,'Priya','Marshall','1952-05-16','109 Brook Street, Lindenhurst, LH5 3FT',45),(314,'Joshua','Bailey','1999-11-03','1 West Street, Westerleigh, WL2 3AR',51),(315,'Sienna','Knight','1982-07-19','50 Lansdowne Road, Stonebridge, SB4 4EJ',41),(316,'Theo','Palmer','1951-12-07','40 South Parade, Wexcombe, WX7 7SN',90),(317,'Theo','Kelly','2020-01-06','78 Brook Street, Ellesby, EL7 9AG',35),(318,'Ivy','Ward','1960-03-14','8 High Street, Oakhampton, OK9 5BD',39),(319,'Philip','Wood','1973-09-16','105 Hillside Road, Kingsmere, KM9 8BX',73),(320,'Malcolm','Baker','1962-12-22','106 Mill Lane, Ellesby, EL8 6SF',37),(321,'Mia','Baker','1985-01-14','6 Station Road, Wexcombe, WX8 3TP',89),(322,'Cerys','Mason','1982-10-05','18 Park Avenue, Rosedale, RD2 7YQ',83),(323,'Albert','Chapman','1948-07-24','96 Woodland Way, Oakhampton, OK9 9FT',40),(324,'Lily','Howells','1985-03-23','60 Highfield Road, Pemberton Heath, PH1 8DN',94),(325,'Jack','Carter','1950-05-14','37 Kings Road, Aldwick Green, AG2 8EA',8),(326,'Bethan','Morris','1950-07-01','26 Beech Road, Whitcombe, WC5 6XJ',74),(327,'Gillian','Bennett','1939-06-17','64 Green Lane, Greystoke Vale, GV2 3UQ',68),(328,'Derek','Davis','1998-04-15','88 Lime Tree Avenue, Eastgrove, EG2 1PN',86),(329,'Olivia','Johnson','1983-12-08','100 Common Lane, Beaumont Fields, BF9 4PH',76),(330,'Alice','Quinn','1960-05-11','126 Cedar Close, Brackenridge, BR8 8LR',17),(331,'George','Fox','2024-07-03','59 North Road, Northmere, NM1 5GF',2),(332,'Daisy','Bailey','1960-07-23','87 Elm Grove, Saltmarsh, SM8 4YD',61),(333,'Ella','White','1944-07-21','95 Rectory Lane, Ashworth, AP4 1UA',25),(334,'Erin','Singh','1973-07-06','123 West Street, Greystoke Vale, GV9 4RS',63),(335,'Thomas','Shaw','2004-09-25','82 North Road, Stonebridge, SB2 2FQ',42),(336,'Barry','Palmer','1971-06-26','90 Windsor Close, Greystoke Vale, GV2 6GW',63),(337,'Archie','Douglas','2023-05-18','94 Bridge Street, Cheswick, CM4 1SA',87),(338,'Stanley','Sharma','1992-11-14','45 West Street, Ashworth, AP3 7BY',25),(339,'Lily','Jones','1952-04-28','121 Albert Street, Carrowdale, CD6 6JA',56),(340,'Doris','Jenkins','1960-06-16','26 Green Lane, Westerleigh, WL9 9WS',46),(341,'Graham','Wood','1965-06-12','96 Kings Road, Ironbridge, IB8 4LE',77),(342,'Brenda','Watts','2000-09-05','36 Woodland Way, Eastgrove, EG2 3BZ',86),(343,'Margaret','Reynolds','1952-03-09','41 Green Lane, Ellesby, EL3 1AH',35),(344,'Pauline','Jones','2016-11-24','49 Spring Gardens, Wexcombe, WX5 2AF',88),(345,'Roger','Byrne','1992-09-13','109 Elm Grove, Ellesby, EL4 2AY',34),(346,'Linda','Watts','1983-12-05','100 South Parade, Ironbridge, IB5 3YF',79),(347,'Holly','Owen','2009-08-28','51 Orchard Close, Greystoke Vale, GV6 6JZ',66),(348,'Charlotte','Williams','1964-05-22','46 Harvest Way, Brackenridge, BR4 8WF',17),(349,'Connor','Hunter','1978-11-15','50 School Lane, Pennington, PN2 5YN',52),(350,'Doris','Armstrong','1986-05-25','33 Mill Lane, Lindenhurst, LH4 5GS',45),(351,'Trevor','Begum','1984-01-07','81 Chapel Street, Greystoke Vale, GV3 8FR',67),(352,'Leo','Hunter','1930-11-28','136 Oak Avenue, Ironbridge, IB5 1YZ',78),(353,'Charlie','Burns','1979-10-19','29 Rectory Lane, Harrowfield, HF1 8FJ',11),(354,'Philip','Carter','1985-06-16','102 North Road, Brackenridge, BR6 5QA',14),(355,'Amelia','Pascoe','2007-08-06','126 Station Road, Wexcombe, WX2 9RH',89),(356,'Ngozi','Owen','1991-09-07','91 George Street, Kelsworth, KW1 1LH',93),(357,'Pauline','Powell','2024-01-02','30 Hillside Road, Kelsworth, KW3 7SU',92),(358,'Malcolm','Clarke','1983-05-20','2 Hillside Road, Harrowfield, HF9 1DN',12),(359,'Rohan','Bailey','2008-08-30','102 Bridge Street, Marlowe Cross, MC6 7FB',22),(360,'Carol','Tucker','1965-10-14','88 Rectory Lane, Greystoke Vale, GV9 5PU',66),(361,'Florence','Edwards','1984-05-29','34 School Lane, Westerleigh, WL1 9AX',47),(362,'Fatima','Lewis','2017-01-28','84 Cedar Close, Brackenridge, BR2 4TH',14),(363,'Matilda','Wilson','1950-01-18','24 The Crescent, Ellesby, EL5 9HS',36),(364,'Lucas','Simpson','1998-05-14','117 Beech Road, Meadowfield, MF9 2UJ',69),(365,'Hassan','Hughes','1945-11-18','66 Rectory Lane, Brackenridge, BR6 9GR',17),(366,'Joan','Rees','1954-04-24','117 Park Avenue, Thornbury Vale, TV5 2ZL',20),(367,'Roger','Grant','2006-11-19','91 Clover Drive, Cobbleton, CB3 1WT',38),(368,'Rohan','Williams','1951-12-16','76 Woodland Way, Westerleigh, WL8 7AJ',49),(369,'Edward','Brown','1976-02-12','86 Park Avenue, Pemberton Heath, PH4 7LW',95),(370,'Colin','Mason','1990-12-13','139 Beech Road, Northmere, NM2 5DJ',2),(371,'Ivy','Fisher','1991-12-27','140 Woodland Way, Harrowfield, HF9 8FQ',12),(372,'Charlotte','Byrne','2001-11-27','79 Windsor Close, Ellesby, EL6 3ZG',34),(373,'Janet','Fisher','1967-12-08','125 Chapel Street, Ellesby, EL3 4DY',36),(374,'Linda','Price','1945-12-20','22 Green Lane, Northmere, NM9 6TF',5),(375,'Stanley','Payne','1967-03-29','79 Chapel Street, Kelsworth, KW5 7GW',93),(376,'Imogen','Nwosu','2007-11-20','110 West Street, Greystoke Vale, GV7 1PJ',63),(377,'Susan','Campbell','1996-02-03','22 Manor Road, Wexcombe, WX9 3QN',88),(378,'Alfie','Griffiths','2001-11-21','126 Beech Road, Marlowe Cross, MC8 4SL',22),(379,'Diane','Harrison','1999-08-17','83 Green Lane, Ellesby, EL2 9RA',34),(380,'Poppy','Fox','1983-02-22','112 Elm Grove, Stonebridge, SB5 1AT',42),(381,'Brenda','Mensah','1988-08-27','135 Cedar Close, Northmere, NM7 2EU',1),(382,'Diane','Nicholson','2003-12-22','88 Fairfield Road, Northmere, NM3 9LQ',2),(383,'Owen','Harrison','1966-04-30','57 School Lane, Pemberton Heath, PH4 6AR',94),(384,'Susan','Hunter','1962-07-13','13 Station Road, Trevanion, TR7 8RH',100),(385,'Julie','Davis','1966-02-22','132 The Crescent, Greystoke Vale, GV9 6WZ',66),(386,'Erin','Khan','2005-05-27','46 Chapel Street, Westerleigh, WL4 6UJ',48),(387,'Carol','Pearson','1985-03-03','129 Clover Drive, Greystoke Vale, GV5 2SW',68),(388,'Sienna','Burns','1992-05-19','90 Oak Avenue, Whitcombe, WC4 7EP',74),(389,'Aoife','Thomas','1986-08-06','122 North Road, Westerleigh, WL4 8PL',53),(390,'Benjamin','Dixon','1951-08-28','104 Mill Lane, Wexcombe, WX5 4ZE',90),(391,'Mia','Hunter','1953-10-02','134 Hillside Road, Wexcombe, WX4 6TD',10),(392,'Colin','Rees','1945-06-19','85 Bridge Street, Greystoke Vale, GV2 6GB',64),(393,'Carol','Roberts','1973-09-27','29 Manor Road, Kingsmere, KM4 8UN',72),(394,'Lucas','Byrne','1971-08-15','56 Fairfield Road, Trevanion, TR7 7QW',99),(395,'Poppy','Shaw','1932-12-22','51 Clover Drive, Dunmore, DM3 2YZ',44),(396,'Mohammed','Palmer','1974-08-28','138 Beech Road, Ravensholt, RH6 7GT',33),(397,'Archie','Williams','2008-06-27','67 Brook Street, Ironbridge, IB2 9NH',79),(398,'Benjamin','Pugh','1975-05-23','26 Windsor Close, Thornbury Vale, TV5 6AN',21),(399,'Rohan','Holmes','2008-07-23','136 Victoria Road, Fenwick Bay, FB8 3NQ',27),(400,'Alice','Morris','1993-05-24','71 Cedar Close, Ravensholt, RH9 7DT',30),(401,'Rhys','Mitchell','1957-11-02','110 Orchard Close, Ashworth, AP9 2YR',25),(402,'Rohan','Lloyd','2008-09-16','103 Queens Road, Alderbrook, AB8 6NL',58),(403,'Chloe','Jones','2025-05-04','21 Beech Road, Tarnbury, TB4 3RD',70),(404,'Maureen','Price','1970-04-17','34 Windsor Close, Eastgrove, EG5 3SH',86),(405,'William','Hunt','1960-05-09','134 School Lane, Saltmarsh, SM2 1GG',60),(406,'Keith','Thomas','1957-11-08','125 Church Road, Greystoke Vale, GV3 2AT',65),(407,'Oscar','Fox','1934-12-01','9 Meadow Way, Lindenhurst, LH9 9XJ',45),(408,'Rhys','Pugh','1955-03-11','133 Station Road, Fenwick Bay, FB2 3TG',27),(409,'Emily','Lewis','2026-07-22','107 Victoria Road, Wexcombe, WX4 6RJ',90),(410,'Malcolm','Evans','1936-03-29','69 School Lane, Ironbridge, IB9 3YB',81),(411,'Evie','Pearson','1954-08-23','126 Primrose Hill, Marlowe Cross, MC7 4YQ',22),(412,'Alice','Burns','1975-03-04','129 Common Lane, Ironbridge, IB5 1QF',80),(413,'Ngozi','Patel','1968-11-18','131 Elm Grove, Stonebridge, SB2 8YS',41),(414,'Isla','Thomas','1975-07-12','30 Common Lane, Saltmarsh, SM8 6WE',61),(415,'Sophia','Asante','1941-02-24','114 Meadow Way, Westerleigh, WL8 2YR',47),(416,'Ahmed','MacDonald','1997-07-04','35 South Parade, Wexcombe, WX1 7AP',90),(417,'Bethan','Hamilton','1981-09-11','110 Windsor Close, Ironbridge, IB4 5EP',80),(418,'Rhys','Parker','1975-05-10','136 Harvest Way, Kingsmere, KM4 9PL',73),(419,'Fatima','O\'Connor','1951-10-05','44 Kings Road, Aldwick Green, AG1 6EH',8),(420,'Malcolm','Lawson','1989-02-06','73 Albert Street, Lindenhurst, LH3 7UW',45),(421,'Alfie','O\'Connor','1939-12-23','29 Station Road, Marlowe Cross, MC8 4HS',22),(422,'Grace','Douglas','1968-03-10','14 Green Lane, Ironbridge, IB8 8GT',81),(423,'Julie','Williams','1946-02-24','121 North Road, Greystoke Vale, GV1 6QL',67),(424,'Theo','MacDonald','1958-01-24','13 Mill Lane, Yarrowby, YB4 7AB',96),(425,'Jack','Gibson','1965-04-05','97 Church Road, Trevanion, TR7 2NU',99),(426,'Colin','Roberts','1978-09-20','82 Chapel Street, Ellesby, EL7 3DX',36),(427,'Carol','Stewart','2023-02-06','44 Rectory Lane, Ironbridge, IB6 1AF',78),(428,'Albert','Kennedy','1966-11-08','139 Woodland Way, Westerleigh, WL1 4ZL',51),(429,'Julie','Watts','1967-04-03','19 Albert Street, Tarnbury, TB9 7HH',70),(430,'Isla','Lawson','1989-02-23','82 Cedar Close, Alderbrook, AB8 7JF',59),(431,'Margaret','Sharma','1987-06-04','27 Green Lane, Stonebridge, SB7 4RA',42),(432,'Charlie','Chapman','2017-09-02','1 Willow Drive, Fenwick Bay, FB4 4PA',27),(433,'Lily','Smith','1981-01-18','114 Green Lane, Ravensholt, RH1 2WH',31),(434,'Sandra','Rees','1956-11-29','79 Windsor Close, Northmere, NM8 3RL',7),(435,'Terry','Marshall','1978-12-10','129 Bridge Street, Ravensholt, RH3 2WT',32),(436,'Maureen','Douglas','1974-02-03','91 Windsor Close, Westerleigh, WL5 4FB',46),(437,'Bethan','Moore','1973-09-10','14 School Lane, Eastgrove, EG7 8HA',84),(438,'Thomas','Pugh','1996-08-05','30 Meadow Way, Rosedale, RD7 3GG',83),(439,'Frank','Jenkins','1963-10-16','17 Meadow Way, Cheswick, CM2 3WZ',87),(440,'Connor','Reid','1956-06-16','86 Meadow Way, Dunmore, DM4 1ZS',43),(441,'Kofi','Adeyemi','1982-08-24','115 Bridge Street, Ironbridge, IB5 4TW',79),(442,'Olivia','Bennett','2008-01-17','54 George Street, Ironbridge, IB2 4HT',77),(443,'Leo','Jackson','1959-07-29','98 Hillside Road, Kelsworth, KW6 4RH',93),(444,'Edward','Spencer','1931-05-12','140 George Street, Kingsmere, KM6 4GB',72),(445,'Stanley','Hunter','1942-10-22','103 Fairfield Road, Trevanion, TR6 6XS',98),(446,'Owen','Carter','1970-04-29','139 Manor Road, Brackenridge, BR9 4EP',16),(447,'Aisha','Adeyemi','1949-04-07','89 High Street, Thornbury Vale, TV8 8GU',20),(448,'Carol','Carter','1964-05-30','135 Lansdowne Road, Westerleigh, WL6 9SH',49),(449,'Albert','Morgan','1995-09-17','3 Highfield Road, Dunmore, DM8 8HR',43),(450,'Brenda','Jones','2009-09-20','49 Spring Gardens, Westerleigh, WL5 4WH',46),(451,'Imogen','Okafor','1984-07-15','136 High Street, Northmere, NM9 8ST',7),(452,'Liam','Thompson','1973-09-10','122 Church Road, Trevanion, TR5 8RL',98),(453,'Oliver','Russell','1961-09-21','98 West Street, Kelsworth, KW4 3SR',92),(454,'Cerys','Hamilton','2003-03-22','42 Hillside Road, Greystoke Vale, GV2 9PT',64),(455,'Chloe','Patel','1943-09-26','128 George Street, Trevanion, TR4 4SW',97),(456,'Benjamin','Edwards','1965-02-06','60 Cedar Close, Alderbrook, AB5 7SL',59),(457,'Mia','Pearson','1974-01-24','83 The Crescent, Kingsmere, KM8 5BW',72),(458,'Edward','Stevens','2008-05-06','117 Willow Drive, Brackenridge, BR8 5HD',16),(459,'Aisha','Knight','1972-06-22','57 Oak Avenue, Greystoke Vale, GV9 5HL',67),(460,'Julie','Okafor','1993-08-22','49 High Street, Brackenridge, BR8 9UA',19),(461,'Carol','Singh','1984-04-18','4 Willow Drive, Tarnbury, TB1 2WS',70),(462,'Freddie','Richardson','1983-11-15','66 Mill Lane, Harrowfield, HF9 6UX',11),(463,'Rohan','Grant','1967-01-13','34 Lime Tree Avenue, Westerleigh, WL8 9SW',50),(464,'Rohan','Stevens','2016-10-09','72 Rectory Lane, Tarnbury, TB8 6GT',71),(465,'Rohan','Owen','1952-10-03','45 Victoria Road, Ellesby, EL2 6EH',37),(466,'Kofi','Morgan','1948-11-01','84 Lime Tree Avenue, Brackenridge, BR5 8EG',17),(467,'Hassan','Trewin','1999-11-06','27 Lime Tree Avenue, Alderbrook, AB7 9PD',59),(468,'Mia','Grant','1995-09-15','46 Park Avenue, Ironbridge, IB3 1NB',77),(469,'Isla','Tonkin','1970-04-26','129 Clover Drive, Westerleigh, WL3 9ZJ',51),(470,'Graham','Turner','2000-01-09','88 Kings Road, Ravensholt, RH1 7JL',33),(471,'Sienna','Stevens','1999-07-14','75 Kings Road, Northmere, NM8 1JB',7),(472,'Terry','Kennedy','1960-06-06','102 Chapel Street, Ironbridge, IB7 5EL',81),(473,'Roger','Cooper','1971-05-16','93 Oak Avenue, Ravensholt, RH6 4BQ',28),(474,'Callum','Smith','2003-04-12','6 Lansdowne Road, Wexcombe, WX7 2ZR',90),(475,'Fatima','Lloyd','2026-01-06','63 Oak Avenue, Thornbury Vale, TV2 2XT',21),(476,'Sandra','Griffiths','2020-09-05','139 Cedar Close, Saltmarsh, SM7 2GQ',60),(477,'Edward','Armstrong','1960-09-24','11 Kings Road, Brackenridge, BR3 9EA',19),(478,'Linda','Burns','1998-08-08','20 Bridge Street, Alderbrook, AB7 1FS',58),(479,'Oscar','Clarke','1974-06-07','81 Oak Avenue, Greystoke Vale, GV8 6XA',65),(480,'Janet','Hamilton','1985-11-21','68 Meadow Way, Alderbrook, AB6 4HT',59),(481,'Aoife','Trewin','2024-10-18','130 Spring Gardens, Greystoke Vale, GV3 3DZ',68),(482,'Philip','Hall','1972-04-16','15 Green Lane, Larkspur, LK2 8QP',82),(483,'Rosie','Ford','1976-08-17','105 Fairfield Road, Westerleigh, WL1 9TD',48),(484,'Noah','Chapman','1958-02-07','140 Queens Road, Aldwick Green, AG7 5AH',9),(485,'Rohan','Lewis','1972-07-28','15 Spring Gardens, Northmere, NM8 1EG',3),(486,'Henry','Singh','1963-02-24','35 Brook Street, Northmere, NM4 1DH',7),(487,'Rhys','Chapman','1983-06-02','38 Green Lane, Trevanion, TR3 3NR',97),(488,'Lucas','Pascoe','2000-08-21','9 Lansdowne Road, Northmere, NM9 7JF',7),(489,'Trevor','Hughes','1994-01-30','3 West Street, Tarnbury, TB3 2EP',70),(490,'Owen','Khan','1973-03-04','139 Meadow Way, Ellesby, EL2 8JN',35),(491,'Amira','Bailey','2010-01-26','85 North Road, Greystoke Vale, GV1 8SY',62),(492,'Callum','Armstrong','2000-04-19','62 Common Lane, Ravensholt, RH9 5QW',29),(493,'Ivy','Powell','1959-03-20','99 Park Avenue, Thornbury Vale, TV6 6QP',20),(494,'Arthur','Johnson','2012-09-24','91 Meadow Way, Brackenridge, BR3 3QF',16),(495,'Amelia','Howells','1981-12-12','44 Victoria Road, Thornbury Vale, TV9 3XD',20),(496,'Liam','Mills','1972-09-02','92 Harvest Way, Alderbrook, AB1 5WN',59),(497,'Freddie','Webb','2024-01-13','78 Common Lane, Westerleigh, WL5 4DU',48),(498,'Aisha','Jackson','1987-02-05','135 Meadow Way, Stonebridge, SB6 9AT',41),(499,'Gillian','Rodgers','1976-04-25','74 Hillside Road, Beaumont Fields, BF2 8YT',75),(500,'Joan','Johnson','2011-05-16','41 Meadow Way, Hollinsworth, HW5 5XQ',57),(501,'Joshua','Reid','1959-07-11','133 Kings Road, Northmere, NM7 5FJ',3),(502,'Julie','Knight','1974-10-28','18 Bridge Street, Saltmarsh, SM2 3YZ',60),(503,'Imogen','Adeyemi','1966-09-27','110 Fairfield Road, Ellesby, EL3 3QH',35),(504,'Stanley','James','2008-07-06','45 Brook Street, Westerleigh, WL7 7UQ',49),(505,'Callum','Fletcher','1990-12-21','11 Rectory Lane, Whitcombe, WC5 5RG',74),(506,'Poppy','Phillips','2005-08-02','59 Hillside Road, Brackenridge, BR2 3RJ',14),(507,'Ava','Roberts','1958-06-09','96 North Road, Westerleigh, WL4 2PJ',50),(508,'Sophia','Nwosu','1962-07-27','132 Woodland Way, Lindenhurst, LH8 7SJ',45),(509,'Alfie','Murphy','2003-09-08','34 Victoria Road, Rosedale, RD4 8BX',83),(510,'Poppy','Hall','1979-02-26','42 Windsor Close, Larkspur, LK7 8NH',82),(511,'Freddie','Bennett','1997-06-02','101 Church Road, Thornbury Vale, TV6 7XF',21),(512,'Frank','Russell','1994-10-13','26 Beech Road, Northmere, NM2 4QB',4),(513,'Frank','Kennedy','2011-11-04','127 Church Road, Harrowfield, HF4 2FQ',11),(514,'Anika','Grant','1946-01-16','8 Bridge Street, Tarnbury, TB5 2JP',71),(515,'Keith','Davies','2015-09-29','57 Elm Grove, Brackenridge, BR1 9FD',15),(516,'Malcolm','Howells','1982-01-23','88 Meadow Way, Trevanion, TR9 6HX',98),(517,'Derek','Hall','1995-11-04','115 School Lane, Wexcombe, WX7 3RE',10),(518,'Holly','Thomas','1968-10-18','101 Lansdowne Road, Ironbridge, IB1 2FU',79),(519,'Susan','Treloar','1946-08-25','101 School Lane, Northmere, NM8 7LG',2),(520,'Fatima','Nicholson','1968-02-22','103 Green Lane, Aldwick Green, AG4 1TB',8),(521,'Oliver','O\'Connor','1974-02-14','124 Windsor Close, Wexcombe, WX3 4XF',10),(522,'Fatima','Turner','1974-04-02','47 Green Lane, Saltmarsh, SM6 5WU',60),(523,'Samuel','Jones','1931-12-22','13 North Road, Pemberton Heath, PH5 8UL',95),(524,'Trevor','Armstrong','2013-03-27','111 Bridge Street, Tarnbury, TB5 5RD',71),(525,'William','Ellis','1952-11-15','79 Queens Road, Carrowdale, CD7 1QD',55),(526,'Alice','Reynolds','1952-04-22','92 Fairfield Road, Westerleigh, WL7 1WS',50),(527,'Zainab','Carter','1944-02-04','13 Elm Grove, Northmere, NM3 3YJ',1),(528,'Leo','Gibson','1960-10-25','43 Hillside Road, Westerleigh, WL7 1ZT',48),(529,'Susan','Murray','1991-01-30','105 Church Road, Northmere, NM7 7EA',3),(530,'Dylan','Davies','1987-08-25','118 South Parade, Beaumont Fields, BF9 2JF',76),(531,'Ava','Begum','2008-03-28','72 West Street, Ravensholt, RH1 2DE',33),(532,'Arthur','Howells','2010-03-27','132 Clover Drive, Ironbridge, IB7 5BU',80),(533,'Margaret','Davies','1990-11-15','57 Lansdowne Road, Ravensholt, RH5 7QE',30),(534,'Poppy','Gibson','2014-12-06','20 Orchard Close, Greystoke Vale, GV4 5SE',66),(535,'Ava','Kaur','2006-07-06','23 Hillside Road, Ironbridge, IB9 8TS',79),(536,'Florence','Kelly','1943-07-22','5 Manor Road, Dunmore, DM6 8TL',43),(537,'Chloe','Russell','1990-12-11','22 George Street, Ellesby, EL2 5SF',34),(538,'Arjun','Gibson','1939-09-06','103 Orchard Close, Ironbridge, IB1 6NP',77),(539,'Edward','Khan','1946-05-23','27 George Street, Northmere, NM8 3NS',5),(540,'Bethan','Armstrong','1966-09-19','83 George Street, Carrowdale, CD2 9NA',54),(541,'Priya','Clarke','1969-10-08','140 Victoria Road, Northmere, NM8 5BA',4),(542,'Amelia','Armstrong','1955-07-26','109 Brook Street, Westerleigh, WL7 2YL',49),(543,'Anika','Boateng','1944-06-11','119 High Street, Aldwick Green, AG3 6QY',9),(544,'Linda','Collins','2005-05-24','133 Park Avenue, Ellesby, EL7 1FR',37),(545,'Thomas','Ward','1988-03-12','39 The Crescent, Brackenridge, BR7 5AZ',13),(546,'Emily','Penrose','2019-01-31','66 Harvest Way, Kingsmere, KM1 2AR',24),(547,'Charlotte','Ward','1958-03-02','128 Church Road, Pennington, PN5 4AH',52),(548,'Gillian','Johnson','1958-08-26','20 Primrose Hill, Trevanion, TR4 5JU',97),(549,'Oliver','Quinn','1958-01-16','61 Common Lane, Cobbleton, CB5 4QX',38),(550,'Dylan','Asante','1978-12-05','109 Rectory Lane, Ashworth, AP8 9BP',25),(551,'Grace','Hughes','1972-07-16','27 Queens Road, Saltmarsh, SM6 9QD',61),(552,'Brenda','Ford','1940-06-05','36 Rectory Lane, Westerleigh, WL5 1AZ',47),(553,'Doris','Fletcher','2004-10-20','38 Church Road, Pemberton Heath, PH6 2UJ',95),(554,'Grace','Green','1987-07-30','123 Albert Street, Northmere, NM4 8AZ',6),(555,'Thomas','Rose','2020-04-28','81 Bridge Street, Kingsmere, KM2 4DW',23),(556,'Charlie','Robinson','2008-07-04','50 Church Road, Brackenridge, BR6 6SH',15),(557,'Isla','Reynolds','2000-06-01','61 Primrose Hill, Beaumont Fields, BF5 3XW',75),(558,'Ronald','Walker','1973-05-05','119 Elm Grove, Ironbridge, IB6 4LQ',80),(559,'Lucas','Phillips','1972-12-19','12 Common Lane, Ellesby, EL4 3JS',37),(560,'Hassan','Baker','1994-02-15','8 Rectory Lane, Brackenridge, BR3 3EN',16),(561,'Carol','Price','2006-11-20','97 Lime Tree Avenue, Ravensholt, RH2 4FW',31),(562,'Julie','Murphy','1942-10-12','101 Meadow Way, Larkspur, LK9 9ZJ',82),(563,'Amira','Khan','1955-05-31','125 Meadow Way, Stonebridge, SB4 3BZ',42),(564,'Ella','Taylor','1979-05-05','41 Fairfield Road, Greystoke Vale, GV8 5EZ',67),(565,'Ngozi','Davis','1965-09-21','84 Willow Drive, Ravensholt, RH7 1LD',32),(566,'Philip','Phillips','1955-09-15','119 Church Road, Brackenridge, BR2 8PD',14),(567,'Anika','Davis','1980-02-18','64 Beech Road, Aldwick Green, AG3 2WW',9),(568,'Bethan','Bennett','2004-11-18','85 Victoria Road, Rosedale, RD2 9AU',83),(569,'Charlie','Morris','1991-03-02','22 Elm Grove, Westerleigh, WL2 8PD',53),(570,'Benjamin','Roberts','1964-11-25','95 Highfield Road, Brackenridge, BR7 1EP',13),(571,'Frank','Stewart','1981-06-23','49 Fairfield Road, Harrowfield, HF8 8RR',12),(572,'Linda','Murray','1954-09-24','68 Chapel Street, Westerleigh, WL7 9XL',46),(573,'Harry','Brown','1974-06-28','101 Station Road, Ellesby, EL3 5PF',36),(574,'Graham','Spencer','1957-06-29','124 Rectory Lane, Ravensholt, RH7 3EN',28),(575,'Amira','Thomas','2002-05-23','37 Primrose Hill, Fenwick Bay, FB7 6BA',27),(576,'Mohammed','Parker','1937-08-22','19 George Street, Ellesby, EL9 5LP',36),(577,'Fatima','Collins','1992-12-24','52 Green Lane, Kelsworth, KW2 4DP',93),(578,'Diane','Elliott','2011-04-05','69 Meadow Way, Eastgrove, EG2 5DN',85),(579,'Pauline','Treloar','1970-08-10','32 Hillside Road, Trevanion, TR5 8EX',97),(580,'Zainab','Armstrong','2019-08-22','78 South Parade, Trevanion, TR5 5SP',100),(581,'Chloe','Fox','1995-12-02','59 Church Road, Oakhampton, OK4 9ED',39),(582,'Lily','Webb','1980-07-24','83 Willow Drive, Meadowfield, MF7 3DQ',69),(583,'Pauline','Mitchell','2004-08-11','8 Victoria Road, Ironbridge, IB8 8YU',77),(584,'Susan','Griffiths','1984-12-14','113 Kings Road, Saltmarsh, SM5 2SW',61),(585,'Trevor','Davies','2024-06-19','91 Victoria Road, Kingsmere, KM8 9PF',24),(586,'Daniel','White','1936-06-21','47 High Street, Kelsworth, KW5 6UJ',92),(587,'Priya','Jackson','1992-02-13','120 Lime Tree Avenue, Meadowfield, MF9 9GD',69),(588,'Phoebe','Pugh','1959-10-08','78 Kings Road, Pemberton Heath, PH8 2LR',94),(589,'Rohan','Robinson','1973-03-02','80 Victoria Road, Havenbury, HB4 6DF',91),(590,'James','Wright','2017-06-15','8 Elm Grove, Trevanion, TR8 2JW',99),(591,'Benjamin','Treloar','1943-12-01','64 Willow Drive, Oakhampton, OK4 4TY',40),(592,'Lucas','Williams','2005-12-26','10 Primrose Hill, Carrowdale, CD2 6US',56),(593,'Phoebe','Palmer','1947-04-10','107 Elm Grove, Yarrowby, YB5 1YZ',96),(594,'Isla','Penrose','1979-01-22','121 Bridge Street, Ravensholt, RH5 9YL',31),(595,'William','Hughes','1974-11-17','127 Station Road, Carrowdale, CD6 9DH',55),(596,'Sophia','Cook','2009-05-22','36 Willow Drive, Greystoke Vale, GV2 3GH',64),(597,'Anika','Barker','1965-01-18','125 Willow Drive, Ironbridge, IB2 1RR',81),(598,'Liam','Ellis','1972-08-04','20 Queens Road, Trevanion, TR2 8HN',97),(599,'Gillian','Thomas','1967-10-31','48 Hillside Road, Ravensholt, RH7 8GP',30),(600,'Ella','Gibson','1999-11-01','132 Highfield Road, Pennington, PN5 6QW',52);
/*!40000 ALTER TABLE `patient_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription_list`
--

DROP TABLE IF EXISTS `prescription_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescription_list` (
  `prescription_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `medication_id` int NOT NULL,
  `prescription_date` date NOT NULL,
  PRIMARY KEY (`prescription_id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `medication_id` (`medication_id`),
  CONSTRAINT `prescription_list_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient_list` (`patient_id`),
  CONSTRAINT `prescription_list_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor_list` (`doctor_id`),
  CONSTRAINT `prescription_list_ibfk_3` FOREIGN KEY (`medication_id`) REFERENCES `medication_list` (`medication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription_list`
--

LOCK TABLES `prescription_list` WRITE;
/*!40000 ALTER TABLE `prescription_list` DISABLE KEYS */;
INSERT INTO `prescription_list` VALUES (1,24,52,25,'2025-03-03'),(2,82,38,17,'2025-03-05'),(3,266,24,20,'2025-03-06'),(4,319,73,8,'2025-03-06'),(5,447,20,1,'2025-03-06'),(6,87,20,13,'2025-03-07'),(7,32,44,8,'2025-03-10'),(8,429,70,29,'2025-03-11'),(9,515,15,8,'2025-03-11'),(10,594,31,18,'2025-03-11'),(11,45,14,26,'2025-03-14'),(12,289,32,2,'2025-03-14'),(13,512,4,27,'2025-03-14'),(14,481,68,9,'2025-03-17'),(15,379,34,3,'2025-03-18'),(16,585,24,8,'2025-03-18'),(17,434,7,25,'2025-03-20'),(18,81,49,3,'2025-03-21'),(19,441,79,25,'2025-03-21'),(20,347,66,29,'2025-03-24'),(21,97,2,1,'2025-03-24'),(22,206,63,8,'2025-03-26'),(23,504,49,26,'2025-03-26'),(24,93,10,2,'2025-03-27'),(25,198,61,25,'2025-03-27'),(26,242,7,25,'2025-03-27'),(27,312,43,25,'2025-03-27'),(28,72,69,9,'2025-03-28'),(29,520,8,8,'2025-03-28'),(30,461,70,29,'2025-03-31'),(31,264,56,25,'2025-04-03'),(32,309,76,19,'2025-04-03'),(33,378,22,13,'2025-04-04'),(34,509,83,24,'2025-04-04'),(35,57,42,4,'2025-04-08'),(36,162,54,1,'2025-04-08'),(37,402,58,10,'2025-04-09'),(38,470,33,25,'2025-04-09'),(39,177,5,8,'2025-04-10'),(40,221,53,9,'2025-04-11'),(41,325,8,14,'2025-04-11'),(42,457,72,8,'2025-04-11'),(43,252,66,29,'2025-04-15'),(44,138,2,20,'2025-04-16'),(45,375,93,29,'2025-04-16'),(46,404,86,4,'2025-04-16'),(47,562,82,24,'2025-04-18'),(48,479,65,28,'2025-04-21'),(49,36,99,10,'2025-04-22'),(50,42,3,29,'2025-04-22'),(51,183,70,29,'2025-04-22'),(52,217,5,4,'2025-04-22'),(53,385,66,29,'2025-04-23'),(54,69,85,1,'2025-04-29'),(55,179,23,8,'2025-04-29'),(56,488,7,25,'2025-04-29'),(57,505,74,17,'2025-04-29'),(58,123,72,8,'2025-05-01'),(59,208,72,13,'2025-05-01'),(60,20,3,29,'2025-05-02'),(61,76,76,10,'2025-05-02'),(62,260,58,20,'2025-05-05'),(63,521,10,7,'2025-05-05'),(64,181,83,1,'2025-05-08'),(65,501,3,29,'2025-05-08'),(66,574,28,29,'2025-05-08'),(67,306,54,9,'2025-05-09'),(68,3,50,2,'2025-05-09'),(69,58,54,5,'2025-05-09'),(70,471,7,25,'2025-05-09'),(71,333,25,19,'2025-05-09'),(72,540,54,9,'2025-05-13'),(73,483,48,7,'2025-05-14'),(74,6,28,29,'2025-05-15'),(75,287,8,8,'2025-05-19'),(76,299,85,1,'2025-05-20'),(77,348,17,1,'2025-05-21'),(78,525,55,3,'2025-05-22'),(79,117,92,29,'2025-05-22'),(80,215,77,1,'2025-05-22'),(81,152,75,14,'2025-05-26'),(82,386,48,1,'2025-05-27'),(83,192,69,17,'2025-05-28'),(84,107,90,7,'2025-05-30'),(85,173,55,20,'2025-05-30'),(86,98,71,9,'2025-06-02'),(87,284,63,30,'2025-06-02'),(88,419,8,1,'2025-06-03'),(89,455,97,18,'2025-06-03'),(90,451,7,25,'2025-06-09'),(91,84,23,8,'2025-06-09'),(92,132,79,25,'2025-06-12'),(93,500,57,8,'2025-06-12'),(94,297,50,8,'2025-06-13'),(95,18,18,25,'2025-06-16'),(96,40,44,8,'2025-06-16'),(97,255,91,17,'2025-06-18'),(98,202,5,8,'2025-06-19'),(99,111,78,1,'2025-06-24'),(100,102,23,8,'2025-06-26'),(101,90,28,29,'2025-06-27'),(102,345,34,27,'2025-06-27'),(103,294,9,23,'2025-06-30'),(104,236,26,25,'2025-07-01'),(105,410,81,13,'2025-07-01'),(106,469,51,19,'2025-07-01'),(107,433,31,18,'2025-07-07'),(108,362,14,20,'2025-07-07'),(109,414,61,25,'2025-07-07'),(110,565,32,30,'2025-07-09'),(111,109,1,22,'2025-07-14'),(112,283,28,29,'2025-07-14'),(113,364,69,1,'2025-07-14'),(114,485,3,29,'2025-07-18'),(115,12,32,16,'2025-07-21'),(116,340,46,18,'2025-07-21'),(117,80,43,25,'2025-07-21'),(118,401,25,10,'2025-07-21'),(119,466,17,7,'2025-07-21'),(120,478,58,1,'2025-07-21'),(121,277,4,3,'2025-07-24'),(122,243,73,8,'2025-07-24'),(123,19,23,8,'2025-07-25'),(124,60,78,9,'2025-07-25'),(125,182,28,29,'2025-07-25'),(126,380,42,5,'2025-07-30'),(127,502,60,13,'2025-07-30'),(128,418,73,8,'2025-07-31'),(129,587,69,3,'2025-07-31'),(130,313,45,8,'2025-08-01'),(131,204,62,14,'2025-08-05'),(132,225,84,20,'2025-08-05'),(133,191,15,8,'2025-08-06'),(134,582,69,14,'2025-08-06'),(135,238,18,25,'2025-08-07'),(136,534,66,29,'2025-08-11'),(137,397,79,25,'2025-08-11'),(138,31,25,1,'2025-08-12'),(139,596,64,26,'2025-08-12'),(140,592,56,25,'2025-08-13'),(141,323,40,1,'2025-08-14'),(142,100,76,10,'2025-08-15'),(143,315,41,20,'2025-08-18'),(144,423,67,10,'2025-08-18'),(145,369,95,26,'2025-08-18'),(146,474,90,13,'2025-08-18'),(147,542,49,1,'2025-08-22'),(148,161,37,9,'2025-08-25'),(149,494,16,29,'2025-08-25'),(150,55,96,3,'2025-08-26'),(151,286,87,19,'2025-08-26'),(152,558,80,9,'2025-08-26'),(153,14,89,6,'2025-08-29'),(154,572,46,20,'2025-09-01'),(155,34,84,27,'2025-09-03'),(156,480,59,10,'2025-09-05'),(157,436,46,1,'2025-09-05'),(158,439,87,10,'2025-09-05'),(159,170,91,6,'2025-09-08'),(160,250,98,4,'2025-09-08'),(161,398,21,3,'2025-09-08'),(162,477,19,28,'2025-09-10'),(163,285,15,2,'2025-09-12'),(164,472,81,7,'2025-09-12'),(165,367,38,1,'2025-09-12'),(166,131,89,5,'2025-09-16'),(167,298,30,9,'2025-09-16'),(168,185,95,20,'2025-09-17'),(169,589,91,26,'2025-09-17'),(170,388,74,7,'2025-09-22'),(171,412,80,20,'2025-09-22'),(172,600,52,25,'2025-09-22'),(173,432,27,20,'2025-09-23'),(174,342,86,9,'2025-09-25'),(175,164,51,1,'2025-09-26'),(176,207,55,3,'2025-09-26'),(177,490,35,1,'2025-09-29'),(178,54,1,21,'2025-09-29'),(179,332,61,25,'2025-09-30'),(180,464,71,1,'2025-10-03'),(181,334,63,2,'2025-10-06'),(182,539,5,30,'2025-10-07'),(183,533,30,9,'2025-10-10'),(184,8,92,29,'2025-10-10'),(185,122,34,20,'2025-10-13'),(186,462,11,23,'2025-10-13'),(187,575,27,1,'2025-10-13'),(188,118,80,3,'2025-10-15'),(189,140,13,20,'2025-10-16'),(190,391,10,1,'2025-10-17'),(191,503,35,7,'2025-10-17'),(192,295,69,20,'2025-10-17'),(193,180,59,1,'2025-10-21'),(194,514,71,6,'2025-10-22'),(195,351,67,10,'2025-10-23'),(196,33,73,2,'2025-10-24'),(197,251,47,29,'2025-10-27'),(198,358,12,14,'2025-10-27'),(199,518,79,25,'2025-10-27'),(200,71,40,20,'2025-10-28'),(201,597,81,7,'2025-10-28'),(202,302,12,14,'2025-10-30'),(203,59,53,1,'2025-11-03'),(204,130,55,20,'2025-11-03'),(205,263,39,1,'2025-11-03'),(206,279,44,8,'2025-11-03'),(207,25,31,28,'2025-11-03'),(208,43,98,30,'2025-11-03'),(209,586,92,29,'2025-11-03'),(210,343,35,1,'2025-11-04'),(211,361,47,29,'2025-11-04'),(212,467,59,10,'2025-11-07'),(213,237,38,5,'2025-11-10'),(214,304,96,24,'2025-11-14'),(215,567,9,21,'2025-11-14'),(216,70,81,1,'2025-11-14'),(217,532,80,9,'2025-11-14'),(218,232,26,25,'2025-11-17'),(219,519,2,18,'2025-11-17'),(220,460,19,23,'2025-11-17'),(221,350,45,8,'2025-11-17'),(222,389,53,5,'2025-11-17'),(223,184,76,20,'2025-11-20'),(224,327,68,9,'2025-11-20'),(225,495,20,1,'2025-11-21'),(226,546,24,26,'2025-11-21'),(227,112,4,26,'2025-11-21'),(228,146,26,25,'2025-11-21'),(229,142,64,26,'2025-11-24'),(230,377,88,29,'2025-11-26'),(231,559,37,5,'2025-11-26'),(232,452,98,8,'2025-11-27'),(233,522,60,1,'2025-11-28'),(234,570,13,1,'2025-11-28'),(235,372,34,26,'2025-11-28'),(236,541,4,9,'2025-11-28'),(237,576,36,5,'2025-11-28'),(238,249,71,1,'2025-12-02'),(239,384,100,6,'2025-12-03'),(240,175,83,7,'2025-12-03'),(241,528,48,1,'2025-12-04'),(242,246,21,8,'2025-12-08'),(243,209,75,5,'2025-12-09'),(244,564,67,10,'2025-12-09'),(245,121,30,4,'2025-12-09'),(246,137,68,5,'2025-12-09'),(247,256,56,25,'2025-12-09'),(248,446,16,29,'2025-12-09'),(249,159,11,14,'2025-12-16'),(250,113,67,10,'2025-12-17'),(251,61,82,9,'2025-12-19'),(252,220,48,1,'2025-12-19'),(253,110,100,23,'2025-12-22'),(254,203,22,3,'2025-12-22'),(255,431,42,14,'2025-12-26'),(256,160,33,25,'2025-12-26'),(257,154,19,5,'2026-01-01'),(258,288,100,28,'2026-01-01'),(259,390,90,7,'2026-01-01'),(260,259,37,4,'2026-01-02'),(261,516,98,8,'2026-01-02'),(262,129,21,1,'2026-01-02'),(263,349,52,25,'2026-01-09'),(264,588,94,25,'2026-01-09'),(265,324,94,25,'2026-01-09'),(266,195,100,1,'2026-01-12'),(267,453,92,29,'2026-01-14'),(268,593,96,23,'2026-01-14'),(269,68,18,25,'2026-01-16'),(270,393,72,8,'2026-01-16'),(271,551,61,25,'2026-01-16'),(272,517,10,20,'2026-01-19'),(273,538,77,28,'2026-01-19'),(274,257,68,9,'2026-01-20'),(275,360,66,29,'2026-01-20'),(276,241,98,8,'2026-01-22'),(277,454,64,26,'2026-01-22'),(278,530,76,1,'2026-01-22'),(279,106,57,26,'2026-01-23'),(280,428,51,1,'2026-01-23'),(281,308,11,11,'2026-01-26'),(282,21,82,20,'2026-01-26'),(283,163,50,16,'2026-01-26'),(284,511,21,24,'2026-01-27'),(285,303,46,1,'2026-01-28'),(286,417,80,26,'2026-01-30'),(287,79,32,16,'2026-01-30'),(288,346,79,25,'2026-02-02'),(289,168,35,13,'2026-02-05'),(290,275,84,1,'2026-02-05'),(291,399,27,13,'2026-02-06'),(292,531,33,25,'2026-02-06'),(293,569,53,5,'2026-02-06'),(294,2,9,9,'2026-02-06'),(295,445,98,8,'2026-02-09'),(296,65,41,10,'2026-02-09'),(297,11,23,8,'2026-02-11'),(298,507,50,8,'2026-02-11'),(299,508,45,7,'2026-02-11'),(300,400,30,4,'2026-02-12'),(301,240,65,18,'2026-02-13'),(302,427,78,1,'2026-02-13'),(303,440,43,25,'2026-02-17'),(304,27,45,8,'2026-02-18'),(305,35,86,23,'2026-02-20'),(306,37,38,26,'2026-02-20'),(307,194,94,25,'2026-02-20'),(308,387,68,23,'2026-02-20'),(309,116,39,18,'2026-02-23'),(310,178,94,25,'2026-02-24'),(311,229,16,29,'2026-02-24'),(312,270,26,25,'2026-02-24'),(313,224,64,9,'2026-02-25'),(314,413,41,10,'2026-02-25'),(315,281,31,1,'2026-02-27'),(316,49,88,29,'2026-03-02'),(317,318,39,18,'2026-03-02'),(318,261,21,13,'2026-03-03'),(319,381,1,5,'2026-03-04'),(320,599,30,21,'2026-03-04'),(321,496,59,10,'2026-03-05'),(322,235,67,10,'2026-03-09'),(323,4,15,8,'2026-03-09'),(324,197,74,1,'2026-03-10'),(325,489,70,29,'2026-03-10'),(326,85,82,3,'2026-03-13'),(327,213,40,1,'2026-03-13'),(328,328,86,9,'2026-03-13'),(329,395,44,8,'2026-03-13'),(330,473,28,29,'2026-03-16'),(331,573,36,6,'2026-03-19'),(332,352,78,4,'2026-03-20'),(333,563,42,23,'2026-03-25'),(334,139,78,1,'2026-03-26'),(335,556,15,8,'2026-03-27'),(336,196,44,8,'2026-03-27'),(337,555,23,8,'2026-03-27'),(338,96,60,13,'2026-03-27'),(339,125,27,8,'2026-03-31'),(340,329,76,10,'2026-03-31'),(341,74,8,8,'2026-04-01'),(342,7,12,14,'2026-04-02'),(343,39,30,1,'2026-04-06'),(344,75,85,1,'2026-04-06'),(345,155,54,1,'2026-04-07'),(346,359,22,24,'2026-04-08'),(347,365,17,7,'2026-04-08'),(348,498,41,1,'2026-04-08'),(349,580,100,9,'2026-04-09'),(350,291,85,1,'2026-04-13'),(351,537,34,26,'2026-04-13'),(352,15,26,25,'2026-04-14'),(353,172,84,26,'2026-04-15'),(354,424,96,4,'2026-04-20'),(355,92,88,29,'2026-04-24'),(356,290,91,13,'2026-04-24'),(357,210,16,29,'2026-04-27'),(358,577,93,29,'2026-04-27'),(359,174,72,8,'2026-05-01'),(360,459,67,10,'2026-05-01'),(361,392,64,27,'2026-05-04'),(362,218,81,1,'2026-05-06'),(363,421,22,4,'2026-05-08'),(364,16,41,20,'2026-05-12'),(365,153,52,25,'2026-05-13'),(366,411,22,13,'2026-05-13'),(367,30,32,8,'2026-05-13'),(368,552,47,29,'2026-05-14'),(369,73,88,29,'2026-05-15'),(370,223,96,2,'2026-05-19'),(371,415,47,29,'2026-05-19'),(372,463,50,2,'2026-05-19'),(373,484,9,4,'2026-05-19'),(374,94,74,8,'2026-05-21'),(375,101,34,1,'2026-05-21'),(376,448,49,26,'2026-05-21'),(377,449,43,25,'2026-05-21'),(378,307,91,14,'2026-05-25'),(379,292,48,1,'2026-05-27'),(380,114,57,16,'2026-06-02'),(381,373,36,6,'2026-06-05'),(382,226,49,26,'2026-06-08'),(383,553,95,20,'2026-06-11'),(384,268,86,6,'2026-06-12'),(385,10,74,8,'2026-06-15'),(386,363,36,11,'2026-06-16'),(387,560,16,29,'2026-06-17'),(388,124,58,1,'2026-06-18'),(389,214,60,7,'2026-06-18'),(390,310,99,1,'2026-06-19'),(391,230,6,7,'2026-06-19'),(392,416,90,1,'2026-06-19'),(393,156,71,9,'2026-06-24'),(394,247,41,10,'2026-06-24'),(395,135,19,9,'2026-06-26'),(396,368,49,20,'2026-06-29'),(397,105,18,25,'2026-06-29'),(398,529,3,29,'2026-06-29'),(399,550,25,10,'2026-06-29'),(400,326,74,6,'2026-07-01'),(401,374,5,2,'2026-07-01'),(402,571,12,5,'2026-07-01'),(403,456,59,20,'2026-07-02'),(404,526,50,4,'2026-07-02'),(405,166,29,5,'2026-07-06'),(406,273,58,1,'2026-07-07'),(407,126,66,29,'2026-07-08'),(408,272,12,6,'2026-07-13'),(409,282,57,13,'2026-07-13'),(410,435,32,4,'2026-07-13'),(411,186,20,7,'2026-07-20'),(412,141,33,25,'2026-07-23'),(413,190,14,3,'2026-07-23'),(414,222,57,5,'2026-07-23'),(415,23,93,29,'2026-07-24'),(416,300,15,8,'2026-07-24'),(417,527,1,14,'2026-07-24'),(418,356,93,29,'2026-07-24'),(419,143,11,23,'2026-07-27'),(420,86,68,9,'2026-07-28'),(421,493,20,13,'2026-07-30'),(422,9,3,29,'2026-07-31'),(423,1,84,9,'2026-07-31'),(424,99,24,1,'2026-07-31'),(425,136,35,13,'2026-07-31'),(426,53,44,8,'2026-08-03'),(427,338,25,20,'2026-08-03'),(428,119,24,9,'2026-08-05'),(429,66,27,8,'2026-08-07'),(430,108,18,25,'2026-08-07'),(431,189,93,29,'2026-08-07'),(432,543,9,9,'2026-08-07'),(433,120,89,14,'2026-08-10'),(434,205,58,19,'2026-08-10'),(435,568,83,7,'2026-08-10'),(436,219,19,1,'2026-08-14'),(437,28,87,10,'2026-08-17'),(438,280,43,25,'2026-08-17'),(439,47,13,28,'2026-08-17'),(440,311,17,7,'2026-08-18'),(441,465,37,1,'2026-08-21'),(442,165,18,25,'2026-08-21'),(443,276,86,21,'2026-08-21'),(444,366,20,1,'2026-08-21'),(445,523,95,20,'2026-08-21'),(446,193,64,9,'2026-08-24'),(447,67,47,29,'2026-08-24'),(448,233,80,26,'2026-08-27'),(449,422,81,1,'2026-08-27'),(450,169,6,1,'2026-09-02'),(451,64,54,9,'2026-09-04'),(452,244,55,3,'2026-09-04'),(453,420,45,9,'2026-09-08'),(454,425,99,20,'2026-09-09'),(455,394,99,10,'2026-09-10'),(456,584,61,25,'2026-09-10'),(457,330,17,1,'2026-09-11'),(458,115,24,1,'2026-09-15'),(459,344,88,29,'2026-09-16'),(460,46,40,18,'2026-09-16'),(461,536,43,25,'2026-09-16'),(462,133,51,1,'2026-09-21'),(463,239,94,25,'2026-09-21'),(464,227,29,22,'2026-09-21'),(465,544,37,1,'2026-09-22'),(466,17,91,20,'2026-09-22'),(467,321,89,14,'2026-09-23'),(468,147,10,14,'2026-09-25'),(469,171,26,25,'2026-09-28'),(470,201,92,29,'2026-09-28'),(471,549,38,5,'2026-09-28'),(472,353,11,23,'2026-09-28'),(473,211,88,29,'2026-09-28'),(474,426,36,14,'2026-09-28'),(475,458,16,29,'2026-10-02'),(476,406,65,1,'2026-10-05'),(477,510,82,9,'2026-10-05'),(478,5,95,1,'2026-10-08'),(479,158,10,9,'2026-10-08'),(480,167,100,1,'2026-10-09'),(481,499,75,21,'2026-10-09'),(482,407,45,5,'2026-10-12'),(483,598,97,28,'2026-10-12'),(484,269,56,25,'2026-10-14'),(485,482,82,9,'2026-10-14'),(486,322,83,8,'2026-10-16'),(487,595,55,3,'2026-10-16'),(488,524,71,9,'2026-10-20'),(489,486,7,25,'2026-10-21'),(490,305,95,27,'2026-10-26'),(491,336,63,16,'2026-10-27'),(492,475,21,1,'2026-10-28'),(493,56,4,20,'2026-10-29'),(494,77,8,13,'2026-10-29'),(495,231,47,29,'2026-11-02'),(496,262,53,5,'2026-11-03'),(497,212,73,8,'2026-11-06'),(498,254,96,1,'2026-11-09'),(499,150,73,8,'2026-11-13'),(500,339,56,25,'2026-11-13');
/*!40000 ALTER TABLE `prescription_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `top_prescribing_doctor`
--

DROP TABLE IF EXISTS `top_prescribing_doctor`;
/*!50001 DROP VIEW IF EXISTS `top_prescribing_doctor`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `top_prescribing_doctor` AS SELECT 
 1 AS `doctor_id`,
 1 AS `Doctor Name`,
 1 AS `specialty`,
 1 AS `hospital_name`,
 1 AS `TotalPrescription`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'Hospital_database'
--
/*!50003 DROP PROCEDURE IF EXISTS `add_new_patient` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `add_new_patient`(
       IN p_first_name VARCHAR(50),
       IN p_last_name VARCHAR(50),
       IN p_dob DATE,
       IN p_address VARCHAR(255),
       IN p_doctor_id INT)
BEGIN
       DECLARE v_new_id INT;
       IF NOT EXISTS(SELECT 1 FROM Doctor_list WHERE doctor_id = p_doctor_id) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Doctor does not exist - patient not added';
       END IF;
       
       SELECT COALESCE(MAX(patient_id), 0) + 1 INTO v_new_id FROM Patient_list;
       INSERT INTO Patient_list (patient_id, first_name, last_name, date_of_birth, address, doctor_id)
       VALUES (v_new_id, p_first_name, p_last_name, p_dob, p_address, p_doctor_id);
       SELECT v_new_id AS new_patient_id;
  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `list_appointment_for_doctor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `list_appointment_for_doctor`(IN p_doctor_id INT)
BEGIN
       SELECT a.appointment_id,
              a.appointment_date,
              a.status,
              CONCAT(d.first_name,' ', d.last_name) AS doctor_name,
              CONCAT(p.first_name,' ', p.last_name) AS patient_name
       FROM Appointment a
       JOIN Doctor_list d ON d.doctor_id = a.doctor_id
       JOIN Patient_list p ON p.patient_id = a.patient_id
       WHERE a.doctor_id = p_doctor_id
       ORDER BY a.appointment_date;
  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `list_appointment_for_patient` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `list_appointment_for_patient`(IN p_patient_id INT)
BEGIN
       SELECT a.appointment_id,
              a.appointment_date,
              a.status,
              CONCAT(p.first_name,' ', p.last_name) AS patient_name,
              CONCAT(d.first_name,' ', d.last_name) AS doctor_name,
              d.specialty
       FROM Appointment a
       JOIN Patient_list p ON p.patient_id = a.patient_id
       JOIN Doctor_list d ON d.doctor_id = a.doctor_id
       WHERE a.patient_id = p_patient_id
       ORDER BY a.appointment_date;
  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `list_doctor_at_hospital` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `list_doctor_at_hospital`(IN p_hospital_name VARCHAR(100))
BEGIN
         SELECT d.doctor_id,
                CONCAT(d.first_name,' ', d.last_name) AS doctor_name,
                d.specialty,
                h.hospital_name
         FROM Doctor_list d
         JOIN Hospital_list h ON h.hospital_id = d.hospital_id
         WHERE h.hospital_name = p_hospital_name
         ORDER BY d.last_name,d.first_name;
   END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `list_doctor_specialising_in_disease` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `list_doctor_specialising_in_disease`(IN p_disease_name VARCHAR(100))
BEGIN
       SELECT d.doctor_id,
              CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
              d.specialty,
              h.hospital_name,
              dis.disease_name
       FROM Disease_list dis
       JOIN Disease_specialist ds ON ds.disease_id = dis.disease_id
       JOIN Doctor_list d ON d.doctor_id = ds.doctor_id
       JOIN Hospital_list h ON h.hospital_id = d.hospital_id
       WHERE dis.disease_name = p_disease_name
       ORDER BY h.hospital_name,d.last_name;
  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `list_patient_mailing_by_hospital` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `list_patient_mailing_by_hospital`(IN p_hospital_name VARCHAR(100))
BEGIN
       SELECT CONCAT(p.first_name,' ',p.last_name) AS patient_name, p.address
       FROM Patient_list p
       JOIN Doctor_list d ON d.doctor_id = p.doctor_id
       JOIN Hospital_list h ON h.hospital_id = d.hospital_id
       WHERE h.hospital_name = p_hospital_name
       ORDER BY p.last_name, p.first_name;
  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `list_patient_possibly_with_disease` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `list_patient_possibly_with_disease`(IN p_disease_name VARCHAR(100))
BEGIN
       SELECT DISTINCT
              p.patient_id,
              CONCAT(p.first_name,' ',p.last_name) AS patient_name,
              dis.disease_name,
              m.medication_name AS MedicationPrescribed
       FROM Disease_list dis
       JOIN Disease_medication dm ON dm.disease_id = dis.disease_id
       JOIN Medication_list m ON m.medication_id = dm.medication_id
       JOIN Prescription_list pr ON  pr.medication_id = dm.medication_id
       JOIN Patient_list p ON p.patient_id = pr.patient_id
       WHERE dis.disease_name = p_disease_name
       ORDER BY patient_name;
   END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `list_prescription_by_doctor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `list_prescription_by_doctor`(IN p_doctor_id INT)
BEGIN
         SELECT pr.prescription_id,
                pr.prescription_date,
                CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
                CONCAT(p.first_name,' ',p.last_name) AS patient_name,
                m.medication_name,
                m.dosage
         FROM Prescription_list pr
         JOIN Doctor_list d ON d.doctor_id = pr.doctor_id
         JOIN Patient_list p ON p.patient_id = pr.patient_id
         JOIN Medication_list m ON m.medication_id = pr.medication_id
         WHERE pr.doctor_id = p_doctor_id
         ORDER BY pr.prescription_date;
   END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `list_prescription_by_hospital_report` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `list_prescription_by_hospital_report`(IN p_hospital_name VARCHAR(100))
BEGIN
       SELECT m.medication_name AS 'Medication Name',
              CONCAT(d.first_name,' ',d.last_name) AS 'Doctor Name',
              CONCAT(p.first_name,' ',p.last_name) AS 'Patient Name',
              h.hospital_name  AS 'Hospital Name'
       FROM Prescription_list pr
       JOIN Medication_list m ON m.medication_id = pr.medication_id
       JOIN Doctor_list d ON d.doctor_id = pr.doctor_id
       JOIN Patient_list p ON p.patient_id = pr.patient_id
       JOIN Hospital_list h ON h.hospital_id = d.hospital_id
       WHERE h.hospital_name = p_hospital_name
       ORDER BY m.medication_name ASC;
  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `list_prescription_for_patient` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `list_prescription_for_patient`(IN p_patient_id INT)
BEGIN
         SELECT pr.prescription_id,
                pr.prescription_date,
                CONCAT(p.first_name,' ',p.last_name) AS patient_name,
                m.medication_name,
                m.dosage,
                CONCAT(d.first_name,' ',d.last_name) AS doctor_name
         FROM Prescription_list pr
         JOIN Patient_list p ON p.patient_id = pr.patient_id
         JOIN Medication_list m ON m.medication_id = pr.medication_id
         JOIN Doctor_list d ON d.doctor_id = pr.doctor_id
         WHERE pr.patient_id = p_patient_id
         ORDER BY pr.prescription_date;
  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_patient_address` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `update_patient_address`(
       IN p_patient_id INT,
       IN p_new_address VARCHAR(255))
BEGIN
       UPDATE Patient_list
       SET address = p_new_address
       WHERE patient_id = p_patient_id;
       SELECT ROW_COUNT() AS RowsUpdated;
   END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `list_all_prescription_by_patient_name`
--

/*!50001 DROP VIEW IF EXISTS `list_all_prescription_by_patient_name`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `list_all_prescription_by_patient_name` AS select `pr`.`prescription_id` AS `prescription_id`,`p`.`last_name` AS `patient_last_name`,`p`.`first_name` AS `patient_first_name`,`m`.`medication_name` AS `medication_name`,`m`.`dosage` AS `dosage`,concat(`d`.`first_name`,' ',`d`.`last_name`) AS `doctor_name`,`pr`.`prescription_date` AS `prescription_date` from (((`prescription_list` `pr` join `patient_list` `p` on((`p`.`patient_id` = `pr`.`patient_id`))) join `medication_list` `m` on((`m`.`medication_id` = `pr`.`medication_id`))) join `doctor_list` `d` on((`d`.`doctor_id` = `pr`.`doctor_id`))) order by `p`.`last_name`,`p`.`first_name`,`pr`.`prescription_date` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `list_doctor_at_largest_hospital`
--

/*!50001 DROP VIEW IF EXISTS `list_doctor_at_largest_hospital`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `list_doctor_at_largest_hospital` AS select `d`.`doctor_id` AS `doctor_id`,concat(`d`.`first_name`,' ',`d`.`last_name`) AS `Doctor Name`,`d`.`specialty` AS `specialty`,`h`.`hospital_name` AS `hospital_name`,`h`.`number_of_beds` AS `number_of_beds` from (`doctor_list` `d` join `hospital_list` `h` on((`h`.`hospital_id` = `d`.`hospital_id`))) where (`h`.`number_of_beds` = (select max(`hospital_list`.`number_of_beds`) from `hospital_list`)) order by `d`.`last_name`,`d`.`first_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `list_doctor_teaching_hospital_accredited_2015_2024`
--

/*!50001 DROP VIEW IF EXISTS `list_doctor_teaching_hospital_accredited_2015_2024`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `list_doctor_teaching_hospital_accredited_2015_2024` AS select `d`.`doctor_id` AS `doctor_id`,concat(`d`.`first_name`,' ',`d`.`last_name`) AS `doctor_name`,`d`.`specialty` AS `specialty`,`h`.`hospital_name` AS `hospital_name`,`h`.`accreditation_date` AS `accreditation_date` from (`doctor_list` `d` join `hospital_list` `h` on((`h`.`hospital_id` = `d`.`hospital_id`))) where ((`h`.`hospital_type` = 'Teaching') and (`h`.`accreditation_date` >= '2015-01-01') and (`h`.`accreditation_date` < '2025-01-01')) order by `h`.`hospital_name`,`d`.`last_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `list_lab_result_hospital_accredited_2013_2020`
--

/*!50001 DROP VIEW IF EXISTS `list_lab_result_hospital_accredited_2013_2020`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `list_lab_result_hospital_accredited_2013_2020` AS select `lr`.`lab_result_id` AS `lab_result_id`,`lr`.`test_type` AS `test_type`,`lr`.`result_value` AS `result_value`,`lr`.`test_date` AS `test_date`,concat(`p`.`first_name`,' ',`p`.`last_name`) AS `Patient Name`,`h`.`hospital_name` AS `hospital_name`,`h`.`accreditation_date` AS `accreditation_date` from (((`lab_results` `lr` join `doctor_list` `d` on((`d`.`doctor_id` = `lr`.`doctor_id`))) join `hospital_list` `h` on((`h`.`hospital_id` = `d`.`hospital_id`))) join `patient_list` `p` on((`p`.`patient_id` = `lr`.`patient_id`))) where ((`h`.`accreditation_date` >= '2013-01-01') and (`h`.`accreditation_date` < '2021-01-01')) order by `lr`.`test_date` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `list_lab_result_patient_over_age_60`
--

/*!50001 DROP VIEW IF EXISTS `list_lab_result_patient_over_age_60`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `list_lab_result_patient_over_age_60` AS select `lr`.`lab_result_id` AS `lab_result_id`,concat(`p`.`first_name`,' ',`p`.`last_name`) AS `patient_name`,timestampdiff(YEAR,`p`.`date_of_birth`,curdate()) AS `PatientAge`,`lr`.`test_type` AS `test_type`,`lr`.`result_value` AS `result_value`,`lr`.`test_date` AS `test_date` from (`lab_results` `lr` join `patient_list` `p` on((`p`.`patient_id` = `lr`.`patient_id`))) where (timestampdiff(YEAR,`p`.`date_of_birth`,curdate()) > 60) order by `p`.`last_name`,`p`.`first_name`,`lr`.`test_date` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `list_patient_at_small_hospital`
--

/*!50001 DROP VIEW IF EXISTS `list_patient_at_small_hospital`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `list_patient_at_small_hospital` AS select `p`.`patient_id` AS `patient_id`,concat(`p`.`first_name`,' ',`p`.`last_name`) AS `Patient Name`,`p`.`address` AS `Address`,concat(`d`.`first_name`,' ',`d`.`last_name`) AS `Doctor Name`,`h`.`hospital_name` AS `hospital_name`,`h`.`number_of_beds` AS `number_of_beds` from ((`patient_list` `p` join `doctor_list` `d` on((`d`.`doctor_id` = `p`.`doctor_id`))) join `hospital_list` `h` on((`h`.`hospital_id` = `d`.`hospital_id`))) where (`h`.`number_of_beds` < 400) order by `h`.`hospital_name`,`p`.`last_name`,`p`.`first_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `list_pre2015_emergency_hospital`
--

/*!50001 DROP VIEW IF EXISTS `list_pre2015_emergency_hospital`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `list_pre2015_emergency_hospital` AS select `hospital_list`.`hospital_name` AS `hospital_name` from `hospital_list` where ((`hospital_list`.`accreditation_date` < '2015-01-01') and (`hospital_list`.`emergency_services` = 'Yes')) order by `hospital_list`.`hospital_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `top_prescribing_doctor`
--

/*!50001 DROP VIEW IF EXISTS `top_prescribing_doctor`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `top_prescribing_doctor` AS select `d`.`doctor_id` AS `doctor_id`,concat(`d`.`first_name`,' ',`d`.`last_name`) AS `Doctor Name`,`d`.`specialty` AS `specialty`,`h`.`hospital_name` AS `hospital_name`,count(`pr`.`prescription_id`) AS `TotalPrescription` from ((`doctor_list` `d` join `prescription_list` `pr` on((`pr`.`doctor_id` = `d`.`doctor_id`))) join `hospital_list` `h` on((`h`.`hospital_id` = `d`.`hospital_id`))) group by `d`.`doctor_id`,`d`.`first_name`,`d`.`last_name`,`d`.`specialty`,`h`.`hospital_name` having (count(`pr`.`prescription_id`) = (select max(`counts`.`cnt`) from (select count(0) AS `cnt` from `prescription_list` group by `prescription_list`.`doctor_id`) `counts`)) order by `d`.`last_name`,`d`.`first_name` */;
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

-- Dump completed on 2026-12-09 22:28:42
