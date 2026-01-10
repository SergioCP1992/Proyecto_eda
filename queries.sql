
-- Ingresos por producto
SELECT p.producto_id, p.nombre, SUM(pe.total) AS ingresos
FROM pedidos pe
JOIN productos p ON p.producto_id = pe.producto_id
GROUP BY p.producto_id, p.nombre
ORDER BY ingresos DESC;

-- Top clientes por ingresos
SELECT c.cliente_id, c.nombre, SUM(pe.total) AS ingresos
FROM pedidos pe
JOIN clientes c ON c.cliente_id = pe.cliente_id
GROUP BY c.cliente_id, c.nombre
ORDER BY ingresos DESC
LIMIT 10;

-- Productos sin ventas
SELECT p.producto_id, p.nombre
FROM productos p
LEFT JOIN pedidos pe ON pe.producto_id = p.producto_id
WHERE pe.pedido_id IS NULL;

-- Ticket promedio
SELECT AVG(total) AS ticket_promedio
FROM pedidos;
