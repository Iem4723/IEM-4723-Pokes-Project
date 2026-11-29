-- MySQL dump 10.13  Distrib 8.4.13, for Linux (aarch64)
--
-- Host: localhost    Database: osu_football
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Current Database: `osu_football`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `osu_football` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `osu_football`;

--
-- Table structure for table `games`
--

DROP TABLE IF EXISTS `games`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `games` (
  `game_id` int NOT NULL AUTO_INCREMENT,
  `season` int NOT NULL,
  `game_date` date DEFAULT NULL,
  `home_team_id` int NOT NULL,
  `away_team_id` int NOT NULL,
  `home_score` int DEFAULT NULL,
  `away_score` int DEFAULT NULL,
  `api_game_id` bigint DEFAULT NULL,
  PRIMARY KEY (`game_id`),
  KEY `home_team_id` (`home_team_id`),
  KEY `away_team_id` (`away_team_id`),
  CONSTRAINT `games_ibfk_1` FOREIGN KEY (`home_team_id`) REFERENCES `teams` (`team_id`),
  CONSTRAINT `games_ibfk_2` FOREIGN KEY (`away_team_id`) REFERENCES `teams` (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `games`
--

LOCK TABLES `games` WRITE;
/*!40000 ALTER TABLE `games` DISABLE KEYS */;
INSERT INTO `games` VALUES (1,2022,'2022-09-01',9,14,58,44,401416569),(2,2022,'2022-09-10',9,7,34,17,401403975),(3,2022,'2022-09-17',9,12,63,7,401404075),(4,2022,'2022-10-01',10,9,25,36,401404083),(5,2022,'2022-10-08',9,6,41,31,401404091),(6,2022,'2022-10-15',3,9,43,40,401404095),(7,2022,'2022-10-22',9,5,41,34,401404098),(8,2022,'2022-10-29',2,9,48,0,401404102),(9,2022,'2022-11-05',4,9,37,16,401404106),(10,2022,'2022-11-12',9,1,20,14,401404110),(11,2022,'2022-11-20',13,9,28,13,401404118),(12,2022,'2022-11-26',9,8,19,24,401404123),(13,2022,'2022-12-28',9,11,17,24,401442005),(14,2023,'2023-09-02',9,18,27,13,NULL),(15,2023,'2023-09-10',7,9,15,27,NULL),(16,2023,'2023-09-16',9,30,7,33,NULL),(17,2023,'2023-09-23',1,9,34,27,NULL),(18,2023,'2023-10-06',9,2,29,21,NULL),(19,2023,'2023-10-14',9,4,39,32,NULL),(20,2023,'2023-10-21',8,9,34,48,NULL),(21,2023,'2023-10-29',9,31,45,13,NULL),(22,2023,'2023-11-04',9,13,27,24,NULL),(23,2023,'2023-11-11',25,9,45,3,NULL),(24,2023,'2023-11-18',35,9,30,43,NULL),(25,2023,'2023-11-25',9,41,40,34,NULL),(26,2023,'2023-12-02',5,9,49,21,NULL),(27,2023,'2023-12-28',9,39,31,23,NULL),(28,2024,'2024-08-31',9,36,44,20,NULL),(29,2024,'2024-09-07',9,34,39,31,NULL),(30,2024,'2024-09-14',32,9,10,45,NULL),(31,2024,'2024-09-21',9,28,19,22,NULL),(32,2024,'2024-09-28',2,9,42,20,NULL),(33,2024,'2024-10-05',9,8,14,38,NULL),(34,2024,'2024-10-19',41,9,38,35,NULL),(35,2024,'2024-10-26',10,9,38,28,NULL),(36,2024,'2024-11-02',9,7,21,42,NULL),(37,2024,'2024-11-10',3,9,38,13,NULL),(38,2024,'2024-11-23',9,6,48,56,NULL),(39,2024,'2024-11-29',26,9,52,0,NULL),(40,2025,'2025-08-28',9,27,27,7,NULL),(41,2025,'2025-09-06',37,9,69,3,NULL),(42,2025,'2025-09-19',9,32,12,19,NULL),(43,2025,'2025-09-27',9,10,27,45,NULL),(44,2025,'2025-10-04',24,9,41,13,NULL),(45,2025,'2025-10-11',9,35,17,39,NULL),(46,2025,'2025-10-19',9,31,17,49,NULL),(47,2025,'2025-10-25',6,9,42,0,NULL),(48,2025,'2025-11-01',4,9,38,21,NULL),(49,2025,'2025-11-15',9,2,6,14,NULL),(50,2025,'2025-11-22',25,9,17,14,NULL),(51,2025,'2025-11-29',9,1,13,20,NULL),(52,2026,'2026-09-05',32,9,24,10,NULL),(53,2026,'2026-09-12',9,37,39,31,NULL),(54,2026,'2026-09-19',9,22,59,0,NULL),(55,2026,'2026-09-26',8,9,24,41,NULL),(56,2026,'2026-10-10',9,25,42,28,NULL),(57,2026,'2026-10-17',35,9,35,32,NULL),(58,2026,'2026-10-24',9,26,57,24,NULL),(59,2026,'2026-10-31',1,9,51,49,NULL),(60,2026,'2026-11-07',2,9,NULL,NULL,NULL),(61,2026,'2026-11-14',9,6,NULL,NULL,NULL),(62,2026,'2026-11-21',7,9,NULL,NULL,NULL),(63,2026,'2026-11-28',9,4,NULL,NULL,NULL);
/*!40000 ALTER TABLE `games` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_stats`
--

DROP TABLE IF EXISTS `player_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_stats` (
  `stat_id` int NOT NULL AUTO_INCREMENT,
  `player_id` int NOT NULL,
  `game_id` int NOT NULL,
  `passing_yards` int DEFAULT '0',
  `rushing_yards` int DEFAULT '0',
  `receiving_yards` int DEFAULT '0',
  `touchdowns` int DEFAULT '0',
  PRIMARY KEY (`stat_id`),
  UNIQUE KEY `player_id` (`player_id`,`game_id`),
  KEY `game_id` (`game_id`),
  CONSTRAINT `player_stats_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`player_id`),
  CONSTRAINT `player_stats_ibfk_2` FOREIGN KEY (`game_id`) REFERENCES `games` (`game_id`)
) ENGINE=InnoDB AUTO_INCREMENT=139 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_stats`
--

LOCK TABLES `player_stats` WRITE;
/*!40000 ALTER TABLE `player_stats` DISABLE KEYS */;
INSERT INTO `player_stats` VALUES (1,1,2,0,0,81,0),(2,5,2,268,54,0,3),(3,32,2,0,131,44,1),(4,34,2,0,3,23,0),(5,40,2,0,0,83,1),(6,58,2,0,0,0,0),(7,68,2,0,0,23,0),(8,89,2,0,9,14,1),(9,1,3,0,0,86,2),(10,5,3,242,-1,0,4),(11,32,3,0,23,39,0),(12,34,3,0,0,60,1),(13,40,3,0,0,12,0),(14,58,3,0,20,8,0),(15,68,3,0,0,45,1),(16,70,3,0,0,21,1),(17,71,3,0,9,0,0),(18,73,3,0,1,0,0),(19,77,3,0,0,37,1),(20,86,3,0,0,4,0),(21,87,3,0,11,55,0),(22,89,3,0,65,3,1),(23,98,3,128,42,0,2),(24,1,4,0,0,60,0),(25,5,4,181,75,0,2),(26,32,4,0,73,18,1),(27,34,4,0,0,86,0),(28,40,4,0,0,40,1),(29,68,4,32,0,9,0),(30,72,4,0,2,0,0),(31,89,4,0,16,0,0),(32,5,5,297,56,0,3),(33,32,5,0,67,24,1),(34,34,5,0,0,62,0),(35,40,5,0,0,115,1),(36,50,5,0,0,3,0),(37,58,5,0,9,0,0),(38,62,5,0,-2,24,0),(39,68,5,0,0,50,0),(40,87,5,0,5,18,0),(41,89,5,0,2,1,0),(42,1,6,0,0,38,0),(43,5,6,245,68,0,3),(44,12,6,0,0,38,0),(45,32,6,0,72,79,1),(46,34,6,0,0,39,0),(47,58,6,0,15,0,0),(48,68,6,0,0,51,1),(49,89,6,0,-3,0,0),(50,5,7,391,43,2,2),(51,32,7,0,24,6,3),(52,34,7,0,0,60,1),(53,40,7,0,-5,133,1),(54,58,7,2,64,6,0),(55,68,7,0,0,63,0),(56,73,7,0,2,0,0),(57,86,7,0,2,5,0),(58,87,7,0,0,90,0),(59,89,7,0,13,28,0),(60,5,8,147,-9,0,0),(61,34,8,0,0,49,0),(62,40,8,0,0,38,0),(63,58,8,0,11,28,0),(64,68,8,0,0,-1,0),(65,72,8,0,20,11,0),(66,86,8,0,1,9,0),(67,87,8,0,0,21,0),(68,89,8,0,5,8,0),(69,98,8,16,27,0,0),(70,16,9,0,0,61,0),(71,32,9,0,51,2,0),(72,34,9,0,9,59,0),(73,40,9,0,0,105,0),(74,58,9,0,2,35,1),(75,68,9,0,0,27,0),(76,71,9,304,14,0,2),(77,72,9,0,34,0,0),(78,87,9,0,0,16,1),(79,89,9,0,0,-1,0),(80,5,10,84,6,0,1),(81,12,10,0,0,4,0),(82,16,10,0,0,8,0),(83,32,10,0,41,0,0),(84,34,10,0,0,23,0),(85,40,10,0,0,13,0),(86,58,10,0,2,28,1),(87,62,10,0,0,21,0),(88,68,10,0,0,90,1),(89,72,10,0,8,0,0),(90,73,10,0,-2,0,0),(91,89,10,0,8,0,0),(92,98,10,103,-4,0,1),(93,1,11,0,17,109,0),(94,5,11,381,42,0,1),(95,12,11,0,0,20,0),(96,30,11,0,0,21,0),(97,34,11,0,0,118,0),(98,37,11,0,0,2,1),(99,40,11,0,0,11,0),(100,58,11,0,37,50,0),(101,62,11,0,0,9,0),(102,68,11,0,-10,45,0),(103,72,11,0,6,0,0),(104,89,11,0,13,-4,0),(105,1,12,0,0,60,0),(106,24,12,0,0,0,0),(107,30,12,0,0,5,0),(108,34,12,0,4,77,1),(109,58,12,0,9,10,0),(110,68,12,0,0,7,0),(111,71,12,178,-25,0,0),(112,72,12,0,56,0,0),(113,87,12,0,0,9,0),(114,89,12,0,136,10,1),(115,1,1,0,0,133,1),(116,5,1,406,57,0,6),(117,12,1,0,0,-5,0),(118,30,1,0,0,18,0),(119,32,1,0,61,8,1),(120,34,1,0,0,83,0),(121,40,1,0,0,34,1),(122,50,1,0,0,13,0),(123,58,1,0,6,25,1),(124,68,1,0,0,73,1),(125,73,1,0,1,0,1),(126,86,1,0,0,8,0),(127,89,1,0,-1,16,0),(128,98,1,0,5,0,0),(129,1,13,0,0,-1,0),(130,30,13,0,0,41,0),(131,34,13,0,-4,74,0),(132,58,13,0,6,-1,0),(133,68,13,0,0,21,0),(134,70,13,0,0,10,0),(135,71,13,229,-3,0,2),(136,72,13,0,8,0,0),(137,87,13,0,0,84,1),(138,89,13,0,45,1,1);
/*!40000 ALTER TABLE `player_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `players`
--

DROP TABLE IF EXISTS `players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `players` (
  `player_id` int NOT NULL AUTO_INCREMENT,
  `team_id` int NOT NULL,
  `player_name` varchar(100) NOT NULL,
  `position` varchar(20) DEFAULT NULL,
  `api_player_id` bigint DEFAULT NULL,
  PRIMARY KEY (`player_id`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `players_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=130 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players`
--

LOCK TABLES `players` WRITE;
/*!40000 ALTER TABLE `players` DISABLE KEYS */;
INSERT INTO `players` VALUES (1,9,'Braydon Johnson','WR',4241407),(2,9,'Brock Martin','DE',4241419),(3,9,'Brendon Evers','DT',4241427),(4,9,'Matt Hembrough','LS',4257216),(5,9,'Spencer Sanders','QB',4361825),(6,9,'Kanion Williams','DB',4361827),(7,9,'Sean Michael Flanagan','S',4361828),(8,9,'Alex Hale','PK',4361831),(9,9,'Jason Taylor II','S',4361835),(10,9,'Hunter Woodard','OL',4361855),(11,9,'Tyler Lacy','DE',4361861),(12,9,'Braden Cassity','FB',4361862),(13,9,'Samuela Tuihalamaka','DL',4361864),(14,9,'Xavier Benson','LB',4362171),(15,9,'Ben Kopenski','DL',4404495),(16,9,'Langston Anderson','WR',4426568),(17,9,'Cole Birmingham','OL',4426709),(18,9,'Na\'Drian Dizadare','LB',4427081),(19,9,'Trace Ford','DL',4427207),(20,9,'Isreal Isuman-Hundley','DE',4427561),(21,9,'Demarco Jones','CB',4427657),(22,9,'Joe Michalski','OL',4427998),(23,9,'Kody Walterscheid','DE',4428781),(24,9,'Preston Wilson','OL',4428908),(25,9,'Korie Black','CB',4429281),(26,9,'Jason Brooks Jr.','OL',4429303),(27,9,'Casey Collier','OL',4429434),(28,9,'Taylor Miterko','OL',4430177),(29,9,'Xavier Ross','DE',4430428),(30,9,'Rashod Owens','WR',4430577),(31,9,'Andre Washington','RB',4430675),(32,9,'Dominic Richardson','RB',4430689),(33,9,'Nick Session','S',4430706),(34,9,'Brennan Presley','WR',4431342),(35,9,'Jeff Roberson','LB',4431362),(36,9,'Eli Russ','OL',4431364),(37,9,'Quinton Stewart','TE',4431417),(38,9,'Jabbar Muhammad','DB',4432440),(39,9,'Jordan Reagan','CB',4432508),(40,9,'Bryson Green','WR',4432705),(41,9,'Blaine Green','WR',4566153),(42,9,'Trey Rucker','S',4567046),(43,9,'Collin Clay','NT',4567154),(44,9,'Thomas Harper','S',4569323),(45,9,'Tom Hutton','P',4569326),(46,9,'Sione Asi','DT',4569328),(47,9,'Nick Martin','LB',4573188),(48,9,'Jake Springfield','OL',4574760),(49,9,'Gordie Geymuller','LB',4574765),(50,9,'Jake Schultz','FB',4574767),(51,9,'Tyren Irby','DE',4592220),(52,9,'Kendal Daniels','LB',4595343),(53,9,'Lyrik Rawls','DB',4602193),(54,9,'Mason Cobb','LB',4605483),(55,9,'Aden Kelley','DT',4612202),(56,9,'Collin Oliver','LB',4683059),(57,9,'Ty Williams','DB',4683139),(58,9,'Jaden Nixon','RB',4683165),(59,9,'Solomon Wright','DT',4683192),(60,9,'Donny Stephens','LB',4683198),(61,9,'Raymond Gay II','CB',4683307),(62,9,'Jaden Bray','WR',4683719),(63,9,'Kale Smith','CB',4683723),(64,9,'Cam Smith','CB',4683819),(65,9,'Logan Nobles','OL',4683822),(66,9,'Clayton Barbour','WR',4684929),(67,9,'CJ Tate','WR',4684934),(68,9,'JP Richardson','WR',4685183),(69,9,'De\'Kelvion Beamon','DB',4685257),(70,9,'Talyn Shettron','WR',4685517),(71,9,'Garret Rangel','QB',4685521),(72,9,'Deondre Jackson','RB',4692679),(73,9,'Zach Middleton','RB',4692838),(74,9,'Lamont Bishop','LB',4692839),(75,9,'Cole Stanley','CB',4692843),(76,9,'DeSean Buckner','CB',4692844),(77,9,'Cale Cabbiness','WR',4692846),(78,9,'Constantino Borrelli','LB',4692848),(79,9,'Bo Hardy','LB',4692851),(80,9,'Marcus Duckworth','NT',4692854),(81,9,'Jake Henry','OL',4692855),(82,9,'Ryan Baker','DE',4692856),(83,9,'Zeke Zaragoza','LS',4692857),(84,9,'Gabe Brown','LB',4695708),(85,9,'Tanner Brown','PK',4696736),(86,9,'Braylin Presley','RB',4702729),(87,9,'Stephon Johnson','WR',4702830),(88,9,'DJ McKinney','CB',4707184),(89,9,'Ollie Gordon II','RB',4711533),(90,9,'Landon Dean','DT',4715344),(91,9,'Cameron Epps','S',4715347),(92,9,'Mason Gilkey','WR',4715348),(93,9,'DeSean Brown','DE',4820577),(94,9,'Calvin Harvey','OL',4833362),(95,9,'Austin Kawecki','OL',4833363),(96,9,'Jaleel Johnson','DE',4869314),(97,9,'Tabry Shettron','TE',4869815),(98,9,'Gunnar Gundy','QB',4874519),(99,9,'Vance Hooper','WR',4874520),(100,9,'Nathan Latu','DE',4874525),(101,9,'Carter Barnard','S',4880290),(102,9,'Luke McEndoo','FB',4880291),(103,9,'Hilton Marsh','OL',4880293),(104,9,'Logan Ward','PK',4880294),(105,9,'Jed Wagner','NT',4880295),(106,9,'Caleb Etienne','OL',4880297),(107,9,'Justin Hines','DE',4880299),(108,9,'Peyton Kramer','WR',4892437),(109,9,'Dillon Metcalf','DE',4892438),(110,9,'Parker Robertson','S',4892440),(111,9,'Davis Dotson','OL',4911905),(112,9,'Rylan McQuarters','WR',5081936),(113,9,'Gavynn Parker','QB',5081937),(114,9,'CJ Brown','RB',5081938),(115,9,'Eli Williams','S',5081939),(116,9,'Chance Clements','LB',5081940),(117,9,'Garrick Martin','S',5081941),(118,9,'Elijah Wright','LB',5081942),(119,9,'Dylan Davis','S',5081943),(120,9,'Viliami Makahununiu','OL',5081944),(121,9,'Martin Sheared','DE',5081946),(122,9,'Chewy Wade','OL',5081947),(123,9,'Carson Shelton','OL',5081948),(124,9,'Evan Bax','OL',5081949),(125,9,'Preston Hickey','DL',5081950),(126,9,'Brayden Burke','DE',5081951),(127,9,'Tyrone Webber','OL',5081952),(128,9,'Rashad Dixon','WR',5081954),(129,9,'AJ Ridener','NT',5092320);
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teams`
--

DROP TABLE IF EXISTS `teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teams` (
  `team_id` int NOT NULL AUTO_INCREMENT,
  `team_name` varchar(100) NOT NULL,
  `conference` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`team_id`),
  UNIQUE KEY `team_name` (`team_name`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teams`
--

LOCK TABLES `teams` WRITE;
/*!40000 ALTER TABLE `teams` DISABLE KEYS */;
INSERT INTO `teams` VALUES (1,'Iowa State',NULL),(2,'Kansas State',NULL),(3,'TCU',NULL),(4,'Kansas',NULL),(5,'Texas',NULL),(6,'Texas Tech',NULL),(7,'Arizona State',NULL),(8,'West Virginia',NULL),(9,'Oklahoma State',NULL),(10,'Baylor',NULL),(11,'Wisconsin',NULL),(12,'Arkansas-Pine Bluff',NULL),(13,'Oklahoma',NULL),(14,'Central Michigan',NULL),(18,'Central Arkansas',NULL),(22,'Murray State',NULL),(24,'Arizona',NULL),(25,'UCF',NULL),(26,'Colorado',NULL),(27,'UT Martin',NULL),(28,'Utah',NULL),(30,'South Alabama',NULL),(31,'Cincinnati',NULL),(32,'Tulsa',NULL),(34,'Arkansas',NULL),(35,'Houston',NULL),(36,'South Dakota State',NULL),(37,'Oregon',NULL),(39,'Texas A&M',NULL),(41,'BYU',NULL);
/*!40000 ALTER TABLE `teams` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 21:13:47
