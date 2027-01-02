import 'package:dart/services/estadisticas_service.dart';

Future<void> main() async {
  final statsService = EstadisticasService();

  print('--- PRUEBA DE CONSULTAS AVANZADAS (ACT. 20) ---');
  try {
    // 1. Buscar por nombre (título)
    print('\n1. Libros que contienen "soledad":');
    final porTitulo = await statsService.buscarLibrosPorTitulo('soledad');
    for (final l in porTitulo) {
      print('   $l');
    }

    // 2. Filtrar préstamos por estado
    print('\n2. Préstamos con estado "activo":');
    final activos = await statsService.filtrarPrestamosPorEstado('activo');
    for (final p in activos) {
      print('   $p');
    }

    // 3. Ordenar libros ascendente
    print('\n3. Libros ordenados A-Z:');
    final ordenados = await statsService.ordenarLibrosPorTitulo(
      ascendente: true,
    );
    for (final l in ordenados) {
      print('   ${l.titulo}');
    }

    // 4. Registros relacionados (préstamos del usuario #1)
    print('\n4. Préstamos del Usuario #1:');
    final delUsuario = await statsService.obtenerPrestamosDeUsuario(1);
    for (final linea in delUsuario) {
      print('   $linea');
    }

    // 5. Combinar criterios (categoría + disponibilidad)
    print('\n5. Libros disponibles de la categoría "Fantasía":');
    final combinados = await statsService.buscarPorCategoriaYDisponibilidad(
      categoria: 'Fantasía',
      soloDisponibles: true,
    );
    for (final l in combinados) {
      print('   $l');
    }

    print('\n--- ESTADÍSTICAS REALES LIBRARYHUB (ACT. 21) ---');
    final stats = await statsService.calcularEstadisticas();
    print(
      'Total préstamos: ${stats['totalPrestamos']} '
      '(Activos: ${stats['activos']}, Devueltos: ${stats['devueltos']}, Retrasados: ${stats['retrasados']})',
    );
    print(
      'Disponibilidad: ${stats['stockDisponible']}/${stats['stockTotal']} '
      '(${(stats['porcentajeDisponible'] as double).toStringAsFixed(1)}%)',
    );
    print('Categorías únicas (Set): ${stats['categoriasUnicas']}');
    print('Top libros más prestados:');
    for (final top in stats['topLibros'] as List<String>) {
      print('   - $top');
    }
  } catch (e) {
    print('Error en la prueba: $e');
  }
}
