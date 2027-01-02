import 'package:dart/models/prestamo.dart';
import 'package:dart/services/prestamo_service.dart';

Future<void> main() async {
  final prestamoService = PrestamoService();

  print('--- Probando CRUD de Préstamos en LibraryHub ---');
  try {
    // 1. LEER todos
    print('\n1. Préstamos actuales:');
    final prestamos = await prestamoService.obtenerTodos();
    for (final prestamo in prestamos) {
      print(prestamo);
    }

    // 2. CREAR un préstamo de prueba
    print('\n2. Creando préstamo de prueba...');
    final hoy = DateTime.now();
    final nuevoPrestamo = Prestamo(
      libroId: 1,
      usuarioId: 1,
      fechaPrestamo: hoy,
      fechaVencimiento: hoy.add(const Duration(days: 14)),
      estado: 'activo',
    );
    final creado = await prestamoService.crear(nuevoPrestamo);
    print('Creado con éxito: $creado');

    // 3. ACTUALIZAR (simulamos que el usuario devuelve el libro hoy)
    print('\n3. Actualizando préstamo a devuelto...');
    final prestamoDevuelto = Prestamo(
      libroId: creado.libroId,
      usuarioId: creado.usuarioId,
      fechaPrestamo: creado.fechaPrestamo,
      fechaVencimiento: creado.fechaVencimiento,
      fechaDevolucion: hoy,
      estado: 'devuelto',
    );
    final actualizado = await prestamoService.actualizar(
      creado.id!,
      prestamoDevuelto,
    );
    print('Actualizado con éxito: $actualizado');

    // 4. ELIMINAR ese préstamo de prueba para dejar la BD limpia
    print('\n4. Borrando el préstamo de prueba...');
    await prestamoService.eliminar(creado.id!);
    print('Eliminado con éxito.');

    print('\n¡CRUD de préstamos verificado!');
  } catch (e) {
    print('Ocurrió un error en la prueba: $e');
  }
}
