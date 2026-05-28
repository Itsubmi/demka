-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: new
-- ------------------------------------------------------
-- Server version	8.0.45
USE daabase;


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
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name_c` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Женская обувь'),(2,'Мужская обувь');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `client`
--

DROP TABLE IF EXISTS `client`;
/*!50001 DROP VIEW IF EXISTS `client`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `client` AS SELECT 
 1 AS `fio`,
 1 AS `name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `order_cart`
--

DROP TABLE IF EXISTS `order_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_cart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `article` varchar(45) DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_idx` (`client_id`),
  CONSTRAINT `client` FOREIGN KEY (`client_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_cart`
--

LOCK TABLES `order_cart` WRITE;
/*!40000 ALTER TABLE `order_cart` DISABLE KEYS */;
INSERT INTO `order_cart` VALUES (1,'А112Т4',2,4),(2,'F635R4',2,4),(3,'H782T5',1,1),(4,'G783F5',1,1),(5,'J384T6',10,2),(6,'D572U8',10,2),(7,'F572H7',5,3),(8,'D329H3',4,3),(9,'А112Т4',2,4),(10,'F635R4',2,4),(11,'H782T5',1,1),(12,'G783F5',1,1),(13,'J384T6',10,2),(14,'D572U8',10,2),(15,'F572H7',5,3),(16,'D329H3',4,3),(17,'B320R5',5,4),(18,'G432E4',1,4),(19,'S213E3',5,4),(20,'E482R4',5,4);
/*!40000 ALTER TABLE `order_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `postav`
--

DROP TABLE IF EXISTS `postav`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `postav` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name_pos` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `postav`
--

LOCK TABLES `postav` WRITE;
/*!40000 ALTER TABLE `postav` DISABLE KEYS */;
INSERT INTO `postav` VALUES (1,'Kari'),(2,'Обувь для вас');
/*!40000 ALTER TABLE `postav` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proizvod`
--

DROP TABLE IF EXISTS `proizvod`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proizvod` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name_pr` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proizvod`
--

LOCK TABLES `proizvod` WRITE;
/*!40000 ALTER TABLE `proizvod` DISABLE KEYS */;
INSERT INTO `proizvod` VALUES (1,'Kari'),(2,'Marco Tozzi'),(3,'Рос'),(4,'Rieker'),(5,'Alessio Nesca'),(6,'CROSBY');
/*!40000 ALTER TABLE `proizvod` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Администратор'),(2,'Менеджер'),(3,'Авторизированный клиент');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `statusss`
--

DROP TABLE IF EXISTS `statusss`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `statusss` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `statusss`
--

LOCK TABLES `statusss` WRITE;
/*!40000 ALTER TABLE `statusss` DISABLE KEYS */;
INSERT INTO `statusss` VALUES (1,'Завершен'),(2,'Новый');
/*!40000 ALTER TABLE `statusss` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tovar`
--

DROP TABLE IF EXISTS `tovar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tovar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `article` text,
  `name_brand` int DEFAULT NULL,
  `price` int DEFAULT NULL,
  `postav` int DEFAULT NULL,
  `proizvod` int DEFAULT NULL,
  `category` int DEFAULT NULL,
  `distinct` int DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `description` text,
  `photo` text,
  PRIMARY KEY (`id`),
  KEY `cat_idx` (`category`),
  KEY `proizvod_idx` (`proizvod`),
  KEY `postav_idx` (`postav`),
  KEY `typ_idx` (`name_brand`),
  CONSTRAINT `cat` FOREIGN KEY (`category`) REFERENCES `category` (`id`),
  CONSTRAINT `postav` FOREIGN KEY (`postav`) REFERENCES `postav` (`id`),
  CONSTRAINT `proizvod` FOREIGN KEY (`proizvod`) REFERENCES `proizvod` (`id`),
  CONSTRAINT `typ` FOREIGN KEY (`name_brand`) REFERENCES `typeeee` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tovar`
--

LOCK TABLES `tovar` WRITE;
/*!40000 ALTER TABLE `tovar` DISABLE KEYS */;
INSERT INTO `tovar` VALUES (1,'А112Т4',1,4990,1,1,1,3,6,'Женские Ботинки демисезонные kari','1.jpg'),(2,'F635R4',1,3244,2,2,1,2,13,'Ботинки Marco Tozzi женские демисезонные, размер 39, цвет бежевый','2.jpg'),(3,'H782T5',2,4499,1,1,2,4,5,'Туфли kari мужские классика MYZ21AW-450A, размер 43, цвет: черный','3.jpg'),(4,'G783F5',1,5900,1,3,2,2,8,'Мужские ботинки Рос-Обувь кожаные с натуральным мехом','4.jpg'),(5,'J384T6',1,3800,2,4,2,2,16,'B3430/14 Полуботинки мужские Rieker','5.jpg'),(6,'D572U8',3,4100,2,3,2,3,6,'129615-4 Кроссовки мужские','6.jpg'),(7,'F572H7',2,2700,1,2,1,2,14,'Туфли Marco Tozzi женские летние, размер 39, цвет черный','7.jpg'),(8,'D329H3',4,1890,2,5,1,4,4,'Полуботинки Alessio Nesca женские 3-30797-47, размер 37, цвет: бордовый','8.jpg'),(9,'B320R5',2,4300,1,4,1,2,6,'Туфли Rieker женские демисезонные, размер 41, цвет коричневый','9.jpg'),(10,'G432E4',2,2800,1,1,1,3,15,'Туфли kari женские TR-YR-413017, размер 37, цвет: черный','10.jpg'),(11,'S213E3',4,2156,2,6,2,3,6,'407700/01-01 Полуботинки мужские CROSBY',''),(12,'E482R4',4,1800,1,1,1,2,14,'Полуботинки kari женские MYZ20S-149, размер 41, цвет: черный',''),(13,'S634B5',5,5500,2,6,2,3,0,'Кеды Caprice мужские демисезонные, размер 42, цвет черный',''),(14,'K345R4',4,2100,2,6,2,2,3,'407700/01-02 Полуботинки мужские CROSBY',''),(15,'O754F4',2,5400,2,4,1,4,18,'Туфли женские демисезонные Rieker артикул 55073-68/37',''),(16,'G531F4',1,6600,1,1,1,12,9,'Ботинки женские зимние ROMER арт. 893167-01 Черный',''),(17,'J542F5',6,500,1,1,2,13,0,'Тапочки мужские Арт.70701-55-67син р.41',''),(18,'B431R5',1,2700,2,4,2,2,5,'Мужские кожаные ботинки/мужские ботинки',''),(19,'P764G4',2,6800,1,6,1,15,15,'Туфли женские, ARGO, размер 38',''),(20,'C436G5',1,10200,1,5,1,15,9,'Ботинки женские, ARGO, размер 40',''),(21,'F427R5',1,11800,2,4,1,15,11,'Ботинки на молнии с декоративной пряжкой FRAU',''),(22,'N457T5',4,4600,1,6,1,3,13,'Полуботинки Ботинки черные зимние, мех',''),(23,'D364R4',2,12400,1,1,1,16,5,'Туфли Luiza Belly женские Kate-lazo черные из натуральной замши',''),(24,'S326R5',6,9900,2,6,2,17,15,'Мужские кожаные тапочки \"Профиль С.Дали\" ',''),(25,'L754R4',4,1700,1,1,1,2,7,'Полуботинки kari женские WB2020SS-26, размер 38, цвет: черный',''),(26,'M542T5',5,2800,2,4,2,18,3,'Кроссовки мужские TOFA',''),(27,'D268G5',2,4399,2,4,1,3,12,'Туфли Rieker женские демисезонные, размер 36, цвет коричневый',''),(28,'T324F5',7,4699,1,6,1,2,5,'Сапоги замша Цвет: синий',''),(29,'K358H6',6,599,1,4,2,20,2,'Тапочки мужские син р.41',''),(30,'H535R5',1,2300,2,4,1,2,7,'Женские Ботинки демисезонные','');
/*!40000 ALTER TABLE `tovar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `tovarrrr`
--

DROP TABLE IF EXISTS `tovarrrr`;
/*!50001 DROP VIEW IF EXISTS `tovarrrr`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `tovarrrr` AS SELECT 
 1 AS `photo`,
 1 AS `name_t`,
 1 AS `name_c`,
 1 AS `description`,
 1 AS `distinc`,
 1 AS `price`,
 1 AS `postav`,
 1 AS `proizv`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `typeeee`
--

DROP TABLE IF EXISTS `typeeee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `typeeee` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name_t` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `typeeee`
--

LOCK TABLES `typeeee` WRITE;
/*!40000 ALTER TABLE `typeeee` DISABLE KEYS */;
INSERT INTO `typeeee` VALUES (1,'Ботинки'),(2,'Туфли'),(3,'Кроссовки'),(4,'Полуботинки'),(5,'Кеды'),(6,'Тапочки'),(7,'Сапоги');
/*!40000 ALTER TABLE `typeeee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fio` varchar(45) DEFAULT NULL,
  `login` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `role_idx` (`role_id`),
  CONSTRAINT `role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Никифорова Весения Николаевна','94d5ous@gmail.com','uzWC67',1),(2,'Сазонов Руслан Германович','uth4iz@mail.com','2L6KZG',1),(3,'Одинцов Серафим Артёмович','yzls62@outlook.com','JlFRCZ',1),(4,'Степанов Михаил Артёмович','1diph5e@tutanota.com','8ntwUp',2),(5,'Ворсин Петр Евгеньевич','tjde7c@yahoo.com','YOyhfR',2),(6,'Старикова Елена Павловна','wpmrc3do@tutanota.com','RSbvHv',2),(7,'Михайлюк Анна Вячеславовна','5d4zbu@tutanota.com','rwVDh9',3),(8,'Ситдикова Елена Анатольевна','ptec8ym@yahoo.com','LdNyos',3),(9,'Ворсин Петр Евгеньевич','1qz4kw@mail.com','gynQMT',3),(10,'Старикова Елена Павловна','4np6se@mail.com','AtnDjr',3),(11,'Пихто','l1','ps1',1),(12,'Уляля','l2','ps2',2),(13,'Кирито','l3','ps3',3);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zakaz`
--

DROP TABLE IF EXISTS `zakaz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zakaz` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_order` int DEFAULT NULL,
  `data_zak` date DEFAULT NULL,
  `data_dostav` date DEFAULT NULL,
  `adress_id` int DEFAULT NULL,
  `code` int DEFAULT NULL,
  `id_statuss` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `stat_idx` (`id_statuss`),
  KEY `ord_idx` (`id_order`),
  CONSTRAINT `ord` FOREIGN KEY (`id_order`) REFERENCES `order_cart` (`id`),
  CONSTRAINT `stat` FOREIGN KEY (`id_statuss`) REFERENCES `statusss` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zakaz`
--

LOCK TABLES `zakaz` WRITE;
/*!40000 ALTER TABLE `zakaz` DISABLE KEYS */;
INSERT INTO `zakaz` VALUES (1,1,'2025-02-27','2025-04-20',1,901,1),(2,2,'2025-02-27','2025-04-20',1,901,1),(3,3,'2025-02-27','2025-04-21',1,902,1),(4,4,'2025-02-27','2025-04-21',1,902,1),(5,5,'2025-02-27','2025-04-22',1,903,1),(6,6,'2025-02-27','2025-04-22',1,903,1),(7,7,'2025-02-27','2025-04-23',1,904,1),(8,8,'2025-02-27','2025-04-23',1,904,1),(9,9,'2025-02-27','2025-04-24',1,905,1),(10,10,'2025-02-27','2025-04-24',1,905,1),(11,11,'2025-02-27','2025-04-25',1,906,1),(12,12,'2025-02-27','2025-04-25',1,906,1),(13,13,'2025-02-27','2025-04-26',1,907,1),(14,14,'2025-02-27','2025-04-26',1,907,1),(15,15,'2025-02-27','2025-04-27',1,908,2),(16,16,'2025-02-27','2025-04-27',1,908,2),(17,17,'2025-02-27','2025-04-28',1,909,2),(18,18,'2025-02-27','2025-04-28',1,909,2),(19,19,'2025-02-27','2025-04-29',1,910,2),(20,20,'2025-02-27','2025-04-29',1,910,2);
/*!40000 ALTER TABLE `zakaz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `zakazi`
--

DROP TABLE IF EXISTS `zakazi`;
/*!50001 DROP VIEW IF EXISTS `zakazi`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `zakazi` AS SELECT 
 1 AS `id_order`,
 1 AS `fio`,
 1 AS `data_zak`,
 1 AS `data_dostav`,
 1 AS `adress_id`,
 1 AS `name`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `client`
--

/*!50001 DROP VIEW IF EXISTS `client`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `client` AS select `u`.`fio` AS `fio`,`r`.`name` AS `name` from (`user` `u` join `role` `r` on((`u`.`role_id` = `r`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `tovarrrr`
--

/*!50001 DROP VIEW IF EXISTS `tovarrrr`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `tovarrrr` AS select `t`.`photo` AS `photo`,`typ`.`name_t` AS `name_t`,`c`.`name_c` AS `name_c`,`t`.`description` AS `description`,`t`.`distinct` AS `distinc`,`t`.`price` AS `price`,`pos`.`name_pos` AS `postav`,`pr`.`name_pr` AS `proizv` from ((((`tovar` `t` join `typeeee` `typ` on((`t`.`name_brand` = `typ`.`id`))) join `category` `c` on((`t`.`category` = `c`.`id`))) join `proizvod` `pr` on((`t`.`proizvod` = `pr`.`id`))) join `postav` `pos` on((`t`.`postav` = `pos`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `zakazi`
--

/*!50001 DROP VIEW IF EXISTS `zakazi`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `zakazi` AS select `z`.`id_order` AS `id_order`,`u`.`fio` AS `fio`,`z`.`data_zak` AS `data_zak`,`z`.`data_dostav` AS `data_dostav`,`z`.`adress_id` AS `adress_id`,`s`.`name` AS `name` from (((`zakaz` `z` join `order_cart` `oc` on((`z`.`id` = `oc`.`id`))) join `user` `u` on((`oc`.`client_id` = `u`.`id`))) join `statusss` `s` on((`z`.`id_statuss` = `s`.`id`))) */;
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

-- Dump completed on 2026-05-28  2:07:29
