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
-- Table structure for table `ativos_financeiros`
--

DROP TABLE IF EXISTS `ativos_financeiros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ativos_financeiros` (
  `id_ativo_financeiro` int NOT NULL AUTO_INCREMENT,
  `id_tipo_ativo` int NOT NULL,
  `id_instituicao_emissora` int NOT NULL,
  `ticker_codigo` varchar(30) NOT NULL,
  `nome_ativo` varchar(150) NOT NULL,
  `indexador_taxa` varchar(50) DEFAULT NULL,
  `data_emissao` date DEFAULT NULL,
  `data_vencimento` date DEFAULT NULL,
  `liquidez` enum('Diaria','No Vencimento','D+1','D+30') NOT NULL,
  PRIMARY KEY (`id_ativo_financeiro`),
  KEY `fk_ativos_tipo` (`id_tipo_ativo`),
  KEY `fk_ativos_emissora` (`id_instituicao_emissora`),
  KEY `idx_ativos_ticker` (`ticker_codigo`),
  CONSTRAINT `fk_ativos_emissora` FOREIGN KEY (`id_instituicao_emissora`) REFERENCES `instituicoes_financeiras` (`id_instituicao`) ON DELETE CASCADE,
  CONSTRAINT `fk_ativos_tipo` FOREIGN KEY (`id_tipo_ativo`) REFERENCES `tipos_ativos` (`id_tipo_ativo`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ativos_financeiros`
--

LOCK TABLES `ativos_financeiros` WRITE;
/*!40000 ALTER TABLE `ativos_financeiros` DISABLE KEYS */;
INSERT INTO `ativos_financeiros` VALUES (1,2,1,'ITUB4','Itaú Unibanco PN',NULL,NULL,NULL,'D+1'),(2,3,3,'CDB_BTG_110','CDB BTG Pactual 110% CDI','110% CDI','2025-05-10','2027-05-10','No Vencimento'),(3,4,2,'KNCR11','Kinea Rendimentos Imobiliários',NULL,NULL,NULL,'D+1'),(4,5,5,'TS_2029','Tesouro Selic 2029','Selic + 0.15%','2023-01-01','2029-03-01','Diaria'),(5,1,5,'BBAS3','Banco do Brasil ON',NULL,NULL,NULL,'D+1');
/*!40000 ALTER TABLE `ativos_financeiros` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-19 17:00:13
