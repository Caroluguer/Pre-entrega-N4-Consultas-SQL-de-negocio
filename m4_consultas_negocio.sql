-- Motor utilizado: MySQL
-- Base de datos: Ventas_Tech_DB

USE Ventas_Tech_DB;

-- PRE-ENTREGA 4: CONSULTAS SQL DE NEGOCIO


-- Consulta 1 — Resumen ejecutivo mensual

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(id_venta) AS cantidad_pedidos,
    CAST(AVG(cantidad * precio_unitario) AS DECIMAL(10,2)) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;


-- Consulta 2 — Ranking de productos

SELECT
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC
LIMIT 5;


-- Consulta 3 — Clientes recurrentes 

SELECT
    id_cliente,
    COUNT(id_venta) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
WHERE id_cliente IS NOT NULL
GROUP BY id_cliente
HAVING COUNT(id_venta) > 1
ORDER BY cantidad_pedidos DESC, total_gastado DESC;

-- Consulta 4 — Productos por encima/por debajo del promedio

WITH ventas_productos AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS facturacion
    FROM ventas
    GROUP BY id_producto
)

SELECT
    id_producto,
    facturacion,
    CASE
        WHEN facturacion > (
            SELECT AVG(facturacion)
            FROM ventas_productos
        )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS evaluacion_promedio
FROM ventas_productos
ORDER BY facturacion DESC;

-- BLOQUE DE CIERRE: 3 HALLAZGOS DE NEGOCIO

-- Hallazgo 1: El pruducto 1 (laptop pro 15) genero 3.600, que representa el %55,9 de la facturacion.
--es el producto con el mayor aporte economico.

-- Hallazgo 2: El producto 2 (Mouse Inalambrico) registro la mayor cantidad de unidades vendidas,
-- pero genero solamente $364 de facturacion.

-- 3. Los cinco clientes realizaron dos compras cada uno 
-- El cliente 1 fue quien registro el mayor gasto acumulado.
