import '../models/libro.dart';
import '../models/prestamo.dart';
import '../repositories/libro_repository.dart';
import '../repositories/prestamo_repository.dart';
import '../repositories/usuario_repository.dart';

class BibliotecaService {
  final LibroRepository _libroService = LibroRepository();
  final UsuarioRepository _usuarioService = UsuarioRepository();
  final PrestamoRepository _prestamoService = PrestamoRepository();

  /// Regla de negocio 1: Realizar préstamo descontando stock disponible.
  Future<Prestamo> realizarPrestamo({
    required int libroId,
    required int usuarioId,
    required DateTime fechaVencimiento,
  }) async {
    final libros = await _libroService.obtenerTodos();
    final usuarios = await _usuarioService.obtenerTodos();

    // 1. Verificar que el libro existe
    final indiceLibro = libros.indexWhere((libro) => libro.id == libroId);
    if (indiceLibro == -1) {
      throw Exception('El libro #$libroId no existe.');
    }
    final libro = libros[indiceLibro];

    // 2. Verificar disponibilidad
    if (libro.stockDisponible <= 0) {
      throw Exception(
        'No hay ejemplares disponibles de "${libro.titulo}" (0/${libro.stockTotal}).',
      );
    }

    // 3. Verificar que el usuario existe y está activo
    final indiceUsuario = usuarios.indexWhere(
      (usuario) => usuario.id == usuarioId,
    );
    if (indiceUsuario == -1) {
      throw Exception('El usuario #$usuarioId no existe.');
    }
    final usuario = usuarios[indiceUsuario];
    if (usuario.estado.toLowerCase() != 'activo') {
      throw Exception(
        'El usuario "${usuario.nombre}" no está activo (estado: ${usuario.estado}).',
      );
    }

    // 4. Crear el préstamo
    final hoy = DateTime.now();
    if (fechaVencimiento.isBefore(DateTime(hoy.year, hoy.month, hoy.day))) {
      throw Exception('La fecha de vencimiento no puede ser anterior a hoy.');
    }

    final nuevoPrestamo = await _prestamoService.crear(
      Prestamo(
        libroId: libroId,
        usuarioId: usuarioId,
        fechaPrestamo: hoy,
        fechaVencimiento: fechaVencimiento,
        estado: 'activo',
      ),
    );

    // 5. Restar 1 al stock disponible del libro
    final libroActualizado = Libro(
      titulo: libro.titulo,
      autor: libro.autor,
      isbn: libro.isbn,
      anioPublicacion: libro.anioPublicacion,
      categoria: libro.categoria,
      stockTotal: libro.stockTotal,
      stockDisponible: libro.stockDisponible - 1,
    );
    await _libroService.actualizar(libro.id!, libroActualizado);

    return nuevoPrestamo;
  }

  /// Regla de negocio 2: Devolver préstamo sumando stock disponible.
  Future<Prestamo> devolverPrestamo(int prestamoId) async {
    final prestamos = await _prestamoService.obtenerTodos();
    final indicePrestamo = prestamos.indexWhere((p) => p.id == prestamoId);
    if (indicePrestamo == -1) {
      throw Exception('El préstamo #$prestamoId no existe.');
    }

    final prestamo = prestamos[indicePrestamo];
    if (prestamo.estado == 'devuelto') {
      throw Exception('El préstamo #$prestamoId ya estaba devuelto.');
    }

    final hoy = DateTime.now();
    final prestamoDevuelto = await _prestamoService.actualizar(
      prestamo.id!,
      Prestamo(
        libroId: prestamo.libroId,
        usuarioId: prestamo.usuarioId,
        fechaPrestamo: prestamo.fechaPrestamo,
        fechaVencimiento: prestamo.fechaVencimiento,
        fechaDevolucion: hoy,
        estado: 'devuelto',
      ),
    );

    // Sumar 1 al stock disponible sin superar stock_total
    final libros = await _libroService.obtenerTodos();
    final indiceLibro = libros.indexWhere((l) => l.id == prestamo.libroId);
    if (indiceLibro != -1) {
      final libro = libros[indiceLibro];
      final nuevoStock = (libro.stockDisponible + 1).clamp(0, libro.stockTotal);
      await _libroService.actualizar(
        libro.id!,
        Libro(
          titulo: libro.titulo,
          autor: libro.autor,
          isbn: libro.isbn,
          anioPublicacion: libro.anioPublicacion,
          categoria: libro.categoria,
          stockTotal: libro.stockTotal,
          stockDisponible: nuevoStock,
        ),
      );
    }

    return prestamoDevuelto;
  }

  /// Regla de negocio 3: Detectar y marcar préstamos vencidos.
  Future<List<Prestamo>> detectarVencidos() async {
    final prestamos = await _prestamoService.obtenerTodos();
    final ahora = DateTime.now();
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);

    final vencidos = <Prestamo>[];

    for (final prestamo in prestamos) {
      final vence = DateTime(
        prestamo.fechaVencimiento.year,
        prestamo.fechaVencimiento.month,
        prestamo.fechaVencimiento.day,
      );

      final estaVencido = prestamo.estado != 'devuelto' && vence.isBefore(hoy);

      if (estaVencido) {
        if (prestamo.estado == 'activo') {
          final actualizado = await _prestamoService.actualizar(
            prestamo.id!,
            Prestamo(
              libroId: prestamo.libroId,
              usuarioId: prestamo.usuarioId,
              fechaPrestamo: prestamo.fechaPrestamo,
              fechaVencimiento: prestamo.fechaVencimiento,
              fechaDevolucion: prestamo.fechaDevolucion,
              estado: 'retrasado',
            ),
          );
          vencidos.add(actualizado);
        } else {
          vencidos.add(prestamo);
        }
      }
    }

    return vencidos;
  }
}
