-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 25-03-2026 a las 16:48:51
-- Versión del servidor: 10.1.38-MariaDB
-- Versión de PHP: 7.3.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `db_bombonas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bombonas`
--

CREATE TABLE `bombonas` (
  `ID_Bombona` int(10) UNSIGNED NOT NULL,
  `Serial` varchar(50) NOT NULL,
  `Tamano` varchar(20) DEFAULT NULL,
  `Capacidad` decimal(10,2) DEFAULT NULL,
  `Estado_Fisico` enum('Llena','Vacia','Defectuosa') DEFAULT 'Vacia'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comprobante_entrega`
--

CREATE TABLE `comprobante_entrega` (
  `ID_Comprobante` int(10) UNSIGNED NOT NULL,
  `N_Comprobante_Fisico` varchar(50) DEFAULT NULL,
  `Fecha_Comprobante` datetime DEFAULT CURRENT_TIMESTAMP,
  `FK_Pedido` int(10) UNSIGNED NOT NULL,
  `FK_Vehiculo` int(10) UNSIGNED NOT NULL,
  `FK_Chofer` int(10) UNSIGNED NOT NULL,
  `FK_Auxiliar` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `ID_Detalle` int(10) UNSIGNED NOT NULL,
  `FK_Pedido` int(10) UNSIGNED NOT NULL,
  `FK_Bombona` int(10) UNSIGNED NOT NULL,
  `Tipo_Movimiento` enum('Entrega_Llena','Recogida_Vacia') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `encargados`
--

CREATE TABLE `encargados` (
  `ID_Encargado` int(10) UNSIGNED NOT NULL,
  `CI_RIF` varchar(20) NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `Apellido` varchar(100) DEFAULT NULL,
  `Cargo` varchar(50) DEFAULT NULL,
  `Num_Celular` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `ID_Pedido` int(10) UNSIGNED NOT NULL,
  `Num_Pedido_Interno` varchar(50) DEFAULT NULL,
  `Fecha_Ped` datetime DEFAULT CURRENT_TIMESTAMP,
  `Ubicacion_Entrega` text,
  `FK_Usuario` int(10) UNSIGNED NOT NULL,
  `FK_Encargado` int(10) UNSIGNED NOT NULL,
  `FK_Ruta` int(10) UNSIGNED DEFAULT NULL,
  `Estatus_Pedido` enum('Pendiente','Asignado','Entregado','Cancelado') DEFAULT 'Pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal_entrega`
--

CREATE TABLE `personal_entrega` (
  `ID_Personal` int(10) UNSIGNED NOT NULL,
  `CI` varchar(20) NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `Apellido` varchar(100) DEFAULT NULL,
  `Cargo` enum('Chofer','Auxiliar') NOT NULL,
  `Num_Celular` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutas`
--

CREATE TABLE `rutas` (
  `ID_Ruta` int(10) UNSIGNED NOT NULL,
  `Nombre_Ruta` varchar(100) NOT NULL,
  `Zona` varchar(50) DEFAULT NULL,
  `Descripcion_Recorrido` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `ID_Usuario` int(10) UNSIGNED NOT NULL,
  `CI_RIF` varchar(20) NOT NULL,
  `Nombre` varchar(100) NOT NULL,
  `Apellido` varchar(100) NOT NULL,
  `Correo` varchar(150) DEFAULT NULL,
  `Direccion` text NOT NULL,
  `Num_Celular` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `ID_Vehiculo` int(10) UNSIGNED NOT NULL,
  `Placa` varchar(20) NOT NULL,
  `Modelo` varchar(50) DEFAULT NULL,
  `Capacidad_Carga` int(11) DEFAULT NULL,
  `Estatus_Vehiculo` enum('Activo','En Mantenimiento','Inactivo') DEFAULT 'Activo'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `bombonas`
--
ALTER TABLE `bombonas`
  ADD PRIMARY KEY (`ID_Bombona`),
  ADD UNIQUE KEY `Serial` (`Serial`);

--
-- Indices de la tabla `comprobante_entrega`
--
ALTER TABLE `comprobante_entrega`
  ADD PRIMARY KEY (`ID_Comprobante`),
  ADD UNIQUE KEY `FK_Pedido` (`FK_Pedido`),
  ADD KEY `fk_comprobante_vehiculos` (`FK_Vehiculo`),
  ADD KEY `fk_comprobante_chofer` (`FK_Chofer`),
  ADD KEY `fk_comprobante_auxiliar` (`FK_Auxiliar`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`ID_Detalle`),
  ADD KEY `fk_detalle_pedidos` (`FK_Pedido`),
  ADD KEY `fk_detalle_bombonas` (`FK_Bombona`);

--
-- Indices de la tabla `encargados`
--
ALTER TABLE `encargados`
  ADD PRIMARY KEY (`ID_Encargado`),
  ADD UNIQUE KEY `CI_RIF` (`CI_RIF`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`ID_Pedido`),
  ADD UNIQUE KEY `Num_Pedido_Interno` (`Num_Pedido_Interno`),
  ADD KEY `fk_pedidos_usuarios` (`FK_Usuario`),
  ADD KEY `fk_pedidos_encargados` (`FK_Encargado`),
  ADD KEY `fk_pedidos_rutas` (`FK_Ruta`);

--
-- Indices de la tabla `personal_entrega`
--
ALTER TABLE `personal_entrega`
  ADD PRIMARY KEY (`ID_Personal`),
  ADD UNIQUE KEY `CI` (`CI`);

--
-- Indices de la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD PRIMARY KEY (`ID_Ruta`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`ID_Usuario`),
  ADD UNIQUE KEY `CI_RIF` (`CI_RIF`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`ID_Vehiculo`),
  ADD UNIQUE KEY `Placa` (`Placa`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `bombonas`
--
ALTER TABLE `bombonas`
  MODIFY `ID_Bombona` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `comprobante_entrega`
--
ALTER TABLE `comprobante_entrega`
  MODIFY `ID_Comprobante` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `ID_Detalle` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `encargados`
--
ALTER TABLE `encargados`
  MODIFY `ID_Encargado` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `ID_Pedido` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `personal_entrega`
--
ALTER TABLE `personal_entrega`
  MODIFY `ID_Personal` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rutas`
--
ALTER TABLE `rutas`
  MODIFY `ID_Ruta` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `ID_Usuario` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `ID_Vehiculo` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `comprobante_entrega`
--
ALTER TABLE `comprobante_entrega`
  ADD CONSTRAINT `fk_comprobante_auxiliar` FOREIGN KEY (`FK_Auxiliar`) REFERENCES `personal_entrega` (`ID_Personal`),
  ADD CONSTRAINT `fk_comprobante_chofer` FOREIGN KEY (`FK_Chofer`) REFERENCES `personal_entrega` (`ID_Personal`),
  ADD CONSTRAINT `fk_comprobante_pedidos` FOREIGN KEY (`FK_Pedido`) REFERENCES `pedidos` (`ID_Pedido`),
  ADD CONSTRAINT `fk_comprobante_vehiculos` FOREIGN KEY (`FK_Vehiculo`) REFERENCES `vehiculos` (`ID_Vehiculo`);

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `fk_detalle_bombonas` FOREIGN KEY (`FK_Bombona`) REFERENCES `bombonas` (`ID_Bombona`),
  ADD CONSTRAINT `fk_detalle_pedidos` FOREIGN KEY (`FK_Pedido`) REFERENCES `pedidos` (`ID_Pedido`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `fk_pedidos_encargados` FOREIGN KEY (`FK_Encargado`) REFERENCES `encargados` (`ID_Encargado`),
  ADD CONSTRAINT `fk_pedidos_rutas` FOREIGN KEY (`FK_Ruta`) REFERENCES `rutas` (`ID_Ruta`),
  ADD CONSTRAINT `fk_pedidos_usuarios` FOREIGN KEY (`FK_Usuario`) REFERENCES `usuarios` (`ID_Usuario`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
