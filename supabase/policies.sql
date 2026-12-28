-- 1. Activar Row Level Security (RLS) en las 3 tablas
ALTER TABLE lh_libros ENABLE ROW LEVEL SECURITY;
ALTER TABLE lh_usuarios ENABLE ROW LEVEL SECURITY;
ALTER TABLE lh_prestamos ENABLE ROW LEVEL SECURITY;

-- 2. Borrar políticas previas si existen (para que el script sea reejecutable)
DROP POLICY IF EXISTS "lh_libros_select" ON lh_libros;
DROP POLICY IF EXISTS "lh_libros_insert" ON lh_libros;
DROP POLICY IF EXISTS "lh_libros_update" ON lh_libros;
DROP POLICY IF EXISTS "lh_libros_delete" ON lh_libros;

DROP POLICY IF EXISTS "lh_usuarios_select" ON lh_usuarios;
DROP POLICY IF EXISTS "lh_usuarios_insert" ON lh_usuarios;
DROP POLICY IF EXISTS "lh_usuarios_update" ON lh_usuarios;
DROP POLICY IF EXISTS "lh_usuarios_delete" ON lh_usuarios;

DROP POLICY IF EXISTS "lh_prestamos_select" ON lh_prestamos;
DROP POLICY IF EXISTS "lh_prestamos_insert" ON lh_prestamos;
DROP POLICY IF EXISTS "lh_prestamos_update" ON lh_prestamos;
DROP POLICY IF EXISTS "lh_prestamos_delete" ON lh_prestamos;

-- 3. Políticas para lh_libros (CRUD desde la app Dart con clave pública anon)
CREATE POLICY "lh_libros_select" ON lh_libros FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "lh_libros_insert" ON lh_libros FOR INSERT TO anon, authenticated WITH CHECK (true);
CREATE POLICY "lh_libros_update" ON lh_libros FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);
CREATE POLICY "lh_libros_delete" ON lh_libros FOR DELETE TO anon, authenticated USING (true);

-- 4. Políticas para lh_usuarios
CREATE POLICY "lh_usuarios_select" ON lh_usuarios FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "lh_usuarios_insert" ON lh_usuarios FOR INSERT TO anon, authenticated WITH CHECK (true);
CREATE POLICY "lh_usuarios_update" ON lh_usuarios FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);
CREATE POLICY "lh_usuarios_delete" ON lh_usuarios FOR DELETE TO anon, authenticated USING (true);

-- 5. Políticas para lh_prestamos
CREATE POLICY "lh_prestamos_select" ON lh_prestamos FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "lh_prestamos_insert" ON lh_prestamos FOR INSERT TO anon, authenticated WITH CHECK (true);
CREATE POLICY "lh_prestamos_update" ON lh_prestamos FOR UPDATE TO anon, authenticated USING (true) WITH CHECK (true);
CREATE POLICY "lh_prestamos_delete" ON lh_prestamos FOR DELETE TO anon, authenticated USING (true);

-- 6. Permiso para ejecutar las funciones RPC transaccionales
GRANT EXECUTE ON FUNCTION lh_registrar_prestamo(BIGINT, BIGINT, INT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION lh_registrar_devolucion(BIGINT) TO anon, authenticated;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.lh_libros TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.lh_usuarios TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.lh_prestamos TO anon;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO anon;