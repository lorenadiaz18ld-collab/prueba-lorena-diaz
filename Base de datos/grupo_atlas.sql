/*
SQLyog Community v13.2.1 (64 bit)
MySQL - 8.3.0 : Database - grupo_atlas
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`grupo_atlas` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `grupo_atlas`;

/*Table structure for table `clientes` */

DROP TABLE IF EXISTS `clientes`;

CREATE TABLE `clientes` (
  `id_cliente` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `ciudad` varchar(50) DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `clientes` */

insert  into `clientes`(`id_cliente`,`nombre`,`ciudad`,`fecha_registro`) values 
(1,'Juan Pérez','Bogotá','2023-01-15'),
(2,'María López','Medellín','2023-02-20'),
(3,'Carlos Gómez','Cali','2023-03-05'),
(4,'Ana Torres','Bogotá','2023-03-25'),
(5,'Luis Ramírez','Barranquilla','2023-04-10');

/*Table structure for table `productos` */

DROP TABLE IF EXISTS `productos`;

CREATE TABLE `productos` (
  `id_producto` bigint NOT NULL AUTO_INCREMENT,
  `categoria` varchar(50) DEFAULT NULL,
  `precio` float DEFAULT NULL,
  PRIMARY KEY (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `productos` */

insert  into `productos`(`id_producto`,`categoria`,`precio`) values 
(1,'Electrónica',500),
(2,'Electrónica',1000),
(3,'Hogar',200),
(4,'Hogar',750),
(5,'Ropa',100);

/*Table structure for table `ventas` */

DROP TABLE IF EXISTS `ventas`;

CREATE TABLE `ventas` (
  `id_venta` bigint NOT NULL AUTO_INCREMENT,
  `id_cliente` bigint DEFAULT NULL,
  `id_producto` bigint DEFAULT NULL,
  `fecha_venta` date DEFAULT NULL,
  `cantidad` bigint DEFAULT NULL,
  PRIMARY KEY (`id_venta`),
  KEY `fk_id_cliente` (`id_cliente`),
  KEY `fk_id_producto` (`id_producto`),
  CONSTRAINT `fk_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  CONSTRAINT `fk_id_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

/*Data for the table `ventas` */

insert  into `ventas`(`id_venta`,`id_cliente`,`id_producto`,`fecha_venta`,`cantidad`) values 
(1,1,1,'2023-05-01',2),
(2,1,3,'2023-05-15',1),
(3,2,2,'2023-06-05',1),
(4,3,4,'2023-06-20',3),
(5,3,1,'2023-06-25',1),
(6,4,5,'2023-07-10',4),
(7,5,2,'2023-07-15',2),
(8,5,1,'2023-07-20',1);

/*Table structure for table `vw_resumen_clientes` */

DROP TABLE IF EXISTS `vw_resumen_clientes`;

/*!50001 DROP VIEW IF EXISTS `vw_resumen_clientes` */;
/*!50001 DROP TABLE IF EXISTS `vw_resumen_clientes` */;

/*!50001 CREATE TABLE  `vw_resumen_clientes`(
 `id_cliente` bigint ,
 `cliente` varchar(50) ,
 `ciudad` varchar(50) ,
 `total_compras` double ,
 `ultima_fecha_compra` date 
)*/;

/*View structure for view vw_resumen_clientes */

/*!50001 DROP TABLE IF EXISTS `vw_resumen_clientes` */;
/*!50001 DROP VIEW IF EXISTS `vw_resumen_clientes` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_resumen_clientes` AS select `c`.`id_cliente` AS `id_cliente`,`c`.`nombre` AS `cliente`,`c`.`ciudad` AS `ciudad`,sum((`v`.`cantidad` * `p`.`precio`)) AS `total_compras`,max(`v`.`fecha_venta`) AS `ultima_fecha_compra` from ((`clientes` `c` left join `ventas` `v` on((`c`.`id_cliente` = `v`.`id_cliente`))) left join `productos` `p` on((`v`.`id_producto` = `p`.`id_producto`))) group by `c`.`id_cliente`,`c`.`nombre`,`c`.`ciudad` */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
