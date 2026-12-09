CREATE DATABASE IF NOT EXISTS `zz_rent` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `zz_rent`;

DROP TABLE IF EXISTS `vehicles`;
CREATE TABLE IF NOT EXISTS `vehicles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vehicle_type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `brand` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `modell` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `year` int NOT NULL,
  `daily_price` int NOT NULL,
  `fuel` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `category` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `available` tinyint(1) NOT NULL DEFAULT '1',
  `vehicle_img` longblob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `vehicles` (`id`, `vehicle_type`, `brand`, `modell`, `year`, `daily_price`, `fuel`, `category`, `available`, `vehicle_img`) VALUES
(1, 'car', 'Toyota', 'Corolla', 2022, 15000, 'Petrol', 'Compact', 1, ''),
(2, 'car', 'BMW', '320i', 2023, 25000, 'Petrol', 'Premium', 1, ''),
(3, 'car', 'Volkswagen', 'Golf', 2021, 13000, 'Petrol', 'Compact', 1, ''),
(4, 'car', 'Tesla', 'Model 3', 2024, 28000, 'Elektric', 'Premium', 1, '');

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(1, 'Kovács Péter', 'peter@email.hu', 'teszt123'),
(2, 'Nagy Anna', 'anna@email.hu', 'teszt456');

DROP TABLE IF EXISTS `rents`;
CREATE TABLE IF NOT EXISTS `rents` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `vehicle_id` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `totalPrice` int NOT NULL,
  `driver_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `vehicle_id` (`vehicle_id`),
  KEY `fk_rents_drivers` (`driver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `rents` (`id`, `user_id`, `vehicle_id`, `start_date`, `end_date`, `totalPrice`, `driver_id`) VALUES
(1, 1, 2, '2026-10-05', '2026-10-08', 75000, NULL),
(2, 2, 1, '2026-10-10', '2026-10-12', 30000, NULL);

DROP TABLE IF EXISTS `drivers`;
CREATE TABLE IF NOT EXISTS `drivers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `phone_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `drivers` (`id`, `name`, `phone_number`) VALUES
(1, 'Nagy János', '06301234567'),
(2, 'Kiss Antal', '06309876543'),
(3, 'Szabó Zsófia', '06301112233'),
(5, 'teszt', '06307654321');


ALTER TABLE `rents`
  ADD CONSTRAINT `fk_rents_drivers` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `rents_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `rents_ibfk_2` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`id`);
COMMIT;