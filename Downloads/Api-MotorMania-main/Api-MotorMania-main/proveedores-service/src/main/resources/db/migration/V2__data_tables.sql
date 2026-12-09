INSERT INTO proveedores (nombre_comercial, correo, telefono, estado) VALUES
                                                                         ('Lubricantes y Filtros Express', 'ventas@lubricantesexpress.cl', '+56912345678', 'ACTIVO'),
                                                                         ('Neumáticos del Sur', 'contacto@neumaticosdelsur.cl', '+56923456789', 'ACTIVO'),
                                                                         ('Repuestos Originales Chile', 'pedidos@repuestosoriginales.cl', '+56934567890', 'ACTIVO'),
                                                                         ('Accesorios 4x4 Off-Road', 'info@accesorios4x4.cl', '+56945678901', 'ACTIVO'),
                                                                         ('Baterías y Eléctricos Auto', 'ventas@bateriasauto.cl', '+56956789012', 'ACTIVO'),
                                                                         ('Frenos y Suspensión Pro', 'soporte@frenospro.cl', '+56967890123', 'ACTIVO'),
                                                                         ('Distribuidora de Autopartes Global', 'compras@autopartesglobal.cl', '+56978901234', 'ACTIVO'),
                                                                         ('Iluminación y Ópticas LedCar', 'contacto@ledcar.cl', '+56989012345', 'INACTIVO'),
                                                                         ('Kits de Distribución y Motor', 'ventas@kitsmotor.cl', '+56990123456', 'ACTIVO'),
                                                                         ('Detailing y Cuidado Automotriz', 'pedidos@detailingauto.cl', '+56901234567', 'ACTIVO');

-- 1. Lubricantes y Filtros Express (Proveedor ID: 1)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1600861194942-f883de0dfe96?w=500', 'Aceite Sintético 5W-30 (4L)', 'Lubricantes', 35000, 1),
                                                                         ('https://images.unsplash.com/photo-1620987278429-ab178d6eb547?w=500', 'Filtro de Aceite Premium', 'Filtros', 8500, 1),
                                                                         ('https://images.unsplash.com/photo-1600861194942-f883de0dfe96?w=500', 'Aceite Mineral 20W-50 (4L)', 'Lubricantes', 22000, 1),
                                                                         ('https://images.unsplash.com/photo-1620987278429-ab178d6eb547?w=500', 'Filtro de Aire Deportivo', 'Filtros', 12000, 1),
                                                                         ('https://images.unsplash.com/photo-1620987278429-ab178d6eb547?w=500', 'Filtro de Combustible', 'Filtros', 9500, 1);

-- 2. Neumáticos del Sur (Proveedor ID: 2)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1578844251758-2f71da64c96f?w=500', 'Neumático A/T 265/65 R17', 'Neumáticos', 125000, 2),
                                                                         ('https://images.unsplash.com/photo-1578844251758-2f71da64c96f?w=500', 'Neumático H/T 215/55 R16', 'Neumáticos', 85000, 2),
                                                                         ('https://images.unsplash.com/photo-1578844251758-2f71da64c96f?w=500', 'Neumático Deportivo 225/45 R17', 'Neumáticos', 110000, 2),
                                                                         ('https://images.unsplash.com/photo-1578844251758-2f71da64c96f?w=500', 'Neumático para Camioneta 185/60 R15', 'Neumáticos', 65000, 2);

-- 3. Repuestos Originales Chile (Proveedor ID: 3)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Bomba de Agua Original', 'Motor', 45000, 3),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Correa de Distribución', 'Motor', 32000, 3),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Bujía de Encendido Iridium', 'Motor', 12000, 3),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Empaquetadura de Culata', 'Motor', 28000, 3),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Termostato de Motor', 'Motor', 15000, 3);

