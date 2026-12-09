-- R.F.18 Productos de lujo
SELECT productos.nombre, colores.nombre, 
	if(calzados.id IS NULL, if(prendas.id IS NULL, 'ACCESORIO', 'PRENDA'), 'CALZADO')
FROM productos
LEFT JOIN calzados
ON productos.id = calzados.productoId
LEFT JOIN prendas
ON productos.id = prendas.productoId
LEFT JOIN accesorios
ON productos.id = accesorios.productoId
JOIN colores
ON productos.colorPrimarioId = colores.id
WHERE ((colores.nombre = 'Blanco' OR colores.nombre = 'Negro') AND
	precio > 40) OR precio > 50
ORDER BY precio ASC;
