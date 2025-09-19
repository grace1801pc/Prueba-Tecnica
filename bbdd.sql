CREATE TABLE clientes (
    id BIGSERIAL PRIMARY KEY,
    tipo_identificacion VARCHAR(20) NOT NULL,  
    numero_identificacion VARCHAR(13) NOT NULL UNIQUE,
    nombres VARCHAR(50) NOT NULL,
    correo VARCHAR(50),
    celular VARCHAR(10)
);


CREATE TABLE direcciones_cliente (
    id BIGSERIAL PRIMARY KEY,
    provincia VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    matriz BOOLEAN DEFAULT FALSE,
    cliente_id BIGINT NOT NULL,
    CONSTRAINT fk_cliente
        FOREIGN KEY (cliente_id) REFERENCES clientes (id)
        ON DELETE CASCADE
);


INSERT INTO clientes (tipo_identificacion, numero_identificacion, nombres, correo, celular)
VALUES 
('Cédula', '1719690487', 'Juan Moreno', 'juan.perez18@gmail.com', '0991294507'),
('RUC', '1790017345001', 'Comercial Morales', 'moralesc20@gmail.com', '032860572'),
('Cédula', '1802501497', 'Camila Pineda', 'camipineda@gmail.com', '0987654321'),
('Cédula', '050497125', 'Carlos Sánchez', 'carlos.sanchez@outlook.com', '0971122334'),
('RUC', '1790098765001', 'Mundo Tecnologico.', 'mundotec.23@gmail.com', '0324567891');


INSERT INTO direcciones_cliente (provincia, ciudad, direccion, matriz, cliente_id)
VALUES
('Pichincha', 'Quito', 'Av. Amazonas N34-120', TRUE, 1),
('Pichincha', 'Quito', 'Calle 10 de Agosto y Colón', FALSE, 1),

('Guayas', 'Guayaquil', 'Av. 9 de Octubre 1020', TRUE, 2),
('Guayas', 'Durán', 'Km 5 Vía Durán-Tambo', FALSE, 2),

('Azuay', 'Cuenca', 'Av. Solano y Remigio Crespo', TRUE, 3),

('Manabí', 'Manta', 'Av. Malecón 321', TRUE, 4),

('Pichincha', 'Quito', 'Av. Naciones Unidas 1122', TRUE, 5),
('Guayas', 'Guayaquil', 'Av. Las Américas 445', FALSE, 5);



