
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
DROP TABLE IF EXISTS `pagos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pagos` (
  `id_pago` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `metodo_pago` varchar(50) DEFAULT NULL,
  `estado` enum('pendiente','aprobado','rechazado') NOT NULL DEFAULT 'pendiente',
  `fecha_pago` timestamp NOT NULL DEFAULT current_timestamp(),
  `id_servidor` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_pago`),
  KEY `id_usuario` (`id_usuario`),
  KEY `pagos_ibfk_2` (`id_servidor`),
  CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  CONSTRAINT `pagos_ibfk_2` FOREIGN KEY (`id_servidor`) REFERENCES `servidores` (`id_servidor`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pagos` WRITE;
/*!40000 ALTER TABLE `pagos` DISABLE KEYS */;
INSERT INTO `pagos` VALUES (4,14,12000.00,'mercadopago','aprobado','2026-12-01 00:50:10',NULL),(5,14,12000.00,'mercadopago','aprobado','2026-12-01 00:50:48',17),(6,14,3000.00,'mercadopago','aprobado','2026-12-01 01:08:33',18);
/*!40000 ALTER TABLE `pagos` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `planes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `planes` (
  `id_plan` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `ram_gb` int(11) NOT NULL,
  `cpu_cores` int(11) NOT NULL,
  `almacenamiento_gb` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `max_jugadores` int(11) NOT NULL DEFAULT 10,
  `descripcion` varchar(255) DEFAULT NULL,
  `recomendacion` varchar(500) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_plan`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `planes` WRITE;
/*!40000 ALTER TABLE `planes` DISABLE KEYS */;
INSERT INTO `planes` VALUES (1,'Slime',2,1,10,3000.00,5,'El plan inicial para probar NexusHost.','Perfecto para disfrutar de una experiencia vanilla con un par de amigos. No se recomienda usar mods, plugins pesados ni explorar mucho terreno nuevo al mismo tiempo.','/mobs/1.png'),(2,'Araña',3,1,15,4500.00,8,'Vanilla para un grupo chico.','Ideal para un mundo vanilla con un grupo chico. Podés sumar algún plugin liviano, pero no se recomiendan los mods pesados ni la generación intensiva de terreno.','/mobs/2.png'),(3,'Zombie',4,2,20,6000.00,12,'Ideal para jugar con amigos sin complicarse.','Una buena opción para jugar con amigos sin complicarse. Funciona bien con vanilla o Paper y algunos plugins. No se recomiendan modpacks grandes.','/mobs/3.png'),(4,'Esqueleto',6,2,30,9000.00,20,'Vanilla con algunos plugins.','Pensado para un servidor vanilla más activo o con varios plugins de administración. Admite mods livianos si no hay muchos jugadores conectados.','/mobs/4.png'),(5,'Creeper',8,3,40,12000.00,30,'El equilibrio justo para una comunidad chica.','El equilibrio justo para una comunidad chica. Soporta varios plugins y modpacks livianos. Conviene pregenerar el mapa para evitar lag al explorar.','/mobs/5.png'),(6,'Blaze',10,4,60,15000.00,40,'Para modpacks livianos.','Recomendado para modpacks livianos y medianos. Tiene margen para varios jugadores explorando a la vez, aunque los modpacks más pesados pueden quedarle justos.','/mobs/6.png'),(7,'Enderman',12,4,80,18000.00,60,'Modpacks medianos y más jugadores.','Una opción cómoda para modpacks medianos y comunidades activas. Permite sumar mods de generación de terreno con buen rendimiento.','/mobs/7.png'),(8,'Warden',16,6,100,24000.00,80,'Para comunidades grandes y modpacks pesados.','Preparado para modpacks pesados y comunidades grandes. Es una buena elección si tu servidor tiene muchos jugadores conectados todos los días.','/mobs/8.png'),(9,'Herobrine',24,8,150,36000.00,120,'El plan más potente de NexusHost.','Máxima potencia para los proyectos más exigentes: modpacks muy pesados, muchos jugadores y mundos enormes. Si recién empezás, un plan menor te va a alcanzar.','/mobs/9.png');
/*!40000 ALTER TABLE `planes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `servidores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `servidores` (
  `id_servidor` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_plan` int(11) DEFAULT NULL,
  `nombre_servidor` varchar(100) NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `estado` enum('encendido','apagado','suspendido') NOT NULL DEFAULT 'apagado',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `edicion` enum('java','bedrock') NOT NULL DEFAULT 'java',
  `tipo_software` enum('vanilla','paper','forge','fabric') NOT NULL DEFAULT 'vanilla',
  `version` varchar(20) NOT NULL DEFAULT '1.20.4',
  `puerto` int(11) NOT NULL DEFAULT 25565,
  `id_ubicacion` int(11) DEFAULT NULL,
  `ram_gb` int(11) DEFAULT NULL,
  `almacenamiento_gb` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_servidor`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_plan` (`id_plan`),
  KEY `servidores_ibfk_3` (`id_ubicacion`),
  CONSTRAINT `servidores_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  CONSTRAINT `servidores_ibfk_2` FOREIGN KEY (`id_plan`) REFERENCES `planes` (`id_plan`),
  CONSTRAINT `servidores_ibfk_3` FOREIGN KEY (`id_ubicacion`) REFERENCES `ubicaciones` (`id_ubicacion`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `servidores` WRITE;
/*!40000 ALTER TABLE `servidores` DISABLE KEYS */;
INSERT INTO `servidores` VALUES (13,12,NULL,'hola','play.nexushost.gg','encendido','2026-11-21 03:34:57','java','vanilla','1.20.4',25565,1,12,70),(15,10,7,'pepe','play.nexushost.gg','encendido','2026-11-23 05:05:11','java','vanilla','1.20.4',25565,1,NULL,NULL),(17,14,5,'Mi Survival 2','play.nexushost.gg','apagado','2026-12-01 00:50:48','java','vanilla','1.20.4',25565,1,NULL,NULL),(18,14,1,'el pepe','play.nexushost.gg','apagado','2026-12-01 01:08:33','java','vanilla','1.20.4',25565,1,NULL,NULL);
/*!40000 ALTER TABLE `servidores` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `ubicaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ubicaciones` (
  `id_ubicacion` int(11) NOT NULL AUTO_INCREMENT,
  `ciudad` varchar(50) NOT NULL,
  PRIMARY KEY (`id_ubicacion`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `ubicaciones` WRITE;
/*!40000 ALTER TABLE `ubicaciones` DISABLE KEYS */;
INSERT INTO `ubicaciones` VALUES (1,'Buenos Aires'),(2,'São Paulo'),(3,'Miami'),(4,'Frankfurt');
/*!40000 ALTER TABLE `ubicaciones` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('cliente','admin') NOT NULL DEFAULT 'cliente',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (10,'prueba','prueba@nexushost.gg','$2b$10$JAj5KY2hbkTJkXFtDEDZOO9buAYLIgheiSMObRD9OvCJXRbVHwPly','cliente','2026-11-20 20:24:24'),(11,'adminprueba','adminprueba@nexushost.gg','$2b$10$zbyVfDiSfSCzcHqw5jYQ1ucs9TCzgNe24qi3Pp3Mcfk9W8jZfMWcy','admin','2026-11-20 21:55:40'),(12,'holaz','hola@gmail.com','$2b$10$j38dltU92NnlShE0wlZYG.w4ScpREpuokN3tc4HqbxkMpRzp0sSZi','cliente','2026-11-21 03:33:43'),(14,'compra_test','compra_test@nexushost.gg','$2b$10$mMSQgSBV2Q5haC1lrkq50urT9iRcxRGcp/qAExm0xXJ/biMdQzv4G','cliente','2026-12-01 00:48:45');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

