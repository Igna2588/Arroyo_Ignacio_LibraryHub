import 'package:dart/models/libro.dart';
import 'package:dart/services/libro_service.dart';

Future<void> main() async {
  final libroService = LibroService();

  print('--- Conectando con LibraryHub ---');
  try {
    // 1. LEER todos
    print('\n1. Libros actuales:');
    final libros = await libroService.obtenerTodos();
    for (final libro in libros) {
      print(libro);
    }

    // 2. CREAR un libro de prueba
    print('\n2. Creando libro de prueba...');
    final nuevoLibro = Libro(
      titulo: 'Libro de Prueba',
      autor: 'Ignacio Arroyo',
      anioPublicacion: 2025,
      isbn: '978-0-00-000000-1',
      categoria: 'Pruebas',
      stockTotal: 3,
      stockDisponible: 3,
    );
    final creado = await libroService.crear(nuevoLibro);
    print('Creado con éxito: $creado');

    // 3. ACTUALIZAR ese libro recién creado
    print('\n3. Actualizando el libro de prueba...');
    final libroModificado = Libro(
      titulo: 'Libro de Prueba (Editado)',
      autor: 'Ignacio Arroyo',
      anioPublicacion: 2026,
      isbn: '978-0-00-000000-1',
      categoria: 'Pruebas',
      stockTotal: 5,
      stockDisponible: 4,
    );
    final actualizado = await libroService.actualizar(
      creado.id!,
      libroModificado,
    );
    print('Actualizado con éxito: $actualizado');

    // 4. ELIMINAR ese libro de prueba para dejar la BD limpia
    print('\n4. Borrando el libro de prueba...');
    await libroService.eliminar(creado.id!);
    print('Eliminado con éxito.');

    print('\n¡CRUD de libros verificado al 100%!');
  } catch (e) {
    print('Ocurrió un error en la prueba: $e');
  }
}
