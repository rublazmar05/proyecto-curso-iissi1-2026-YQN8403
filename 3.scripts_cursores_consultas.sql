-- =============================================================================
-- PROYECTO IISSI-1: Tienda de ropa en línea KUMAFU
-- Script 3: Cursores y listados de consultas (MariaDB)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- BLOQUE 1: Consultas de listado y consultas apoyadas en funciones (Script 2)
-- -----------------------------------------------------------------------------

-- R.F.1: Deuda del cliente (pedidos enviados pero no pagados completamente)
SELECT
    c.id AS clienteId,
    CONCAT(u.nombre, ' ', u.apellido) AS cliente,
    u.email,
    COALESCE(SUM(f_importePorPagar(p.id)), 0) AS deudaPedidosEnviados
FROM Clientes c
JOIN Usuarios u ON c.usuarioId = u.id
LEFT JOIN Pedidos p
    ON p.clienteId = c.id
    AND p.fechaEnvio IS NOT NULL
    AND f_estadoPago(p.id) = 'PENDIENTE'
GROUP BY c.id, u.nombre, u.apellido, u.email
ORDER BY deudaPedidosEnviados DESC;

-- R.F.2: Información del precio total de cada pedido
SELECT
    p.id AS pedidoId,
    p.fechaRealizacion,
    CONCAT(u.nombre, ' ', u.apellido) AS cliente,
    f_precioTotal(p.id) AS precioTotal
FROM Pedidos p
JOIN Clientes c ON p.clienteId = c.id
JOIN Usuarios u ON c.usuarioId = u.id
ORDER BY p.fechaRealizacion DESC;

-- R.F.3: Conocimiento sobre el estado actual de cada pedido
SELECT
    p.id AS pedidoId,
    TRIM(CONCAT(COALESCE(u.nombre, ''), ' ', COALESCE(u.apellido, ''))) AS cliente,
    p.fechaRealizacion,
    p.fechaEnvio,
    p.fechaEntrega,
    f_estadoPedido(p.id) AS estadoPedido
FROM Pedidos p
JOIN Clientes c ON p.clienteId = c.id
JOIN Usuarios u ON c.usuarioId = u.id
ORDER BY p.id ASC;

-- R.F.4: Pagos pendientes de los pedidos (estado de pago e importe pendiente)
SELECT
    p.id AS pedidoId,
    CONCAT(u.nombre, ' ', u.apellido) AS cliente,
    f_precioTotal(p.id) AS precioTotal,
    f_totalPagado(p.id) AS totalPagado,
    f_estadoPago(p.id) AS estadoPago,
    f_importePorPagar(p.id) AS importePendiente
FROM Pedidos p
JOIN Clientes c ON p.clienteId = c.id
JOIN Usuarios u ON c.usuarioId = u.id
ORDER BY importePendiente DESC;

-- R.F.6: Disponibilidad visual de los productos
SELECT
    pr.id AS productoId,
    pr.nombre,
    pr.stock,
    f_disponibilidad(pr.id) AS disponibilidad
FROM Productos pr
ORDER BY pr.stock ASC;

-- R.F.11: Valoración media de los pedidos gestionados por cada empleado
SELECT
    e.id AS empleadoId,
    CONCAT(u.nombre, ' ', u.apellido) AS empleado,
    f_valoracionMedia(e.id) AS valoracionMedia
FROM Empleados e
JOIN Usuarios u ON e.usuarioId = u.id
ORDER BY valoracionMedia DESC;

-- R.F.12: Empleados que trabajan actualmente en locales de Sevilla
SELECT
    TRIM(CONCAT(COALESCE(u.nombre, ''), ' ', COALESCE(u.apellido, ''))) AS empleado,
    e.salario,
    f_valoracionMedia(e.id) AS valoracionMedia,
    l.calle AS localCalle,
    l.tipo AS tipoLocal
FROM Empleados e
JOIN Usuarios u ON e.usuarioId = u.id
JOIN Locales l ON e.localId = l.id
JOIN Ciudades ci ON l.ciudadId = ci.id
WHERE ci.nombre = 'Sevilla'
ORDER BY valoracionMedia DESC;

-- R.F.17: Pedidos devueltos en los últimos 30 días (importe a devolver y descripción)
SELECT
    d.pedidoId,
    d.fechaSolicitud,
    f_totalPagado(d.pedidoId) AS importeADevolver,
    d.descripcion
FROM Devoluciones d
WHERE d.fechaSolicitud >= DATE_SUB(CURRENT_DATE(), INTERVAL 30 DAY)
ORDER BY d.fechaSolicitud DESC;

-- R.F.18: Productos de lujo (> 50 €, o > 40 € si el color principal es Blanco o Negro)
SELECT
    pr.nombre AS producto,
    co.nombre AS colorPrincipal,
    CASE
        WHEN ca.id IS NOT NULL THEN 'CALZADO'
        WHEN pe.id IS NOT NULL THEN 'PRENDA'
        WHEN ac.id IS NOT NULL THEN 'ACCESORIO'
        ELSE 'SIN_CATEGORIA'
    END AS categoria,
    pr.precio
FROM Productos pr
LEFT JOIN Calzados ca ON pr.id = ca.productoId
LEFT JOIN Prendas pe ON pr.id = pe.productoId
LEFT JOIN Accesorios ac ON pr.id = ac.productoId
JOIN Colores co ON pr.colorId = co.id
WHERE ((co.nombre IN ('Blanco', 'Negro') AND pr.precio > 40)
    OR pr.precio > 50)
ORDER BY pr.precio ASC;

-- R.F.19: Empleados de almacén desocupados (sin pedidos en curso)
SELECT
    e.id AS empleadoId,
    TRIM(CONCAT(COALESCE(u.nombre, ''), ' ', COALESCE(u.apellido, ''))) AS empleado,
    l.calle AS almacen,
    ci.nombre AS ciudad
FROM Empleados e
JOIN Usuarios u ON e.usuarioId = u.id
JOIN Locales l ON e.localId = l.id
LEFT JOIN Ciudades ci ON l.ciudadId = ci.id
WHERE l.tipo = 'ALMACÉN'
  AND f_pedidosEnCurso(e.id) = 0
ORDER BY empleado ASC;
