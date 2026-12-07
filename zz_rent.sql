-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2026. Dec 07. 12:27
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
-- Adatbázis: `zz_rent`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `autok`
--

CREATE TABLE `autok` (
  `id` int(11) NOT NULL,
  `marka` varchar(50) NOT NULL,
  `modell` varchar(50) NOT NULL,
  `evjarat` int(11) NOT NULL,
  `napi_ar` int(11) NOT NULL,
  `uzemanyag` varchar(30) NOT NULL,
  `kategoria` varchar(30) NOT NULL,
  `elerheto` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `autok`
--

INSERT INTO `autok` (`id`, `marka`, `modell`, `evjarat`, `napi_ar`, `uzemanyag`, `kategoria`, `elerheto`) VALUES
(1, 'Toyota', 'Corolla', 2022, 15000, 'Benzin', 'Kompakt', 1),
(2, 'BMW', '320i', 2023, 25000, 'Benzin', 'Prémium', 1),
(3, 'Volkswagen', 'Golf', 2021, 13000, 'Benzin', 'Kompakt', 1),
(4, 'Tesla', 'Model 3', 2024, 28000, 'Elektromos', 'Prémium', 1);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `felhasznalok`
--

CREATE TABLE `felhasznalok` (
  `id` int(11) NOT NULL,
  `nev` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `jelszo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `felhasznalok`
--

INSERT INTO `felhasznalok` (`id`, `nev`, `email`, `jelszo`) VALUES
(1, 'Kovács Péter', 'peter@email.hu', 'teszt123'),
(2, 'Nagy Anna', 'anna@email.hu', 'teszt456');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `foglalasok`
--

CREATE TABLE `foglalasok` (
  `id` int(11) NOT NULL,
  `felhasznalo_id` int(11) NOT NULL,
  `auto_id` int(11) NOT NULL,
  `kezdo_datum` date NOT NULL,
  `befejezo_datum` date NOT NULL,
  `vegosszeg` int(11) NOT NULL,
  `sofor_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `foglalasok`
--

INSERT INTO `foglalasok` (`id`, `felhasznalo_id`, `auto_id`, `kezdo_datum`, `befejezo_datum`, `vegosszeg`, `sofor_id`) VALUES
(1, 1, 2, '2026-10-05', '2026-10-08', 75000, NULL),
(2, 2, 1, '2026-10-10', '2026-10-12', 30000, NULL);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `soforok`
--

CREATE TABLE `soforok` (
  `id` int(11) NOT NULL,
  `nev` varchar(100) NOT NULL,
  `telefonszam` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `soforok`
--

INSERT INTO `soforok` (`id`, `nev`, `telefonszam`) VALUES
(1, 'Nagy János', '06301234567'),
(2, 'Kiss Antal', '06309876543'),
(3, 'Szabó Zsófia', '06301112233'),
(5, 'teszt', '06307654321');

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `autok`
--
ALTER TABLE `autok`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `felhasznalok`
--
ALTER TABLE `felhasznalok`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- A tábla indexei `foglalasok`
--
ALTER TABLE `foglalasok`
  ADD PRIMARY KEY (`id`),
  ADD KEY `felhasznalo_id` (`felhasznalo_id`),
  ADD KEY `auto_id` (`auto_id`),
  ADD KEY `fk_foglalasok_soforok` (`sofor_id`);

--
-- A tábla indexei `soforok`
--
ALTER TABLE `soforok`
  ADD PRIMARY KEY (`id`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `autok`
--
ALTER TABLE `autok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT a táblához `felhasznalok`
--
ALTER TABLE `felhasznalok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT a táblához `foglalasok`
--
ALTER TABLE `foglalasok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT a táblához `soforok`
--
ALTER TABLE `soforok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `foglalasok`
--
ALTER TABLE `foglalasok`
  ADD CONSTRAINT `fk_foglalasok_soforok` FOREIGN KEY (`sofor_id`) REFERENCES `soforok` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `foglalasok_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`id`),
  ADD CONSTRAINT `foglalasok_ibfk_2` FOREIGN KEY (`auto_id`) REFERENCES `autok` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
