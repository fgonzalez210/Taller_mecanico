-- CONSULTAS DE EJEMPLO - Proyecto Taller Mecánico
-- Autor: Fabián González
-- Fecha: 2025-08-13

-- 1. Ver todas las órdenes con nombre del cliente y empleado
SELECT 
    o.id AS id_orden, 
    c.nombre AS cliente, 
    e.nombre AS empleado, 
    o.estado, 
    o.costo
FROM ordenes_trabajo o
JOIN clientes c ON o.id_cliente = c.id
JOIN empleados e ON o.id_empleado = e.id
ORDER BY o.id;

-- 2. Total de clientes por ciudad
SELECT ciudad, COUNT(*) AS total_clientes
FROM clientes
GROUP BY ciudad
ORDER BY total_clientes DESC;

-- 3. Total facturado por empleado
SELECT 
    e.nombre AS empleado, 
    SUM(o.costo) AS total_facturado
FROM empleados e
JOIN ordenes_trabajo o ON e.id = o.id_empleado
GROUP BY e.nombre
ORDER BY total_facturado DESC;

-- 4. Órdenes abiertas
SELECT * 
FROM ordenes_trabajo
WHERE estado = 'Abierta';

-- 5. Clientes que tienen más de 1 orden
SELECT 
    c.nombre AS cliente, 
    COUNT(o.id) AS total_ordenes
FROM clientes c
JOIN ordenes_trabajo o ON c.id = o.id_cliente
GROUP BY c.nombre
HAVING COUNT(o.id) > 1
ORDER BY total_ordenes DESC;

-- 6. Salario promedio de empleados
SELECT AVG(salario) AS salario_promedio
FROM empleados;

-- 7. Empleados con salario mayor al promedio
SELECT *
FROM empleados
WHERE salario > (SELECT AVG(salario) FROM empleados);

-- 8. Cantidad de órdenes por estado
SELECT estado, COUNT(*) AS total
FROM ordenes_trabajo
GROUP BY estado
ORDER BY total DESC;

-- 9. Ganancia total por ciudad de cliente
SELECT 
    c.ciudad, 
    SUM(o.costo) AS total_ganancia
FROM clientes c
JOIN ordenes_trabajo o ON c.id = o.id_cliente
GROUP BY c.ciudad
ORDER BY total_ganancia DESC;

-- 10. Órdenes sin fecha de finalización
SELECT *
FROM ordenes_trabajo
WHERE fecha_fin IS NULL;