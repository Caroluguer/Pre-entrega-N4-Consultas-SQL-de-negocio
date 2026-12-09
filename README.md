# Proyecto RetailPro – Consultas SQL de negocio

## Descripción del proyecto
Este proyecto consiste en el análisis de datos comerciales de RetailPro mediante SQL. A partir de una base de datos relacional, se realizan consultas para analizar la facturación, el comportamiento de los clientes y el desempeño de los productos, generando información que facilite la toma de decisiones comerciales.

## Herramientas utilizadas

- MySQL
- GitHub
- SQL

## Estructura de la base de datos

La base de datos `Ventas_Tech_DB` utiliza un modelo relacional compuesto por cuatro tablas vinculadas entre sí:

- **categorias:** identifica y clasifica los productos según su categoría.
- **clientes:** almacena los datos de los clientes que realizan compras.
- **productos:** contiene la información de los productos comercializados y sus precios.
- **ventas:** registra las operaciones, incluyendo el producto vendido, la cantidad, el precio unitario, el cliente y la fecha de venta.

La relación entre estas tablas permite integrar la información y realizar consultas para analizar las ventas desde distintas perspectivas.

## Consultas SQL desarrolladas

Se desarrollaron consultas orientadas al análisis comercial:

1. **Resumen ejecutivo mensual:** calcula la facturación total, cantidad de pedidos y ticket promedio.
2. **Ranking de productos:** identifica los productos con mayor facturación.
3. **Clientes recurrentes:** permite reconocer a los clientes con más compras.
4. **Análisis de productos:** compara la facturación de cada producto con el promedio general.
   
## Resultados principales
El análisis de las ventas correspondientes a marzo de 2024 permitió identificar los siguientes indicadores:

- **Facturación total:** $6.444.
- **Cantidad de pedidos:** 10.
- **Ticket promedio:** $644,40.
- **Producto con mayor facturación:** Laptop Pro 15, con $3.600.
- **Producto con mayor cantidad de unidades vendidas:** Mouse Inalámbrico, con 13 unidades.

Estos resultados permiten observar que el producto de mayor valor económico no necesariamente es el más vendido en cantidad de unidades. 
Esta diferencia aporta información relevante para analizar el comportamiento comercial y definir posibles estrategias de venta.

## Conclusión

Este proyecto permitió aplicar consultas SQL para transformar datos de ventas en información útil para el análisis comercial. 
Los resultados muestran la importancia de utilizar indicadores y rankings para identificar oportunidades y acompañar la toma de decisiones.
