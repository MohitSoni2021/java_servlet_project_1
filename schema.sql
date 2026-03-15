CREATE DATABASE IF NOT EXISTS `project_1_java`
DEFAULT CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE `project_1_java`;

CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `marks` int NOT NULL,
  PRIMARY KEY (`id`)
);