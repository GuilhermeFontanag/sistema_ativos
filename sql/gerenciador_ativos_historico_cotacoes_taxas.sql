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
-- Table structure for table `historico_cotacoes_taxas`
--

DROP TABLE IF EXISTS `historico_cotacoes_taxas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historico_cotacoes_taxas` (
  `id_historico_cotacao` int NOT NULL AUTO_INCREMENT,
  `id_ativo_financeiro` int NOT NULL,
  `data_cotacao` date NOT NULL,
  `preco_fechamento_unitario` decimal(15,4) NOT NULL,
  `fonte_dados` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_historico_cotacao`),
  KEY `idx_cotacoes_ativo_data` (`id_ativo_financeiro`,`data_cotacao`),
  CONSTRAINT `fk_historico_ativo` FOREIGN KEY (`id_ativo_financeiro`) REFERENCES `ativos_financeiros` (`id_ativo_financeiro`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historico_cotacoes_taxas`
--

LOCK TABLES `historico_cotacoes_taxas` WRITE;
/*!40000 ALTER TABLE `historico_cotacoes_taxas` DISABLE KEYS */;
INSERT INTO `historico_cotacoes_taxas` VALUES (1,1,'2026-10-15',35.8000,'API B3'),(2,3,'2026-10-15',105.1000,'API B3'),(3,5,'2026-10-15',27.5000,'API B3'),(4,4,'2026-10-15',14850.0000,'Banco Central'),(5,2,'2026-10-15',1150.5000,'Calculo Interno CDI');
/*!40000 ALTER TABLE `historico_cotacoes_taxas` ENABLE KEYS */;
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
