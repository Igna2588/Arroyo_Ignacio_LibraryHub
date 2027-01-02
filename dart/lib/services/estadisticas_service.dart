import '../models/libro.dart';
import '../models/prestamo.dart';
import '../repositories/libro_repository.dart';
import '../repositories/prestamo_repository.dart';
import '../repositories/usuario_repository.dart';

class EstadisticasService {
  final LibroRepository _libroService = LibroRepository();
  final UsuarioRepository _usuarioService = UsuarioRepository();
  final PrestamoRepository _prestamoService = PrestamoRepository();

  // --- ACTIVIDAD 20: 5 CONSULTAS AVANZADAS ---

  // 1. Buscar libro por nombre (título) usando where()
  Future<List<Libro>> buscarLibrosPorTitulo(String texto) async {
    final libros = await _libroService.obtenerTodos();
    final busqueda = texto.trim().toLowerCase();
    return libros
        .where((l) => l.titulo.toLowerCase().contains(busqueda))
        .toList();
  }

  // 2. Filtrar préstamos por una propiedad (estado: 'activo', 'devuelto', 'retrasado')
  Future<List<Prestamo>> filtrarPrestamosPorEstado(String estado) async {
    final prestamos = await _prestamoService.obtenerTodos();
    return prestamos
        .where((p) => p.estado.toLowerCase() == estado.trim().toLowerCase())
        .toList();
  }

  // 3. Ordenar libros ascendente o descendente por título usando sort()
  Future<List<Libro>> ordenarLibrosPorTitulo({bool ascendente = true}) async {
    final libros = await _libroService.obtenerTodos();
    libros.sort(
      (a, b) => ascendente
          ? a.titulo.toLowerCase().compareTo(b.titulo.toLowerCase())
          : b.titulo.toLowerCase().compareTo(a.titulo.toLowerCase()),
    );
    return libros;
  }

  // 4. Consultar registros relacionados (préstamos de un usuario con título del libro)
  Future<List<String>> obtenerPrestamosDeUsuario(int usuarioId) async {
    final usuarios = await _usuarioService.obtenerTodos();
    final libros = await _libroService.obtenerTodos();
    final prestamos = await _prestamoService.obtenerTodos();

    final usuarioExiste = usuarios.any((u) => u.id == usuarioId);
    if (!usuarioExiste) return [];

    // Mapa id -> título para cruzar datos rápido
    final mapaLibros = {for (final l in libros) l.id: l.titulo};

    return prestamos.where((p) => p.usuarioId == usuarioId).map((p) {
      final titulo = mapaLibros[p.libroId] ?? 'Libro #${p.libroId}';
      return '[Préstamo #${p.id}] "$titulo" - Estado: ${p.estado}';
    }).toList();
  }

  // 5. Combinar varios criterios: categoría + solo disponibles (stockDisponible > 0)
  Future<List<Libro>> buscarPorCategoriaYDisponibilidad({
    required String categoria,
    required bool soloDisponibles,
  }) async {
    final libros = await _libroService.obtenerTodos();
    final cat = categoria.trim().toLowerCase();

    return libros.where((l) {
      final coincideCat =
          cat.isEmpty || (l.categoria?.toLowerCase().contains(cat) ?? false);
      final coincideStock = !soloDisponibles || l.stockDisponible > 0;
      return coincideCat && coincideStock;
    }).toList();
  }

  // --- ACTIVIDAD 21: 3 ESTADÍSTICAS REALES (usando Set, Map, fold, sort) ---

  Future<Map<String, dynamic>> calcularEstadisticas() async {
    final libros = await _libroService.obtenerTodos();
    final prestamos = await _prestamoService.obtenerTodos();

    // 1. Préstamos por estado
    final activos = prestamos.where((p) => p.estado == 'activo').length;
    final devueltos = prestamos.where((p) => p.estado == 'devuelto').length;
    final retrasados = prestamos.where((p) => p.estado == 'retrasado').length;

    // 2. Disponibilidad total (usando fold() para sumar stock)
    final stockTotal = libros.fold<int>(0, (suma, l) => suma + l.stockTotal);
    final stockDisponible = libros.fold<int>(
      0,
      (suma, l) => suma + l.stockDisponible,
    );
    final porcentajeDisp = stockTotal == 0
        ? 0.0
        : (stockDisponible / stockTotal) * 100;

    // Categorías únicas usando Set
    final categoriasUnicas = libros
        .map((l) => l.categoria ?? 'Sin categoría')
        .toSet();

    // 3. Libros más prestados usando Map + sort()
    final conteoPrestamos = <int, int>{};
    for (final p in prestamos) {
      conteoPrestamos[p.libroId] = (conteoPrestamos[p.libroId] ?? 0) + 1;
    }

    final mapaLibros = {for (final l in libros) l.id: l.titulo};
    final ranking = conteoPrestamos.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final topLibros = ranking
        .map(
          (e) =>
              '${mapaLibros[e.key] ?? 'Libro #${e.key}'}: ${e.value} préstamos',
        )
        .toList();

    return {
      'totalPrestamos': prestamos.length,
      'activos': activos,
      'devueltos': devueltos,
      'retrasados': retrasados,
      'stockTotal': stockTotal,
      'stockDisponible': stockDisponible,
      'porcentajeDisponible': porcentajeDisp,
      'categoriasUnicas': categoriasUnicas,
      'topLibros': topLibros,
    };
  }
}
