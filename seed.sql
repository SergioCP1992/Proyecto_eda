
-- Insertar clientes
INSERT INTO clientes (cliente_id, nombre, email, fecha_registro) VALUES
(1, 'Ana García', 'ana.garcia@mail.com', '2023-02-10'),
(2, 'Luis Rodríguez', 'luis.rodriguez@mail.com', '2023-05-21');

-- Insertar productos
INSERT INTO productos (producto_id, nombre, categoria, precio) VALUES
(1, 'Electrónica 001', 'Electrónica', 1299.99),
(2, 'Hogar 015', 'Hogar', 149.50);

-- Insertar pedidos
INSERT INTO pedidos (pedido_id, cliente_id, producto_id, cantidad, precio_unitario, descuento, fecha_pedido, total) VALUES
(1, 1, 1, 1, 1299.99, 0.10, '2024-07-15', 1169.99),
(2, 2, 2, 3, 149.50, 0.00, '2024-08-02', 448.50);
