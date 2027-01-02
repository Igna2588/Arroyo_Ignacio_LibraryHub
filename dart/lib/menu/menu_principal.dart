import '../models/libro.dart';
import '../models/usuario.dart';
import '../services/estadisticas_service.dart';
import '../repositories/libro_repository.dart';
import '../repositories/prestamo_repository.dart';
import '../repositories/usuario_repository.dart';
import '../utils/input_utils.dart';
import '../services/biblioteca_service.dart';

class MenuPrincipal {
  final LibroRepository _libroService = LibroRepository();
  final UsuarioRepository _usuarioService = UsuarioRepository();
  final PrestamoRepository _prestamoService = PrestamoRepository();
  final BibliotecaService _bibliotecaService = BibliotecaService();
  final EstadisticasService _statsService = EstadisticasService();

  Future<void> iniciar() async {
    var salir = false;

    while (!salir) {
      print('\n====================================');
      print('        LIBRARYHUB - CONSOLA        ');
      print('====================================');
      print('1. Gestión de Libros');
      print('2. Gestión de Usuarios');
      print('3. Gestión de Préstamos');
      print('4. Consultas y Estadísticas');
      print('0. Salir');
      print('------------------------------------');

      final opcion = InputUtils.leerEntero('Elige una opción', min: 0, max: 4);

      switch (opcion) {
        case 1:
          await _menuLibros();
          break;
        case 2:
          await _menuUsuarios();
          break;
        case 3:
          await _menuPrestamos();
          break;
        case 4:
          await _menuEstadisticas();
          break;
        case 0:
          print('\n¡Hasta pronto!');
          salir = true;
          break;
      }
    }
  }

  // ---------------- SUBMENÚ LIBROS ----------------
  Future<void> _menuLibros() async {
    var volver = false;
    while (!volver) {
      print('\n--- GESTIÓN DE LIBROS ---');
      print('1. Listar libros');
      print('2. Buscar libro por título');
      print('3. Crear nuevo libro');
      print('4. Actualizar libro');
      print('5. Eliminar libro');
      print('0. Volver al menú principal');

      final opcion = InputUtils.leerEntero('Elige una opción', min: 0, max: 5);
      try {
        switch (opcion) {
          case 1:
            final libros = await _libroService.obtenerTodos();
            print('\nLibros registrados (${libros.length}):');
            for (final l in libros) {
              print('  $l');
            }
            InputUtils.pausar();
            break;
          case 2:
            final texto = InputUtils.leerTextoObligatorio('Texto a buscar');
            final encontrados = await _statsService.buscarLibrosPorTitulo(
              texto,
            );
            if (encontrados.isEmpty) {
              print('No se encontraron libros con "$texto".');
            } else {
              for (final l in encontrados) {
                print('  $l');
              }
            }
            InputUtils.pausar();
            break;
          case 3:
            final titulo = InputUtils.leerTextoObligatorio('Título');
            final autor = InputUtils.leerTextoObligatorio('Autor');
            final isbn = InputUtils.leerTextoObligatorio('ISBN');
            final anio = InputUtils.leerEntero(
              'Año de publicación',
              min: 1000,
              max: 2100,
            );
            final categoria = InputUtils.leerTextoOpcional('Categoría');
            final stockTotal = InputUtils.leerEntero('Stock total', min: 1);
            final stockDisp = InputUtils.leerEntero(
              'Stock disponible',
              min: 0,
              max: stockTotal,
            );
            final creado = await _libroService.crear(
              Libro(
                titulo: titulo,
                autor: autor,
                isbn: isbn,
                anioPublicacion: anio,
                categoria: categoria,
                stockTotal: stockTotal,
                stockDisponible: stockDisp,
              ),
            );
            print('Libro creado con éxito: $creado');
            InputUtils.pausar();
            break;
          case 4:
            final id = InputUtils.leerEntero(
              'ID del libro a actualizar',
              min: 1,
            );
            final titulo = InputUtils.leerTextoObligatorio('Nuevo título');
            final autor = InputUtils.leerTextoObligatorio('Nuevo autor');
            final isbn = InputUtils.leerTextoObligatorio('Nuevo ISBN');
            final anio = InputUtils.leerEntero(
              'Nuevo año',
              min: 1000,
              max: 2100,
            );
            final categoria = InputUtils.leerTextoOpcional('Nueva categoría');
            final stockTotal = InputUtils.leerEntero(
              'Nuevo stock total',
              min: 1,
            );
            final stockDisp = InputUtils.leerEntero(
              'Nuevo stock disponible',
              min: 0,
              max: stockTotal,
            );
            final actualizado = await _libroService.actualizar(
              id,
              Libro(
                titulo: titulo,
                autor: autor,
                isbn: isbn,
                anioPublicacion: anio,
                categoria: categoria,
                stockTotal: stockTotal,
                stockDisponible: stockDisp,
              ),
            );
            print('Libro actualizado: $actualizado');
            InputUtils.pausar();
            break;
          case 5:
            final id = InputUtils.leerEntero('ID del libro a eliminar', min: 1);
            await _libroService.eliminar(id);
            print(
              'Libro #$id eliminado (si existía y no tenía préstamos asociados).',
            );
            InputUtils.pausar();
            break;
          case 0:
            volver = true;
            break;
        }
      } catch (e) {
        print('  [Error]: $e');
        InputUtils.pausar();
      }
    }
  }

