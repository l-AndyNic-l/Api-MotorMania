CREATE TABLE proveedores (
                             id BIGINT AUTO_INCREMENT PRIMARY KEY,
                             nombre_comercial VARCHAR(255) NOT NULL,
                             correo VARCHAR(255),
                             telefono VARCHAR(255),
                             estado VARCHAR(255) NOT NULL
);

CREATE TABLE productos (
                           id BIGINT AUTO_INCREMENT PRIMARY KEY,
                           img VARCHAR(255) NOT NULL,
                           nombre VARCHAR(255) NOT NULL,
                           categoria VARCHAR(255) NOT NULL,
                           precio INT,
                           id_proveedor BIGINT NOT NULL
);