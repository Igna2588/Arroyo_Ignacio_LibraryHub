import 'package:dart/services/libro_service.dart';

Future<void> main() async {
  final libroService = LibroService();

  print('--- Conectando con LibraryHub ---');
  try {
    final libros = await libroService.obtenerTodos();
    print('Se han encontrado ${libros.length} libros:\n');

    for (final libro in libros) {
      print(libro);
    }
  } catch (e) {
    print('Ocurrió un error al obtener los libros: $e');
  }
}
