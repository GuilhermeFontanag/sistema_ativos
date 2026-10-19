-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: gerenciador_ativos
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `proventos_recebidos`
--

DROP TABLE IF EXISTS `proventos_recebidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proventos_recebidos` (
  `id_provento` int NOT NULL AUTO_INCREMENT,
  `id_ativo_financeiro` int NOT NULL,
  `id_carteira` int NOT NULL,
  `tipo_provento` enum('Dividendo','JCP','Rendimento') NOT NULL,
  `data_com` date DEFAULT NULL,
  `data_pagamento` date NOT NULL,
  `valor_bruto` decimal(15,2) NOT NULL,
  `imposto_retido` decimal(15,2) NOT NULL,
  `valor_liquido` decimal(15,2) NOT NULL,
  PRIMARY KEY (`id_provento`),
  KEY `fk_proventos_ativo` (`id_ativo_financeiro`),
  KEY `fk_proventos_carteira` (`id_carteira`),
  CONSTRAINT `fk_proventos_ativo` FOREIGN KEY (`id_ativo_financeiro`) REFERENCES `ativos_financeiros` (`id_ativo_financeiro`) ON DELETE CASCADE,
  CONSTRAINT `fk_proventos_carteira` FOREIGN KEY (`id_carteira`) REFERENCES `carteiras_investimento` (`id_carteira`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proventos_recebidos`
--

LOCK TABLES `proventos_recebidos` WRITE;
/*!40000 ALTER TABLE `proventos_recebidos` DISABLE KEYS */;
INSERT INTO `proventos_recebidos` VALUES (1,1,2,'Dividendo','2026-02-28','2026-03-15',55.00,0.00,55.00),(2,1,2,'JCP','2026-05-30','2026-06-15',40.00,6.00,34.00),(3,3,3,'Rendimento','2026-08-31','2026-09-14',60.00,0.00,60.00),(4,5,2,'Dividendo','2026-08-15','2026-08-30',120.00,0.00,120.00),(5,1,2,'JCP','2026-09-30','2026-10-10',50.00,7.50,42.50);
/*!40000 ALTER TABLE `proventos_recebidos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-19 17:00:14
