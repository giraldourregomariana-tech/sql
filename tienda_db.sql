-- =========================================================
-- SCRIPT COMPLETO: tienda_db
-- Compatible con MySQL 8+
-- =========================================================

-- Limpieza opcional
DROP DATABASE IF EXISTS tienda_db;
CREATE DATABASE tienda_db;
USE tienda_db;

-- =========================================================
-- PARTE 1: CREAR TABLAS
-- =========================================================

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    ciudad VARCHAR(100),
    fecha_registro DATE NOT NULL
);

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(120) NOT NULL,
    categoria VARCHAR(80) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    fecha_ingreso DATE NOT NULL
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    fecha_pedido DATE NOT NULL,
    estado VARCHAR(50) NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_pedidos_clientes
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_pedidos_productos
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- =========================================================
-- PARTE 2: INSERTAR 20 REGISTROS EN CADA TABLA
-- =========================================================

INSERT INTO clientes (nombre, apellido, correo, telefono, ciudad, fecha_registro) VALUES
('Ana', 'Gomez', 'ana.gomez@mail.com', '3001111111', 'Bogota', '2023-01-15'),
('Luis', 'Martinez', 'luis.martinez@mail.com', '3001111112', 'Medellin', '2023-02-10'),
('Carla', 'Rodriguez', 'carla.rodriguez@mail.com', '3001111113', 'Cali', '2023-03-05'),
('Jorge', 'Lopez', 'jorge.lopez@mail.com', '3001111114', 'Barranquilla', '2023-03-18'),
('Sofia', 'Hernandez', 'sofia.hernandez@mail.com', '3001111115', 'Cartagena', '2023-04-01'),
('Miguel', 'Torres', 'miguel.torres@mail.com', '3001111116', 'Bucaramanga', '2023-04-12'),
('Valeria', 'Ramirez', 'valeria.ramirez@mail.com', '3001111117', 'Pereira', '2023-04-20'),
('Andres', 'Diaz', 'andres.diaz@mail.com', '3001111118', 'Manizales', '2023-05-03'),
('Laura', 'Castro', 'laura.castro@mail.com', '3001111119', 'Bogota', '2023-05-15'),
('Daniel', 'Morales', 'daniel.morales@mail.com', '3001111120', 'Cucuta', '2023-06-02'),
('Paula', 'Vargas', 'paula.vargas@mail.com', '3001111121', 'Santa Marta', '2023-06-10'),
('Ricardo', 'Ortega', 'ricardo.ortega@mail.com', '3001111122', 'Villavicencio', '2023-06-25'),
('Natalia', 'Mendoza', 'natalia.mendoza@mail.com', '3001111123', 'Tunja', '2023-07-01'),
('Camilo', 'Rojas', 'camilo.rojas@mail.com', '3001111124', 'Neiva', '2023-07-14'),
('Mariana', 'Silva', 'mariana.silva@mail.com', '3001111125', 'Armenia', '2023-07-25'),
('Felipe', 'Navarro', 'felipe.navarro@mail.com', '3001111126', 'Ibague', '2023-08-08'),
('Juliana', 'Pardo', 'juliana.pardo@mail.com', '3001111127', 'Monteria', '2023-08-21'),
('Sebastian', 'Mejia', 'sebastian.mejia@mail.com', '3001111128', 'Sincelejo', '2023-09-03'),
('Daniela', 'Suarez', 'daniela.suarez@mail.com', '3001111129', 'Pasto', '2023-09-17'),
('Oscar', 'Reyes', 'oscar.reyes@mail.com', '3001111130', 'Popayan', '2023-10-01');

INSERT INTO productos (nombre_producto, categoria, precio, stock, fecha_ingreso) VALUES
('Laptop Lenovo', 'Tecnologia', 2500.00, 10, '2023-01-05'),
('Mouse Logitech', 'Tecnologia', 80.00, 50, '2023-01-08'),
('Teclado Mecanico', 'Tecnologia', 180.00, 30, '2023-01-20'),
('Monitor Samsung 24', 'Tecnologia', 900.00, 15, '2023-02-01'),
('Silla Oficina', 'Muebles', 650.00, 8, '2023-02-15'),
('Escritorio Basic', 'Muebles', 700.00, 0, '2023-02-18'),
('Impresora HP', 'Tecnologia', 550.00, 12, '2023-03-03'),
('Auriculares Sony', 'Tecnologia', 220.00, 25, '2023-03-12'),
('USB 64GB', 'Accesorios', 45.00, 100, '2023-03-25'),
('Webcam HD', 'Tecnologia', 150.00, 20, '2023-04-05'),
('Tablet Samsung', 'Tecnologia', 1200.00, 9, '2023-04-15'),
('Router TP-Link', 'Tecnologia', 230.00, 18, '2023-05-01'),
('Disco SSD 1TB', 'Tecnologia', 350.00, 16, '2023-05-10'),
('Celular Xiaomi', 'Tecnologia', 1400.00, 14, '2023-05-25'),
('Cargador USB-C', 'Accesorios', 60.00, 40, '2023-06-08'),
('Lampara LED', 'Hogar', 95.00, 22, '2023-06-17'),
('Mochila Ejecutiva', 'Accesorios', 170.00, 11, '2023-07-04'),
('Parlante JBL', 'Audio', 300.00, 13, '2023-07-19'),
('Camara Web Pro', 'Tecnologia', 280.00, 0, '2023-08-01'),
('Base Refrigerante', 'Accesorios', 110.00, 19, '2023-08-11');

