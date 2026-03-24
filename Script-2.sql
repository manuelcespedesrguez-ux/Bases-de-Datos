USE almacen;

CREATE TABLE proveedores (
	id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(20) NOT NULL,
	ciudad VARCHAR(20),
	telefono VARCHAR(15),
	email VARCHAR(40),
	fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP()
);

INSERT INTO proveedores (nombre, ciudad, telefono, email, fecha_registro) 
VALUES 
('Zara', 'Ourense', '+34 699514596', 'zara@zara.com', DEFAULT),
('Berskha', 'Jaen', '+34 200155409', 'info@berskha.com', DEFAULT);
