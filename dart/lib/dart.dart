import 'package:dart/repositories/libro_repository.dart';

Future<void> main() async {
  final libroRepository = LibroRepository();

  print('--- Conectando con LibraryHub ---');
  try {
    final libros = await libroRepository.obtenerTodos();
    print('Se han encontrado ${libros.length} libros:\n');

    for (final libro in libros) {
      print(libro);
    }
  } catch (e) {
    print('Ocurrió un error al obtener los libros: $e');
  }
}
