CREATE DATABASE IF NOT EXISTS tienda_virtual;
USE tienda_virtual;

CREATE TABLE productos ( 
		id 	INT AUTO_INCREMENT,
        nombre VARCHAR(50) NOT NULL,
        precio DECIMAL(10,2) NOT NULL,
        PRIMARY KEY (id)
);

INSERT INTO productos (nombre,precio) VALUES
	('Teclado mecanico', 120000.00),
    ('Monitor de 24 pulgadas', 560000.00),
    ('Mouse inalambrico', 55000.00),
    ('Audifonos bluetooth', 180000.00),
    ('Portatil gamer', 4500000.00);
    
DELIMITER $$

CREATE PROCEDURE venderProducto(
    IN  p_idProducto INT,
    INOUT p_beneficioTotal DECIMAL(10,2)
)
BEGIN
    DECLARE v_precio DECIMAL(10,2);

    SELECT precio
    INTO v_precio
    FROM productos
    WHERE id = p_idProducto;

    SET p_beneficioTotal = p_beneficioTotal + v_precio;
END $$
DELIMITER  
