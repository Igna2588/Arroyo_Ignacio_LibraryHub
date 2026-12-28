-- 1. Buscar por nombre / título (insensible a mayúsculas con ILIKE)
SELECT id, isbn, titulo, autor, categoria, stock_disponible
FROM lh_libros
WHERE titulo ILIKE '%anillos%';

-- 2. Filtrar por una propiedad (libros de la categoría 'Fantasía')
SELECT id, titulo, autor, anio_publicacion, stock_disponible
FROM lh_libros
WHERE categoria = 'Fantasía';

-- 3. Ordenar ascendente o descendente (libros ordenados por año de publicación más reciente)
SELECT id, titulo, autor, anio_publicacion
FROM lh_libros
ORDER BY anio_publicacion DESC;

-- 4. Consultar registros relacionados (JOIN de préstamos con nombre del usuario y título del libro)
SELECT
    p.id AS prestamo_id,
    u.nombre AS usuario,
    l.titulo AS libro,
    p.fecha_prestamo,
    p.fecha_vencimiento,
    p.estado
FROM lh_prestamos p
JOIN lh_usuarios u ON u.id = p.usuario_id
JOIN lh_libros l ON l.id = p.libro_id
ORDER BY p.fecha_prestamo DESC;

-- 5. Combinar varios criterios de búsqueda (préstamos activos o retrasados con fecha de vencimiento ya pasada o próxima)
SELECT
    p.id AS prestamo_id,
    u.nombre AS usuario,
    l.titulo AS libro,
    p.fecha_vencimiento,
    p.estado
FROM lh_prestamos p
JOIN lh_usuarios u ON u.id = p.usuario_id
JOIN lh_libros l ON l.id = p.libro_id
WHERE p.estado IN ('activo', 'retrasado')
  AND p.fecha_vencimiento < CURRENT_DATE + 15
ORDER BY p.fecha_vencimiento ASC;


-- ---- ACTIVIDAD 21: TRES ESTADÍSTICAS ----

-- 1. Préstamos por estado (cuántos activos, retrasados y devueltos)
SELECT
    estado,
    COUNT(*) AS total_prestamos
FROM lh_prestamos
GROUP BY estado
ORDER BY total_prestamos DESC;

-- 2. Disponibilidad total de la biblioteca (ejemplares totales, disponibles y prestados)
SELECT
    SUM(stock_total) AS ejemplares_totales,
    SUM(stock_disponible) AS ejemplares_disponibles,
    SUM(stock_total - stock_disponible) AS ejemplares_prestados
FROM lh_libros;

-- 3. Libros más prestados (ranking histórico)
SELECT
    l.titulo,
    l.autor,
    COUNT(p.id) AS veces_prestado
FROM lh_libros l
LEFT JOIN lh_prestamos p ON p.libro_id = l.id
GROUP BY l.id, l.titulo, l.autor
ORDER BY veces_prestado DESC, l.titulo ASC;