-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1:3306
-- Létrehozás ideje: 2026. Dec 10. 10:42
-- Kiszolgáló verziója: 10.4.32-MariaDB
-- PHP verzió: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `gymdb`
--
CREATE DATABASE IF NOT EXISTS `gymdb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `gymdb`;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `lessons`
--

CREATE TABLE `lessons` (
  `Id` char(36) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Trainer` varchar(50) NOT NULL,
  `DurationMinutes` int(11) NOT NULL,
  `Level` int(11) NOT NULL,
  `RegTime` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

--
-- A tábla adatainak kiíratása `lessons`
--

INSERT INTO `lessons` (`Id`, `Name`, `Trainer`, `DurationMinutes`, `Level`, `RegTime`) VALUES
('47b2100e-f467-11f1-b40c-3024a98cfaff', 'Kenu', 'Horváth Gábor', 45, 2, '2026-12-10 07:59:44'),
('47b23bde-f467-11f1-b40c-3024a98cfaff', 'BOX', 'Kiss Laura', 50, 1, '2026-12-10 07:59:44'),
('47b23dd0-f467-11f1-b40c-3024a98cfaff', 'Nyújtás', 'Nagy Eszter', 30, 1, '2026-12-10 07:59:44'),
('47b23e20-f467-11f1-b40c-3024a98cfaff', 'Gerinctorna', 'Kovács Anna', 45, 2, '2026-12-10 07:59:44'),
('47b23e4f-f467-11f1-b40c-3024a98cfaff', 'Súlyzós edzés', 'Tóth Dávid', 60, 3, '2026-12-10 07:59:44'),
('c438fbf2-bcd5-4e0c-9656-8f6458c53761', 'Zumba', 'Kiss Laura', 50, 2, '2026-12-10 08:11:14');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `memberlesson`
--

CREATE TABLE `memberlesson` (
  `MemberId` char(36) NOT NULL,
  `LessonId` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

--
-- A tábla adatainak kiíratása `memberlesson`
--

INSERT INTO `memberlesson` (`MemberId`, `LessonId`) VALUES
('13e0f829-3f8d-5937-b142-d17b1ea036a7', '47b23e20-f467-11f1-b40c-3024a98cfaff'),
('42342b60-476d-5ec3-8853-230fe538914e', '47b23dd0-f467-11f1-b40c-3024a98cfaff'),
('9938d729-8a2c-5fe8-8d01-66d0d5189351', '47b23e4f-f467-11f1-b40c-3024a98cfaff'),
('f1e5de03-0002-5501-95d0-a7e00188fc38', '47b2100e-f467-11f1-b40c-3024a98cfaff'),
('f1e5de03-0002-5501-95d0-a7e00188fc38', '47b23bde-f467-11f1-b40c-3024a98cfaff');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `members`
--

CREATE TABLE `members` (
  `Id` char(36) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Email` varchar(60) NOT NULL,
  `City` varchar(40) NOT NULL,
  `BirthYear` int(11) NOT NULL,
  `RegTime` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

--
-- A tábla adatainak kiíratása `members`
--

INSERT INTO `members` (`Id`, `Name`, `Email`, `City`, `BirthYear`, `RegTime`) VALUES
('074cf39a-fbe6-57d2-b25c-0c42b5eab773', 'Molnár Lilla', 'molnar.lilla@edzo.hu', 'Debrecen', 1994, '2026-10-01 16:43:45'),
('13e0f829-3f8d-5937-b142-d17b1ea036a7', 'Szabó Gergő', 'szabo.gergo@edzo.hu', 'Eger', 1978, '2026-10-08 07:46:13'),
('42342b60-476d-5ec3-8853-230fe538914e', 'Nagy Réka', 'nagy.reka@edzo.hu', 'Debrecen', 1995, '2026-01-06 08:23:30'),
('49aece7e-4543-5b62-b8ef-5f0467456b24', 'Varga Dóra', 'varga.dora@edzo.hu', 'Miskolc', 1981, '2026-09-22 17:13:11'),
('72635986-3dd2-5f26-8b1c-566020cda838', 'Horváth Zsolt', 'horvath.zsolt@edzo.hu', 'Győr', 2002, '2026-01-07 19:13:10'),
('8f846b14-f51b-5a21-bbf4-656c4800cd83', 'Kovács Máté', 'kovacs.mate@edzo.hu', 'Miskolc', 1986, '2026-07-06 09:16:04'),
('9938d729-8a2c-5fe8-8d01-66d0d5189351', 'Tóth Anita', 'toth.anita@edzo.hu', 'Szeged', 1980, '2026-02-05 16:39:28'),
('f1e5de03-0002-5501-95d0-a7e00188fc38', 'Kiss Péter', 'kiss.peter@edzo.hu', 'Miskolc', 1994, '2026-05-24 12:50:44');

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `lessons`
--
ALTER TABLE `lessons`
  ADD PRIMARY KEY (`Id`);

--
-- A tábla indexei `memberlesson`
--
ALTER TABLE `memberlesson`
  ADD PRIMARY KEY (`MemberId`,`LessonId`),
  ADD KEY `LessonId` (`LessonId`);

--
-- A tábla indexei `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`Id`);

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `memberlesson`
--
ALTER TABLE `memberlesson`
  ADD CONSTRAINT `memberlesson_ibfk_1` FOREIGN KEY (`MemberId`) REFERENCES `members` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `memberlesson_ibfk_2` FOREIGN KEY (`LessonId`) REFERENCES `lessons` (`Id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
