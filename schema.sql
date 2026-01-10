
-- Crear esquema básico
CREATE TABLE clientes (
  cliente_id INTEGER PRIMARY KEY,
  nombre TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  fecha_registro DATE NOT NULL
);

CREATE TABLE productos (
  producto_id INTEGER PRIMARY KEY,
  nombre TEXT NOT NULL,
  categoria TEXT NOT NULL,
  precio NUMERIC NOT NULL CHECK (precio >= 0)
);

CREATE TABLE pedidos (
  pedido_id INTEGER PRIMARY KEY,
  cliente_id INTEGER NOT NULL,
  producto_id INTEGER NOT NULL,
  cantidad INTEGER NOT NULL CHECK (cantidad > 0),
  precio_unitario NUMERIC NOT NULL CHECK (precio_unitario >= 0),
  descuento NUMERIC NOT NULL DEFAULT 0 CHECK (descuento BETWEEN 0 AND 0.3),
  fecha_pedido DATE NOT NULL,
  total NUMERIC NOT NULL CHECK (total >= 0),
  FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id),
  FOREIGN KEY (producto_id) REFERENCES productos(producto_id)
);
