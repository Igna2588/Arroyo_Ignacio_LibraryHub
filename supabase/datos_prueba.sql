-- 1. Insertar 6 libros (tabla principal lh_libros)
INSERT INTO lh_libros (isbn, titulo, autor, categoria, anio_publicacion, stock_total, stock_disponible)
VALUES
    ('978-84-204-1214-6', 'Cien años de soledad', 'Gabriel García Márquez', 'Novela', 1967, 5, 5),
    ('978-84-450-7140-3', 'El Señor de los Anillos: La Comunidad del Anillo', 'J. R. R. Tolkien', 'Fantasía', 1954, 3, 3),
    ('978-84-376-0494-7', 'Don Quijote de la Mancha', 'Miguel de Cervantes', 'Clásico', 1605, 4, 4),
    ('978-84-9759-220-8', '1984', 'George Orwell', 'Distopía', 1949, 2, 2),
    ('978-84-233-5447-2', 'Clean Code', 'Robert C. Martin', 'Informática', 2008, 3, 3),
    ('978-84-9989-094-4', 'El nombre del viento', 'Patrick Rothfuss', 'Fantasía', 2007, 1, 1)
ON CONFLICT (isbn) DO NOTHING;

-- 2. Insertar 5 usuarios (tabla principal lh_usuarios)
INSERT INTO lh_usuarios (nombre, email, telefono, estado)
VALUES
    ('Ana López', 'ana.lopez@libraryhub.test', '600111222', 'activo'),
    ('Carlos Ruiz', 'carlos.ruiz@libraryhub.test', '600333444', 'activo'),
    ('Marta Gómez', 'marta.gomez@libraryhub.test', NULL, 'suspendido'),
    ('Lucía Fernández', 'lucia.fernandez@libraryhub.test', '600555666', 'activo'),
    ('David Moreno', 'david.moreno@libraryhub.test', '600777888', 'activo')
ON CONFLICT (email) DO NOTHING;

-- 3. Insertar 10 préstamos variados (tabla de relaciones lh_prestamos)

INSERT INTO lh_prestamos (libro_id, usuario_id, fecha_prestamo, fecha_vencimiento, fecha_devolucion, estado)
VALUES
    -- Préstamos devueltos (histórico para estadísticas de "libros más prestados")
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-204-1214-6'), (SELECT id FROM lh_usuarios WHERE email = 'ana.lopez@libraryhub.test'), CURRENT_DATE - 30, CURRENT_DATE - 16, CURRENT_DATE - 18, 'devuelto'),
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-204-1214-6'), (SELECT id FROM lh_usuarios WHERE email = 'carlos.ruiz@libraryhub.test'), CURRENT_DATE - 25, CURRENT_DATE - 11, CURRENT_DATE - 12, 'devuelto'),
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-233-5447-2'), (SELECT id FROM lh_usuarios WHERE email = 'lucia.fernandez@libraryhub.test'), CURRENT_DATE - 20, CURRENT_DATE - 6, CURRENT_DATE - 7, 'devuelto'),
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-450-7140-3'), (SELECT id FROM lh_usuarios WHERE email = 'david.moreno@libraryhub.test'), CURRENT_DATE - 40, CURRENT_DATE - 26, CURRENT_DATE - 25, 'devuelto'),
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-376-0494-7'), (SELECT id FROM lh_usuarios WHERE email = 'ana.lopez@libraryhub.test'), CURRENT_DATE - 15, CURRENT_DATE - 1, CURRENT_DATE - 2, 'devuelto'),

    -- Préstamos retrasados (para probar el reto de detección de vencidos)
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-9759-220-8'), (SELECT id FROM lh_usuarios WHERE email = 'carlos.ruiz@libraryhub.test'), CURRENT_DATE - 20, CURRENT_DATE - 6, NULL, 'retrasado'),
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-233-5447-2'), (SELECT id FROM lh_usuarios WHERE email = 'david.moreno@libraryhub.test'), CURRENT_DATE - 18, CURRENT_DATE - 4, NULL, 'retrasado'),

    -- Préstamos activos dentro de plazo
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-204-1214-6'), (SELECT id FROM lh_usuarios WHERE email = 'lucia.fernandez@libraryhub.test'), CURRENT_DATE - 3, CURRENT_DATE + 11, NULL, 'activo'),
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-450-7140-3'), (SELECT id FROM lh_usuarios WHERE email = 'ana.lopez@libraryhub.test'), CURRENT_DATE - 2, CURRENT_DATE + 12, NULL, 'activo'),
    ((SELECT id FROM lh_libros WHERE isbn = '978-84-9989-094-4'), (SELECT id FROM lh_usuarios WHERE email = 'carlos.ruiz@libraryhub.test'), CURRENT_DATE - 1, CURRENT_DATE + 13, NULL, 'activo');

-- 4. Ajustar stock_disponible para que coincida con los préstamos no devueltos
UPDATE lh_libros l
SET stock_disponible = l.stock_total - COALESCE((
    SELECT COUNT(*)
    FROM lh_prestamos p
    WHERE p.libro_id = l.id
      AND p.estado IN ('activo', 'retrasado')
), 0);