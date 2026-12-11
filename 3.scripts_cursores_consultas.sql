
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

-- R.F.5: Ingresos por comercio del último año (pedidos pagados completamente)
SELECT
    l.id AS localId,
    l.calle AS direccion,
    ci.nombre AS ciudad,
    ca.nombre AS comunidadAutonoma,
    COALESCE(SUM(f_precioTotal(p.id)), 0) AS ingresosUltimoAnio
FROM Locales l
LEFT JOIN Ciudades ci ON l.ciudadId = ci.id
LEFT JOIN ComunidadesAutonomas ca ON ci.comunidadAutonomaId = ca.id
LEFT JOIN Pedidos p
    ON p.localId = l.id
    AND p.fechaRealizacion >= DATE_SUB(CURRENT_DATE(), INTERVAL 1 YEAR)
    AND f_estadoPago(p.id) = 'COMPLETO'
WHERE l.tipo = 'COMERCIO'
GROUP BY l.id, l.calle, ci.nombre, ca.nombre
ORDER BY ingresosUltimoAnio DESC;

-- R.F.8: Producto más popular (más enviado) del último mes de cada categoría
CREATE OR REPLACE VIEW v_ventasUltimoMes AS
SELECT
    CASE
        WHEN ca.id IS NOT NULL THEN 'CALZADO'
        WHEN pe.id IS NOT NULL THEN 'PRENDA'
        WHEN ac.id IS NOT NULL THEN 'ACCESORIO'
        ELSE 'SIN_CATEGORIA'
    END AS categoria,
    pr.id AS productoId,
    pr.nombre AS producto,
    SUM(lp.cantidadProducto) AS unidadesVendidas,
    pr.precio AS precioActual,
    (SELECT MAX(o.fechaInicio)
    FROM Ofertas o
    WHERE o.productoId = pr.id
    	AND o.fechaInicio >= DATE_SUB(CURRENT_DATE(), INTERVAL 1 MONTH)
    ) AS fechaUltimaOfertaMes
FROM Productos pr
LEFT JOIN Calzados ca ON pr.id = ca.productoId
LEFT JOIN Prendas pe ON pr.id = pe.productoId
LEFT JOIN Accesorios ac ON pr.id = ac.productoId
JOIN LineasPedido lp ON lp.productoId = pr.id
JOIN Pedidos p ON p.id = lp.pedidoId
WHERE p.fechaEnvio IS NOT NULL
	AND p.fechaEnvio >= DATE_SUB(CURRENT_DATE(), INTERVAL 1 MONTH)
GROUP BY categoria, pr.id, pr.nombre, pr.precio;

SELECT
    v1.categoria,
    v1.producto,
    v1.unidadesVendidas,
    v1.precioActual,
    v1.fechaUltimaOfertaMes
FROM v_ventasUltimoMes v1
WHERE v1.unidadesVendidas = (
    SELECT MAX(v2.unidadesVendidas)
    FROM v_ventasUltimoMes v2
    WHERE v2.categoria = v1.categoria
)
ORDER BY v1.categoria ASC;

-- R.F.9: Color predominante en cantidad de unidades vendidas por mes y año
CREATE OR REPLACE VIEW v_unidadesPorColorMes AS
SELECT
    YEAR(p.fechaRealizacion) AS anyo,
    MONTH(p.fechaRealizacion) AS mes,
    co.nombre AS color,
    SUM(lp.cantidadProducto) AS totalUnidades
FROM Pedidos p
JOIN LineasPedido lp ON p.id = lp.pedidoId
JOIN Productos pr ON lp.productoId = pr.id
JOIN Colores co ON pr.colorId = co.id
GROUP BY YEAR(p.fechaRealizacion), MONTH(p.fechaRealizacion), co.id, co.nombre;

SELECT
    v1.anyo,
    v1.mes,
    v1.color AS colorPredominante,
    v1.totalUnidades
FROM v_unidadesPorColorMes v1
WHERE v1.totalUnidades = (
    SELECT MAX(v2.totalUnidades)
    FROM v_unidadesPorColorMes v2
    WHERE v2.anyo = v1.anyo
    	AND v2.mes = v1.mes
)
ORDER BY v1.anyo DESC, v1.mes DESC;

-- R.F.13: Empleado del mes (anterior mes completo) en cada local
CREATE OR REPLACE VIEW v_rendimientoMesAnterior AS
SELECT
    l.id AS localId,
    l.calle AS localCalle,
    e.id AS empleadoId,
    CONCAT(u.nombre, ' ', u.apellido) AS empleado,
    COUNT(p.id) AS pedidosGestionados,
    COALESCE(SUM(f_precioTotal(p.id)), 0) AS ingresosAportados,
    f_valoracionMedia(e.id) AS valoracionMedia
FROM Locales l
JOIN Empleados e ON e.localId = l.id
JOIN Usuarios u ON e.usuarioId = u.id
JOIN Pedidos p ON p.empleadoId = e.id
WHERE p.fechaRealizacion >= DATE_FORMAT(DATE_SUB(CURRENT_DATE(), INTERVAL 1 MONTH), '%Y-%m-01')
	AND p.fechaRealizacion < DATE_FORMAT(CURRENT_DATE(), '%Y-%m-01')
GROUP BY l.id, l.calle, e.id, u.nombre, u.apellido;

SELECT
    v1.localId,
    v1.localCalle,
    v1.empleado,
    v1.pedidosGestionados,
    v1.ingresosAportados,
    v1.valoracionMedia
FROM v_rendimientoMesAnterior v1
WHERE v1.pedidosGestionados = (
    SELECT MAX(v2.pedidosGestionados)
    FROM v_rendimientoMesAnterior v2
    WHERE v2.localId = v1.localId
)
AND v1.valoracionMedia = (
    SELECT MAX(v3.valoracionMedia)
    FROM v_rendimientoMesAnterior v3
    WHERE v3.localId = v1.localId
    	AND v3.pedidosGestionados = v1.pedidosGestionados
)
ORDER BY v1.localId ASC;

-- R.F.14: Reseñas y valoraciones negativas (< 5) de comercios y pedidos
SELECT
    'COMERCIO' AS origen,
    l.calle AS referencia,
    COALESCE(CONCAT(u.nombre, ' ', u.apellido), 'Anónimo') AS usuario,
    r.valoracion,
    r.comentario
FROM Resenas r
JOIN Locales l ON r.localId = l.id
LEFT JOIN Clientes c ON r.clienteId = c.id
LEFT JOIN Usuarios u ON c.usuarioId = u.id
WHERE r.valoracion < 5

UNION ALL

SELECT
    'PEDIDO' AS origen,
    CONCAT('Pedido #', p.id) AS referencia,
    CONCAT(u.nombre, ' ', u.apellido) AS usuario,
    p.valoracion,
    p.comentario
FROM Pedidos p
JOIN Clientes c ON p.clienteId = c.id
JOIN Usuarios u ON c.usuarioId = u.id
WHERE p.valoracion < 5
ORDER BY valoracion ASC;