INSERT INTO pedidos (id_cliente, id_producto, cantidad, fecha_pedido, estado, total) VALUES
(1, 1, 1, '2023-09-01', 'Entregado', 2500.00),
(2, 2, 2, '2023-09-02', 'Entregado', 160.00),
(3, 4, 1, '2023-09-03', 'Pendiente', 900.00),
(4, 5, 1, '2022-12-15', 'Entregado', 650.00),
(6, 7, 1, '2023-09-05', 'Entregado', 550.00),
(7, 8, 2, '2023-09-06', 'Enviado', 440.00),
(8, 9, 3, '2022-11-20', 'Entregado', 135.00),
(9, 10, 1, '2023-09-08', 'Pendiente', 150.00),
(10, 11, 1, '2023-09-09', 'Entregado', 1200.00),
(11, 12, 2, '2023-09-10', 'Entregado', 460.00),
(12, 13, 1, '2023-09-11', 'Enviado', 350.00),
(13, 14, 1, '2023-09-12', 'Entregado', 1400.00),
(14, 15, 2, '2023-09-13', 'Entregado', 120.00),
(15, 16, 1, '2022-10-01', 'Entregado', 95.00),
(16, 17, 1, '2023-09-15', 'Pendiente', 170.00),
(17, 18, 1, '2023-09-16', 'Entregado', 300.00),
(18, 20, 2, '2023-09-17', 'Enviado', 220.00),
(19, 1, 1, '2023-09-18', 'Entregado', 2500.00),
(20, 3, 1, '2023-09-19', 'Entregado', 180.00),
(1, 2, 1, '2023-09-20', 'Entregado', 80.00);

-- =========================================================
-- PARTE 3: ELIMINAR DATOS
-- 1. Eliminar un cliente específico (id_cliente = 5)
-- 2. Eliminar productos sin stock
-- 3. Eliminar pedidos antiguos (antes de 2023-01-01)
-- =========================================================

DELETE FROM clientes WHERE id_cliente = 5;
DELETE FROM productos WHERE stock = 0;
DELETE FROM pedidos WHERE fecha_pedido < '2023-01-01';

-- =========================================================
-- PARTE 4: ACTUALIZAR DATOS
-- 1. Actualizar correo de un cliente
-- 2. Actualizar precios (+10%) en categoria Accesorios
-- 3. Actualizar ciudad de un cliente
-- =========================================================

UPDATE clientes
SET correo = 'ana.gomez.actualizado@mail.com'
WHERE id_cliente = 1;

UPDATE productos
SET precio = precio * 1.10
WHERE categoria = 'Accesorios';

UPDATE clientes
SET ciudad = 'Medellin'
WHERE id_cliente = 3;

-- =========================================================
-- PARTE 5: CONSULTAS SELECT Y JOIN
-- =========================================================

-- Ver todos los clientes
SELECT * FROM clientes;

-- Ver productos con precio mayor a 200
SELECT *
FROM productos
WHERE precio > 200
ORDER BY precio DESC;

-- Ver pedidos ordenados por fecha
SELECT *
FROM pedidos
ORDER BY fecha_pedido DESC;

-- JOIN: pedidos con nombre del cliente y producto
SELECT 
    p.id_pedido,
    c.nombre,
    c.apellido,
    pr.nombre_producto,
    p.cantidad,
    p.fecha_pedido,
    p.estado,
    p.total
FROM pedidos p
INNER JOIN clientes c ON p.id_cliente = c.id_cliente
INNER JOIN productos pr ON p.id_producto = pr.id_producto
ORDER BY p.id_pedido;

-- JOIN: total comprado por cliente
SELECT 
    c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    SUM(p.total) AS total_comprado
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY total_comprado DESC;

-- =========================================================
-- PARTE 6: INSERTAR 15 REGISTROS ADICIONALES
-- =========================================================