-- 4. Accesorios 4x4 Off-Road (Proveedor ID: 4)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=500', 'Barra LED 22 Pulgadas 120W', 'Iluminación', 45000, 4),
                                                                         ('https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=500', 'Snorkel de Aire para 4x4', 'Accesorios', 85000, 4),
                                                                         ('https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=500', 'Parrilla Portaequipajes Techos', 'Accesorios', 120000, 4),
                                                                         ('https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=500', 'Cubrepolvo de Nylon 4x4', 'Accesorios', 35000, 4);

-- 5. Baterías y Eléctricos Auto (Proveedor ID: 5)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1619642751034-765dfdf7c58e?w=500', 'Batería 12V 75Ah Libre Mantenimiento', 'Eléctrico', 85000, 5),
                                                                         ('https://images.unsplash.com/photo-1619642751034-765dfdf7c58e?w=500', 'Alternador Remanufacturado', 'Eléctrico', 115000, 5),
                                                                         ('https://images.unsplash.com/photo-1619642751034-765dfdf7c58e?w=500', 'Motor de Partida', 'Eléctrico', 95000, 5),
                                                                         ('https://images.unsplash.com/photo-1619642751034-765dfdf7c58e?w=500', 'Fusibles Automotrices (Set)', 'Eléctrico', 5000, 5);

-- 6. Frenos y Suspensión Pro (Proveedor ID: 6)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Pastillas de Freno Cerámicas (Juego)', 'Frenos', 35000, 6),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Disco de Freno Ventilado', 'Frenos', 42000, 6),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Amortiguador Delantero Gas', 'Suspensión', 65000, 6),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Rótula de Suspensión', 'Suspensión', 18000, 6),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Líquido de Frenos DOT 4', 'Frenos', 7500, 6);

-- 7. Distribuidora de Autopartes Global (Proveedor ID: 7)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Espejo Retrovisor Eléctrico', 'Carrocería', 45000, 7),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Manilla de Puerta Exterior', 'Carrocería', 18000, 7),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Parachoques Delantero Universal', 'Carrocería', 85000, 7),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Plumillas Limpiaparabrisas (Par)', 'Accesorios', 12000, 7);

-- 8. Iluminación y Ópticas LedCar (Proveedor ID: 8)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=500', 'Faro Principal LED Proyector', 'Iluminación', 95000, 8),
                                                                         ('https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=500', 'Foco H4 LED 6000K', 'Iluminación', 25000, 8),
                                                                         ('https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=500', 'Neplín Trasero LED', 'Iluminación', 35000, 8),
                                                                         ('https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=500', 'Tira LED Interior Ambiental', 'Iluminación', 15000, 8);

-- 9. Kits de Distribución y Motor (Proveedor ID: 9)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Kit de Distribución Completo', 'Motor', 85000, 9),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Bomba de Aceite', 'Motor', 55000, 9),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Junta Homocinética', 'Transmisión', 38000, 9),
                                                                         ('https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=500', 'Tensor de Correa', 'Motor', 22000, 9);

-- 10. Detailing y Cuidado Automotriz (Proveedor ID: 10)
INSERT INTO productos (img, nombre, categoria, precio, id_proveedor) VALUES
                                                                         ('https://images.unsplash.com/photo-1601362840469-51e4d8d58785?w=500', 'Cera Líquida Abrillantadora', 'Cuidado', 15000, 10),
                                                                         ('https://images.unsplash.com/photo-1601362840469-51e4d8d58785?w=500', 'Shampoo Automotriz pH Neutro (1L)', 'Cuidado', 9000, 10),
                                                                         ('https://images.unsplash.com/photo-1601362840469-51e4d8d58785?w=500', 'Limpiador de Tapiz y Alfombra', 'Cuidado', 12000, 10),
                                                                         ('https://images.unsplash.com/photo-1601362840469-51e4d8d58785?w=500', 'Kit de Microfibras (5 un)', 'Cuidado', 8000, 10),
                                                                         ('https://images.unsplash.com/photo-1601362840469-51e4d8d58785?w=500', 'Aromatizante Premium', 'Cuidado', 5000, 10);