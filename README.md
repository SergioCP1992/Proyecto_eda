# Proyecto

# E-Commerce Data Analytics - SQL Base Project

Este repositorio contiene el diseño, modelado e implementación de una base de datos relacional orientada al análisis de datos de una plataforma de comercio electrónico (E-commerce). El proyecto demuestra habilidades clave en SQL, modelado de datos, integridad referencial y optimización de consultas.

## 🚀 Arquitectura del Proyecto

El proyecto está estructurado de forma modular para garantizar la escalabilidad y el orden en el despliegue del entorno de base de datos:

*   **`schema.sql`**: Define la estructura del modelo entidad-relación (Tablas, Claves Primarias, Claves Foráneas y restricciones de integridad).
*   **`seed.sql`**: Script de población de datos (Data Seeding) con registros de prueba simulando clientes, productos y pedidos con reglas de negocio reales (descuentos, totales y fechas de transacciones).
*   **`queries.sql`**: Conjunto de consultas analíticas diseñadas para extraer métricas clave de negocio (KPIs).
*   **`extras.sql`**: Funciones, vistas o procedimientos almacenados adicionales para la optimización o reportería avanzada.

## 📊 Modelo de Datos (Entidades Principales)

El diseño se basa en un esquema relacional optimizado para rastrear el comportamiento transaccional:
*   **Clientes (`clientes`)**: Registro de usuarios con sus datos de contacto y fecha de alta.
*   **Productos (`productos`)**: Catálogo estructurado por categorías y precios unitarios.
*   **Pedidos (`pedidos`)**: Tabla transaccional central que interconecta clientes y productos, calculando cantidades, descuentos aplicados e ingresos totales por orden.

## 🛠️ Tecnologías Utilizadas

*   **Motor de Base de Datos:** SQL (Compatible con PostgreSQL / MySQL / SQL Server).
*   **Entorno de Desarrollo:** Visual Studio Code / SQL Server Management Studio (SSMS).

## 💻 Instrucciones de Despliegue

Para replicar este entorno localmente, ejecute los scripts en el siguiente orden estricto para asegurar el cumplimiento de las restricciones de clave foránea:

1. Crear la estructura de tablas:
   ```sql
  1. Ejecutar el contenido de schema.sql
   2.  Ejecutar el contenido de seed.sql
   3.  Ejecutar el contenido de queries.sql
 
   JOINS complejos para unificar el comportamiento de compra de los clientes con el catálogo de productos.
    Funciones de agregación (SUM, AVG, COUNT) para determinar ingresos totales y ticket promedio.

Desarrollado por:

