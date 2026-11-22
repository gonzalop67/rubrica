-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 22-11-2026 a las 04:11:22
-- Versión del servidor: 11.4.13-MariaDB-cll-lve
-- Versión de PHP: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `colegion_1`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sw_persona`
--

CREATE TABLE `sw_persona` (
  `id_persona` int(11) NOT NULL,
  `tipo_documento_id` int(11) NOT NULL,
  `nacionalidad_id` int(11) NOT NULL,
  `dni` varchar(20) NOT NULL,
  `titulo` varchar(16) NOT NULL,
  `descripcion_titulo` varchar(96) NOT NULL,
  `primer_apellido` varchar(32) NOT NULL,
  `segundo_apellido` varchar(32) NOT NULL,
  `primer_nombre` varchar(32) NOT NULL,
  `segundo_nombre` varchar(32) NOT NULL,
  `nombre_corto` varchar(45) NOT NULL,
  `nombre_completo` varchar(64) NOT NULL,
  `genero` enum('Femenino','Masculino') NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `telefono` varchar(32) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `sector` varchar(64) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `sw_persona`
--

INSERT INTO `sw_persona` (`id_persona`, `tipo_documento_id`, `nacionalidad_id`, `dni`, `titulo`, `descripcion_titulo`, `primer_apellido`, `segundo_apellido`, `primer_nombre`, `segundo_nombre`, `nombre_corto`, `nombre_completo`, `genero`, `fecha_nacimiento`, `telefono`, `direccion`, `sector`, `deleted_at`) VALUES
(1, 1, 1, '1709290207', 'Ing.', 'Ingeniero en Sistemas Informáticos y de Computación', 'Peñaherrera', 'Escobar', 'Gonzalo', 'Nicolás', 'Ing. Gonzalo Peñaherrera', 'Peñaherrera Escobar Gonzalo Nicolás', 'Masculino', '0000-00-00', '', '', '', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `sw_persona`
--
ALTER TABLE `sw_persona`
  ADD PRIMARY KEY (`id_persona`),
  ADD KEY `tipo_documento_id` (`tipo_documento_id`),
  ADD KEY `nacionalidad_id` (`nacionalidad_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `sw_persona`
--
ALTER TABLE `sw_persona`
  MODIFY `id_persona` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `sw_persona`
--
ALTER TABLE `sw_persona`
  ADD CONSTRAINT `sw_persona_ibfk_1` FOREIGN KEY (`tipo_documento_id`) REFERENCES `sw_tipo_documento` (`id_tipo_documento`),
  ADD CONSTRAINT `sw_persona_ibfk_2` FOREIGN KEY (`nacionalidad_id`) REFERENCES `sw_def_nacionalidad` (`id_def_nacionalidad`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
