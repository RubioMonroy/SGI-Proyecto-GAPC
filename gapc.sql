-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 24-11-2025 a las 08:11:42
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `gapc`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ahorros`
--

CREATE TABLE `ahorros` (
  `id_ahorro` int(11) NOT NULL,
  `id_socio` int(11) NOT NULL,
  `id_reunion` int(11) NOT NULL,
  `saldo_minimo_inicial` decimal(12,2) DEFAULT 0.00,
  `ahorro` decimal(12,2) DEFAULT 0.00,
  `otras_actividades` decimal(12,2) DEFAULT 0.00,
  `retiros` decimal(12,2) DEFAULT 0.00,
  `saldo_final` decimal(12,2) DEFAULT 0.00,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aportes`
--

CREATE TABLE `aportes` (
  `id_aporte` int(11) NOT NULL,
  `id_socio` int(11) NOT NULL,
  `id_reunion` int(11) NOT NULL,
  `monto` decimal(12,2) NOT NULL,
  `tipo` enum('ahorro','actividad') NOT NULL,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asistencias`
--

CREATE TABLE `asistencias` (
  `id_asistencia` int(11) NOT NULL,
  `id_reunion` int(11) NOT NULL,
  `id_socio` int(11) NOT NULL,
  `estado` enum('asistio','falto') DEFAULT 'asistio',
  `multa_generada` decimal(10,2) DEFAULT 0.00,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `caja`
--

CREATE TABLE `caja` (
  `id_caja` int(11) NOT NULL,
  `id_reunion` int(11) NOT NULL,
  `saldo_apertura` decimal(12,2) DEFAULT 0.00,
  `multas_pagadas` decimal(12,2) DEFAULT 0.00,
  `ahorros` decimal(12,2) DEFAULT 0.00,
  `otras_actividades` decimal(12,2) DEFAULT 0.00,
  `otros_ingresos_grupo` decimal(12,2) DEFAULT 0.00,
  `total_pago_prestamos` decimal(12,2) DEFAULT 0.00,
  `retiro_ahorros` decimal(12,2) DEFAULT 0.00,
  `otros_gastos_grupo` decimal(12,2) DEFAULT 0.00,
  `total_desembolso_prestamos` decimal(12,2) DEFAULT 0.00,
  `saldo_cierre` decimal(12,2) DEFAULT 0.00,
  `firma_presidenta` varchar(200) DEFAULT NULL,
  `firma_secretaria` varchar(200) DEFAULT NULL,
  `firma_tesorera` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ciclos`
--

CREATE TABLE `ciclos` (
  `id_ciclo` int(11) NOT NULL,
  `id_gapc` int(11) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `estado` enum('en curso','cerrado') DEFAULT 'en curso',
  `capital_inicial` decimal(12,2) DEFAULT 0.00,
  `capital_final` decimal(12,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cierre_ciclo`
--

CREATE TABLE `cierre_ciclo` (
  `id_cierre` int(11) NOT NULL,
  `id_ciclo` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `total_ahorro_grupo` decimal(12,2) DEFAULT 0.00,
  `total_fondo_grupo` decimal(12,2) DEFAULT 0.00,
  `sobrante` decimal(12,2) DEFAULT 0.00,
  `firma_presidenta` varchar(200) DEFAULT NULL,
  `firma_secretaria` varchar(200) DEFAULT NULL,
  `firma_tesorera` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cierre_ciclo_socio`
--

CREATE TABLE `cierre_ciclo_socio` (
  `id_cierre_socio` int(11) NOT NULL,
  `id_cierre` int(11) NOT NULL,
  `id_socio` int(11) NOT NULL,
  `saldo_minimo` decimal(12,2) DEFAULT 0.00,
  `saldo_inicial_proximo_ciclo` decimal(12,2) DEFAULT 0.00,
  `aportes_totales` decimal(12,2) DEFAULT 0.00,
  `retiros_totales` decimal(12,2) DEFAULT 0.00,
  `saldo_final_ahorros` decimal(12,2) DEFAULT 0.00,
  `porcion_fondo` decimal(14,8) DEFAULT 0.00000000,
  `porcion_fondo_redondeada` decimal(12,2) DEFAULT 0.00,
  `continua_en_siguiente_ciclo` tinyint(1) DEFAULT 1,
  `retiro` decimal(12,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `departamentos`
--

CREATE TABLE `departamentos` (
  `id_departamento` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `distritos`
--

CREATE TABLE `distritos` (
  `id_distrito` int(11) NOT NULL,
  `id_departamento` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gapc`
--

CREATE TABLE `gapc` (
  `id_gapc` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `id_departamento` int(11) NOT NULL,
  `id_distrito` int(11) NOT NULL,
  `id_municipio` int(11) NOT NULL,
  `fecha_fundacion` date DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `municipios`
--

CREATE TABLE `municipios` (
  `id_municipio` int(11) NOT NULL,
  `id_distrito` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos_prestamo`
--

CREATE TABLE `pagos_prestamo` (
  `id_pago` int(11) NOT NULL,
  `id_prestamo` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `capital` decimal(12,2) DEFAULT 0.00,
  `interes` decimal(12,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestamos`
--

CREATE TABLE `prestamos` (
  `id_prestamo` int(11) NOT NULL,
  `id_socio` int(11) NOT NULL,
  `id_ciclo` int(11) NOT NULL,
  `monto_solicitado` decimal(12,2) NOT NULL,
  `monto_entregado` decimal(12,2) NOT NULL,
  `interes` decimal(5,2) NOT NULL,
  `proposito` varchar(255) DEFAULT NULL,
  `fecha_desembolso` date NOT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `estado` enum('activo','pagado') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reuniones`
--

CREATE TABLE `reuniones` (
  `id_reunion` int(11) NOT NULL,
  `id_ciclo` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `socios`
--

CREATE TABLE `socios` (
  `id_socio` int(11) NOT NULL,
  `id_gapc` int(11) NOT NULL,
  `nombres` varchar(200) NOT NULL,
  `apellidos` varchar(200) NOT NULL,
  `dui` varchar(20) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `direccion` varchar(300) DEFAULT NULL,
  `fecha_ingreso` date DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `ahorros`
--
ALTER TABLE `ahorros`
  ADD PRIMARY KEY (`id_ahorro`),
  ADD KEY `id_socio` (`id_socio`),
  ADD KEY `id_reunion` (`id_reunion`);

--
-- Indices de la tabla `aportes`
--
ALTER TABLE `aportes`
  ADD PRIMARY KEY (`id_aporte`),
  ADD KEY `id_socio` (`id_socio`),
  ADD KEY `id_reunion` (`id_reunion`);

--
-- Indices de la tabla `asistencias`
--
ALTER TABLE `asistencias`
  ADD PRIMARY KEY (`id_asistencia`),
  ADD KEY `id_reunion` (`id_reunion`),
  ADD KEY `id_socio` (`id_socio`);

--
-- Indices de la tabla `caja`
--
ALTER TABLE `caja`
  ADD PRIMARY KEY (`id_caja`),
  ADD KEY `id_reunion` (`id_reunion`);

--
-- Indices de la tabla `ciclos`
--
ALTER TABLE `ciclos`
  ADD PRIMARY KEY (`id_ciclo`),
  ADD KEY `id_gapc` (`id_gapc`);

--
-- Indices de la tabla `cierre_ciclo`
--
ALTER TABLE `cierre_ciclo`
  ADD PRIMARY KEY (`id_cierre`),
  ADD KEY `id_ciclo` (`id_ciclo`);

--
-- Indices de la tabla `cierre_ciclo_socio`
--
ALTER TABLE `cierre_ciclo_socio`
  ADD PRIMARY KEY (`id_cierre_socio`),
  ADD KEY `id_cierre` (`id_cierre`),
  ADD KEY `id_socio` (`id_socio`);

--
-- Indices de la tabla `departamentos`
--
ALTER TABLE `departamentos`
  ADD PRIMARY KEY (`id_departamento`);

--
-- Indices de la tabla `distritos`
--
ALTER TABLE `distritos`
  ADD PRIMARY KEY (`id_distrito`),
  ADD KEY `id_departamento` (`id_departamento`);

--
-- Indices de la tabla `gapc`
--
ALTER TABLE `gapc`
  ADD PRIMARY KEY (`id_gapc`),
  ADD KEY `id_departamento` (`id_departamento`),
  ADD KEY `id_distrito` (`id_distrito`),
  ADD KEY `id_municipio` (`id_municipio`);

--
-- Indices de la tabla `municipios`
--
ALTER TABLE `municipios`
  ADD PRIMARY KEY (`id_municipio`),
  ADD KEY `id_distrito` (`id_distrito`);

--
-- Indices de la tabla `pagos_prestamo`
--
ALTER TABLE `pagos_prestamo`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `id_prestamo` (`id_prestamo`);

--
-- Indices de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD PRIMARY KEY (`id_prestamo`),
  ADD KEY `id_socio` (`id_socio`),
  ADD KEY `id_ciclo` (`id_ciclo`);

--
-- Indices de la tabla `reuniones`
--
ALTER TABLE `reuniones`
  ADD PRIMARY KEY (`id_reunion`),
  ADD KEY `id_ciclo` (`id_ciclo`);

--
-- Indices de la tabla `socios`
--
ALTER TABLE `socios`
  ADD PRIMARY KEY (`id_socio`),
  ADD KEY `id_gapc` (`id_gapc`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `ahorros`
--
ALTER TABLE `ahorros`
  MODIFY `id_ahorro` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `aportes`
--
ALTER TABLE `aportes`
  MODIFY `id_aporte` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `asistencias`
--
ALTER TABLE `asistencias`
  MODIFY `id_asistencia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `caja`
--
ALTER TABLE `caja`
  MODIFY `id_caja` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ciclos`
--
ALTER TABLE `ciclos`
  MODIFY `id_ciclo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cierre_ciclo`
--
ALTER TABLE `cierre_ciclo`
  MODIFY `id_cierre` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cierre_ciclo_socio`
--
ALTER TABLE `cierre_ciclo_socio`
  MODIFY `id_cierre_socio` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `departamentos`
--
ALTER TABLE `departamentos`
  MODIFY `id_departamento` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `distritos`
--
ALTER TABLE `distritos`
  MODIFY `id_distrito` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `gapc`
--
ALTER TABLE `gapc`
  MODIFY `id_gapc` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `municipios`
--
ALTER TABLE `municipios`
  MODIFY `id_municipio` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pagos_prestamo`
--
ALTER TABLE `pagos_prestamo`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  MODIFY `id_prestamo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reuniones`
--
ALTER TABLE `reuniones`
  MODIFY `id_reunion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `socios`
--
ALTER TABLE `socios`
  MODIFY `id_socio` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `ahorros`
--
ALTER TABLE `ahorros`
  ADD CONSTRAINT `ahorros_ibfk_1` FOREIGN KEY (`id_socio`) REFERENCES `socios` (`id_socio`),
  ADD CONSTRAINT `ahorros_ibfk_2` FOREIGN KEY (`id_reunion`) REFERENCES `reuniones` (`id_reunion`);

--
-- Filtros para la tabla `aportes`
--
ALTER TABLE `aportes`
  ADD CONSTRAINT `aportes_ibfk_1` FOREIGN KEY (`id_socio`) REFERENCES `socios` (`id_socio`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `aportes_ibfk_2` FOREIGN KEY (`id_reunion`) REFERENCES `reuniones` (`id_reunion`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `asistencias`
--
ALTER TABLE `asistencias`
  ADD CONSTRAINT `asistencias_ibfk_1` FOREIGN KEY (`id_reunion`) REFERENCES `reuniones` (`id_reunion`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `asistencias_ibfk_2` FOREIGN KEY (`id_socio`) REFERENCES `socios` (`id_socio`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `caja`
--
ALTER TABLE `caja`
  ADD CONSTRAINT `caja_ibfk_1` FOREIGN KEY (`id_reunion`) REFERENCES `reuniones` (`id_reunion`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `ciclos`
--
ALTER TABLE `ciclos`
  ADD CONSTRAINT `ciclos_ibfk_1` FOREIGN KEY (`id_gapc`) REFERENCES `gapc` (`id_gapc`);

--
-- Filtros para la tabla `cierre_ciclo`
--
ALTER TABLE `cierre_ciclo`
  ADD CONSTRAINT `cierre_ciclo_ibfk_1` FOREIGN KEY (`id_ciclo`) REFERENCES `ciclos` (`id_ciclo`);

--
-- Filtros para la tabla `cierre_ciclo_socio`
--
ALTER TABLE `cierre_ciclo_socio`
  ADD CONSTRAINT `cierre_ciclo_socio_ibfk_1` FOREIGN KEY (`id_cierre`) REFERENCES `cierre_ciclo` (`id_cierre`),
  ADD CONSTRAINT `cierre_ciclo_socio_ibfk_2` FOREIGN KEY (`id_socio`) REFERENCES `socios` (`id_socio`);

--
-- Filtros para la tabla `distritos`
--
ALTER TABLE `distritos`
  ADD CONSTRAINT `distritos_ibfk_1` FOREIGN KEY (`id_departamento`) REFERENCES `departamentos` (`id_departamento`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `gapc`
--
ALTER TABLE `gapc`
  ADD CONSTRAINT `gapc_ibfk_1` FOREIGN KEY (`id_departamento`) REFERENCES `departamentos` (`id_departamento`),
  ADD CONSTRAINT `gapc_ibfk_2` FOREIGN KEY (`id_distrito`) REFERENCES `distritos` (`id_distrito`),
  ADD CONSTRAINT `gapc_ibfk_3` FOREIGN KEY (`id_municipio`) REFERENCES `municipios` (`id_municipio`);

--
-- Filtros para la tabla `municipios`
--
ALTER TABLE `municipios`
  ADD CONSTRAINT `municipios_ibfk_1` FOREIGN KEY (`id_distrito`) REFERENCES `distritos` (`id_distrito`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `pagos_prestamo`
--
ALTER TABLE `pagos_prestamo`
  ADD CONSTRAINT `pagos_prestamo_ibfk_1` FOREIGN KEY (`id_prestamo`) REFERENCES `prestamos` (`id_prestamo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD CONSTRAINT `prestamos_ibfk_1` FOREIGN KEY (`id_socio`) REFERENCES `socios` (`id_socio`),
  ADD CONSTRAINT `prestamos_ibfk_2` FOREIGN KEY (`id_ciclo`) REFERENCES `ciclos` (`id_ciclo`);

--
-- Filtros para la tabla `reuniones`
--
ALTER TABLE `reuniones`
  ADD CONSTRAINT `reuniones_ibfk_1` FOREIGN KEY (`id_ciclo`) REFERENCES `ciclos` (`id_ciclo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `socios`
--
ALTER TABLE `socios`
  ADD CONSTRAINT `socios_ibfk_1` FOREIGN KEY (`id_gapc`) REFERENCES `gapc` (`id_gapc`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