  // ---------------- SUBMENÚ USUARIOS ----------------
  Future<void> _menuUsuarios() async {
    var volver = false;
    while (!volver) {
      print('\n--- GESTIÓN DE USUARIOS ---');
      print('1. Listar usuarios');
      print('2. Crear usuario');
      print('3. Eliminar usuario');
      print('0. Volver al menú principal');

      final opcion = InputUtils.leerEntero('Elige una opción', min: 0, max: 3);
      try {
        switch (opcion) {
          case 1:
            final usuarios = await _usuarioService.obtenerTodos();
            print('\nUsuarios registrados (${usuarios.length}):');
            for (final u in usuarios) {
              print('  $u');
            }
            InputUtils.pausar();
            break;
          case 2:
            final nombre = InputUtils.leerTextoObligatorio('Nombre');
            final email = InputUtils.leerTextoObligatorio('Email');
            final telefono = InputUtils.leerTextoOpcional('Teléfono');
            final creado = await _usuarioService.crear(
              Usuario(nombre: nombre, email: email, telefono: telefono),
            );
            print('Usuario creado: $creado');
            InputUtils.pausar();
            break;
          case 3:
            final id = InputUtils.leerEntero(
              'ID del usuario a eliminar',
              min: 1,
            );
            await _usuarioService.eliminar(id);
            print('Usuario #$id eliminado.');
            InputUtils.pausar();
            break;
          case 0:
            volver = true;
            break;
        }
      } catch (e) {
        print('  [Error]: $e');
        InputUtils.pausar();
      }
    }
  }

  // ---------------- SUBMENÚ PRÉSTAMOS ----------------
  Future<void> _menuPrestamos() async {
    var volver = false;
    while (!volver) {
      print('\n--- GESTIÓN DE PRÉSTAMOS ---');
      print('1. Listar préstamos');
      print('2. Filtrar préstamos por estado');
      print('3. Realizar préstamo (descuenta stock)');
      print('4. Devolver préstamo (suma stock)');
      print('5. Detectar y actualizar préstamos vencidos');
      print('0. Volver al menú principal');

      final opcion = InputUtils.leerEntero('Elige una opción', min: 0, max: 5);
      try {
        switch (opcion) {
          case 1:
            final prestamos = await _prestamoService.obtenerTodos();
            print('\nPréstamos (${prestamos.length}):');
            for (final prestamo in prestamos) {
              print('  $prestamo');
            }
            InputUtils.pausar();
            break;
          case 2:
            final estado = InputUtils.leerTextoObligatorio(
              'Estado (activo / devuelto / retrasado)',
            );
            final filtrados = await _statsService.filtrarPrestamosPorEstado(
              estado,
            );
            if (filtrados.isEmpty) {
              print('No hay préstamos con estado "$estado".');
            } else {
              for (final prestamo in filtrados) {
                print('  $prestamo');
              }
            }
            InputUtils.pausar();
            break;
          case 3:
            final libroId = InputUtils.leerEntero('ID del libro', min: 1);
            final usuarioId = InputUtils.leerEntero('ID del usuario', min: 1);
            final fechaVencimiento = InputUtils.leerFecha(
              'Fecha de vencimiento',
            );
            final creado = await _bibliotecaService.realizarPrestamo(
              libroId: libroId,
              usuarioId: usuarioId,
              fechaVencimiento: fechaVencimiento,
            );
            print('Préstamo realizado y stock actualizado: $creado');
            InputUtils.pausar();
            break;
          case 4:
            final prestamoId = InputUtils.leerEntero(
              'ID del préstamo a devolver',
              min: 1,
            );
            final devuelto = await _bibliotecaService.devolverPrestamo(
              prestamoId,
            );
            print('Préstamo devuelto y stock restaurado: $devuelto');
            InputUtils.pausar();
            break;
          case 5:
            final vencidos = await _bibliotecaService.detectarVencidos();
            if (vencidos.isEmpty) {
              print('No hay préstamos vencidos actualmente.');
            } else {
              print('\nPréstamos vencidos detectados (${vencidos.length}):');
              for (final prestamo in vencidos) {
                print('  $prestamo');
              }
            }
            InputUtils.pausar();
            break;
          case 0:
            volver = true;
            break;
        }
      } catch (e) {
        print('  [Error]: $e');
        InputUtils.pausar();
      }
    }
  }

  // ---------------- SUBMENÚ ESTADÍSTICAS ----------------
  Future<void> _menuEstadisticas() async {
    try {
      final stats = await _statsService.calcularEstadisticas();
      print('\n--- ESTADÍSTICAS DE LIBRARYHUB ---');
      print(
        'Total préstamos: ${stats['totalPrestamos']} '
        '(Activos: ${stats['activos']}, Devueltos: ${stats['devueltos']}, Retrasados: ${stats['retrasados']})',
      );
      print(
        'Disponibilidad: ${stats['stockDisponible']}/${stats['stockTotal']} '
        '(${(stats['porcentajeDisponible'] as double).toStringAsFixed(1)}%)',
      );
      print('Categorías únicas: ${stats['categoriasUnicas']}');
      print('Top libros más prestados:');
      for (final top in stats['topLibros'] as List<String>) {
        print('  - $top');
      }
    } catch (e) {
      print('  [Error]: $e');
    }
    InputUtils.pausar();
  }
}
