CREATE TABLE clientes (
cliente_id SERIAL PRIMARY KEY,
email VARCHAR (150) UNIQUE NOT NULL
);
---------------------------------------
CREATE TABLE productos (
producto_id SERIAL PRIMARY KEY,
nombre VARCHAR (100) NOT NULL,
categoria VARCHAR (50),
precio DECIMAL(10,2) NOT NULL CHECK (precio > 0),
stock INT NOT NULL CHECK (stock >= 0)
);
---------------------------------------
CREATE TABLE ventas (
ventas_id SERIAL PRIMARY KEY,
cliente_id INT REFERENCES clientes (cliente_id),
producto_id INT REFERENCES productos (producto_id)
);
---------------------------------------
BEGIN;

INSERT INTO clientes (email) VALUES
('luciacraboledda1@gmail.com'),
('lulucrabo@gmail.com'),
('lucrabo@hotmail.com'),
('luciacraboledda@natura.net'),
('lulacraboledda@yahoo.com.ar');

INSERT INTO productos (nombre, categoria, precio, stock) VALUES
('Mouse inalámbrico', 'Computación', 25.00, 30),
('Mouse pad', 'Varios', 10.00, 50),
('Teclado', 'Computación', 55.00, 45),
('Cuaderno rayado', 'Librería', 15.00, 25),
('Escritorio', 'Mobiliario', 80.00, 100);

INSERT INTO ventas (cliente_id, producto_id) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5);

COMMIT;

UPDATE productos
SET precio = precio * 0.80 
WHERE categoria = 'Computación';

INSERT INTO productos (nombre, categoria, precio, stock) VALUES
('item de prueba', 'Varios', 5.00, 1);
DELETE FROM productos
WHERE nombre = 'item de prueba';