INSERT INTO clientes (nombre, apellido, correo, telefono, ciudad, fecha_registro) VALUES
('Patricia', 'Acosta', 'patricia.acosta@mail.com', '3001111131', 'Bogota', '2023-10-05'),
('Hector', 'Fuentes', 'hector.fuentes@mail.com', '3001111132', 'Cali', '2023-10-06'),
('Sara', 'Quintero', 'sara.quintero@mail.com', '3001111133', 'Medellin', '2023-10-07'),
('Ivan', 'Benitez', 'ivan.benitez@mail.com', '3001111134', 'Pereira', '2023-10-08'),
('Claudia', 'Espinosa', 'claudia.espinosa@mail.com', '3001111135', 'Cartagena', '2023-10-09'),
('Tomas', 'Beltran', 'tomas.beltran@mail.com', '3001111136', 'Bucaramanga', '2023-10-10'),
('Monica', 'Peña', 'monica.pena@mail.com', '3001111137', 'Tunja', '2023-10-11'),
('Diego', 'Salazar', 'diego.salazar@mail.com', '3001111138', 'Neiva', '2023-10-12'),
('Adriana', 'Cortes', 'adriana.cortes@mail.com', '3001111139', 'Pasto', '2023-10-13'),
('Mauricio', 'León', 'mauricio.leon@mail.com', '3001111140', 'Armenia', '2023-10-14'),
('Tatiana', 'Rincon', 'tatiana.rincon@mail.com', '3001111141', 'Ibague', '2023-10-15'),
('Nicolas', 'Galindo', 'nicolas.galindo@mail.com', '3001111142', 'Santa Marta', '2023-10-16'),
('Liliana', 'Prieto', 'liliana.prieto@mail.com', '3001111143', 'Monteria', '2023-10-17'),
('Cristian', 'Aguilar', 'cristian.aguilar@mail.com', '3001111144', 'Villavicencio', '2023-10-18'),
('Lorena', 'Campos', 'lorena.campos@mail.com', '3001111145', 'Manizales', '2023-10-19');

INSERT INTO productos (nombre_producto, categoria, precio, stock, fecha_ingreso) VALUES
('Smartwatch Huawei', 'Tecnologia', 650.00, 17, '2023-10-05'),
('Power Bank 20000mAh', 'Accesorios', 140.00, 35, '2023-10-06'),
('Microfono USB', 'Audio', 210.00, 12, '2023-10-07'),
('Proyector Epson', 'Tecnologia', 1850.00, 6, '2023-10-08'),
('Hub USB 4 Puertos', 'Accesorios', 75.00, 28, '2023-10-09'),
('Mouse Pad XL', 'Accesorios', 55.00, 45, '2023-10-10'),
('Silla Gamer', 'Muebles', 980.00, 7, '2023-10-11'),
('Laptop HP', 'Tecnologia', 2700.00, 9, '2023-10-12'),
('Monitor LG 27', 'Tecnologia', 1100.00, 10, '2023-10-13'),
('SSD 512GB', 'Tecnologia', 240.00, 21, '2023-10-14'),
('Cable HDMI', 'Accesorios', 35.00, 60, '2023-10-15'),
('Soporte Laptop', 'Accesorios', 95.00, 18, '2023-10-16'),
('Camara de Seguridad', 'Hogar', 320.00, 14, '2023-10-17'),
('Alexa Echo Dot', 'Hogar', 260.00, 16, '2023-10-18'),
('Teclado Inalambrico', 'Tecnologia', 190.00, 23, '2023-10-19');

INSERT INTO pedidos (id_cliente, id_producto, cantidad, fecha_pedido, estado, total) VALUES
(2, 21, 1, '2023-10-20', 'Entregado', 650.00),
(3, 22, 2, '2023-10-21', 'Entregado', 280.00),
(4, 23, 1, '2023-10-22', 'Pendiente', 210.00),
(6, 24, 1, '2023-10-23', 'Entregado', 1850.00),
(7, 25, 3, '2023-10-24', 'Enviado', 225.00),
(8, 26, 2, '2023-10-25', 'Entregado', 110.00),
(9, 27, 1, '2023-10-26', 'Pendiente', 980.00),
(10, 28, 1, '2023-10-27', 'Entregado', 2700.00),
(11, 29, 1, '2023-10-28', 'Entregado', 1100.00),
(12, 30, 2, '2023-10-29', 'Enviado', 480.00),
(21, 31, 4, '2023-10-30', 'Entregado', 140.00),
(22, 32, 1, '2023-10-31', 'Entregado', 95.00),
(23, 33, 1, '2023-11-01', 'Pendiente', 320.00),
(24, 34, 2, '2023-11-02', 'Entregado', 520.00),
(25, 35, 1, '2023-11-03', 'Entregado', 190.00);

-- =========================================================
-- RETO FINAL
-- =========================================================

-- 1. Cliente con más pedidos
SELECT 
    c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    COUNT(p.id_pedido) AS total_pedidos
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY total_pedidos DESC
LIMIT 1;

-- 2. Producto más vendido (por cantidad total)
SELECT 
    pr.id_producto,
    pr.nombre_producto,
    SUM(p.cantidad) AS cantidad_vendida
FROM productos pr
INNER JOIN pedidos p ON pr.id_producto = p.id_producto
GROUP BY pr.id_producto, pr.nombre_producto
ORDER BY cantidad_vendida DESC, pr.nombre_producto ASC
LIMIT 1;

-- 3. Total de ventas
SELECT SUM(total) AS total_ventas
FROM pedidos;

-- 4. Promedio de precios
SELECT AVG(precio) AS promedio_precios
FROM productos;

-- =========================================================
-- CONSULTAS EXTRA ÚTILES (OPCIONAL)
-- =========================================================

-- Cantidad de productos por categoria
SELECT categoria, COUNT(*) AS cantidad_productos
FROM productos
GROUP BY categoria
ORDER BY cantidad_productos DESC;

-- Pedidos pendientes
SELECT *
FROM pedidos
WHERE estado = 'Pendiente';

