CREATE DATABASE IF NOT EXISTS karting CHARACTER SET utf8mb4;
USE karting;

CREATE TABLE IF NOT EXISTS usuarios (
    dni VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

-- Lap times. The app only reads this table.
CREATE TABLE IF NOT EXISTS tiempos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(20) NOT NULL,
    tiempo VARCHAR(20) NOT NULL,
    FOREIGN KEY (dni) REFERENCES usuarios (dni)
);

CREATE TABLE IF NOT EXISTS foto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    path VARCHAR(255) NOT NULL,
    dni VARCHAR(20),
    FOREIGN KEY (dni) REFERENCES usuarios (dni)
);
