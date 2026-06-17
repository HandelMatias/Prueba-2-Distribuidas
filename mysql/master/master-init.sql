CREATE DATABASE IF NOT EXISTS informacion;
USE informacion;

CREATE TABLE IF NOT EXISTS informacion (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(255) NOT NULL,
  correo VARCHAR(255) NOT NULL,
  formacion TEXT,
  experiencia TEXT,
  creado TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO informacion (nombre, correo, formacion, experiencia) VALUES
('Juan Pérez', 'juan@example.com', 'Ingeniería en Sistemas', '3 años de experiencia en desarrollo web');

CREATE USER IF NOT EXISTS 'repl'@'%' IDENTIFIED BY 'replpass';
GRANT REPLICATION SLAVE ON *.* TO 'repl'@'%';
FLUSH PRIVILEGES;
