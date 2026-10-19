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
-- Table structure for table `custos_tributacao`
--

DROP TABLE IF EXISTS `custos_tributacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custos_tributacao` (
  `id_custo` int NOT NULL AUTO_INCREMENT,
  `id_transacao` int DEFAULT NULL,
  `id_provento` int DEFAULT NULL,
  `tipo_custo` enum('IRRF_Regressivo','IOF','Emolumentos_B3','Taxa_Custodia') NOT NULL,
  `aliquota_aplicada` decimal(5,2) DEFAULT NULL,
  `valor_custo` decimal(15,2) NOT NULL,
  `data_registro` date NOT NULL,
  PRIMARY KEY (`id_custo`),
  KEY `fk_custos_transacao` (`id_transacao`),
  KEY `fk_custos_provento` (`id_provento`),
  CONSTRAINT `fk_custos_provento` FOREIGN KEY (`id_provento`) REFERENCES `proventos_recebidos` (`id_provento`) ON DELETE CASCADE,
  CONSTRAINT `fk_custos_transacao` FOREIGN KEY (`id_transacao`) REFERENCES `transacoes_investimento` (`id_transacao`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custos_tributacao`
--

LOCK TABLES `custos_tributacao` WRITE;
/*!40000 ALTER TABLE `custos_tributacao` DISABLE KEYS */;
INSERT INTO `custos_tributacao` VALUES (1,1,NULL,'Emolumentos_B3',NULL,1.05,'2026-01-15'),(2,2,NULL,'Taxa_Custodia',NULL,0.00,'2026-02-20'),(3,NULL,2,'IRRF_Regressivo',15.00,6.00,'2026-06-15'),(4,5,NULL,'Emolumentos_B3',NULL,0.58,'2026-08-10'),(5,NULL,5,'IRRF_Regressivo',15.00,7.50,'2026-10-10');
/*!40000 ALTER TABLE `custos_tributacao` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-19 17:00:16
