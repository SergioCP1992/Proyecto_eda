
-- vistas.sql
CREATE VIEW vw_ingresos_mensuales AS
SELECT DATE(strftime('%Y-%m-01', fecha_pedido)) AS mes,
       SUM(total) AS ingresos
FROM pedidos
GROUP BY mes;

-- indices.sql
CREATE INDEX idx_pedidos_cliente ON pedidos (cliente_id);
CREATE INDEX idx_pedidos_producto ON pedidos (producto_id);
CREATE INDEX idx_pedidos_fecha ON pedidos (fecha_pedido);

-- triggers.sql (ejemplo: recalcular total al insertar/actualizar)
CREATE TRIGGER trg_total_pedido
AFTER INSERT ON pedidos
BEGIN
  UPDATE pedidos
  SET total = NEW.cantidad * NEW.precio_unitario * (1 - NEW.descuento)
  WHERE pedido_id = NEW.pedido_id;
END;
