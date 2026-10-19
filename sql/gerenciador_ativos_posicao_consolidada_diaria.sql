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
-- Table structure for table `posicao_consolidada_diaria`
--

DROP TABLE IF EXISTS `posicao_consolidada_diaria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posicao_consolidada_diaria` (
  `id_posicao` int NOT NULL AUTO_INCREMENT,
  `id_carteira` int NOT NULL,
  `id_ativo_financeiro` int NOT NULL,
  `data_posicao` date NOT NULL,
  `quantidade_saldo` decimal(15,4) NOT NULL,
  `custo_medio_unitario` decimal(15,4) NOT NULL,
  `valor_investido_total` decimal(15,2) NOT NULL,
  `valor_mercado_total` decimal(15,2) NOT NULL,
  `lucro_prejuizo_acumulado` decimal(15,2) NOT NULL,
  `rentabilidade_pct_acumulada` decimal(8,4) NOT NULL,
  PRIMARY KEY (`id_posicao`),
  KEY `fk_posicao_ativo` (`id_ativo_financeiro`),
  KEY `idx_posicao_carteira_data` (`id_carteira`,`data_posicao`),
  CONSTRAINT `fk_posicao_ativo` FOREIGN KEY (`id_ativo_financeiro`) REFERENCES `ativos_financeiros` (`id_ativo_financeiro`) ON DELETE CASCADE,
  CONSTRAINT `fk_posicao_carteira` FOREIGN KEY (`id_carteira`) REFERENCES `carteiras_investimento` (`id_carteira`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posicao_consolidada_diaria`
--

LOCK TABLES `posicao_consolidada_diaria` WRITE;
/*!40000 ALTER TABLE `posicao_consolidada_diaria` DISABLE KEYS */;
INSERT INTO `posicao_consolidada_diaria` VALUES (1,2,1,'2026-10-15',50.0000,32.5000,1625.00,1790.00,165.00,10.1538),(2,1,4,'2026-10-15',10.0000,14500.0000,145000.00,148500.00,3500.00,2.4137),(3,3,3,'2026-10-15',50.0000,102.3000,5115.00,5255.00,140.00,2.7370),(4,2,5,'2026-10-15',200.0000,26.8000,5360.00,5500.00,140.00,2.6119),(5,2,1,'2026-10-16',50.0000,32.5000,1625.00,1800.00,175.00,10.7692);
/*!40000 ALTER TABLE `posicao_consolidada_diaria` ENABLE KEYS */;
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
