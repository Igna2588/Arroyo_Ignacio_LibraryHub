import 'dart:io';

class InputUtils {
  /// Lee un texto obligatorio (no permite vacío).
  static String leerTextoObligatorio(String mensaje) {
    while (true) {
      stdout.write('$mensaje: ');
      final entrada = stdin.readLineSync()?.trim() ?? '';
      if (entrada.isNotEmpty) {
        return entrada;
      }
      print('  [!] Este campo no puede estar vacío. Inténtalo de nuevo.');
    }
  }

  /// Lee un texto opcional (si pulsas Enter, devuelve null).
  static String? leerTextoOpcional(String mensaje) {
    stdout.write('$mensaje (opcional, Enter para omitir): ');
    final entrada = stdin.readLineSync()?.trim() ?? '';
    return entrada.isEmpty ? null : entrada;
  }

  /// Lee un número entero válido con rango opcional.
  static int leerEntero(String mensaje, {int? min, int? max}) {
    while (true) {
      stdout.write('$mensaje: ');
      final entrada = stdin.readLineSync()?.trim() ?? '';
      final numero = int.tryParse(entrada);

      if (numero == null) {
        print('  [!] Debes introducir un número entero válido.');
        continue;
      }
      if (min != null && numero < min) {
        print('  [!] El número debe ser mayor o igual que $min.');
        continue;
      }
      if (max != null && numero > max) {
        print('  [!] El número debe ser menor o igual que $max.');
        continue;
      }
      return numero;
    }
  }

  /// Lee una fecha en formato YYYY-MM-DD.
  static DateTime leerFecha(String mensaje) {
    while (true) {
      stdout.write('$mensaje (YYYY-MM-DD): ');
      final entrada = stdin.readLineSync()?.trim() ?? '';
      final fecha = DateTime.tryParse(entrada);
      if (fecha != null) {
        return fecha;
      }
      print('  [!] Formato inválido. Ejemplo válido: 2027-01-15');
    }
  }

  /// Pausa la consola hasta que el usuario pulse Enter.
  static void pausar() {
    stdout.write('\nPulsa Enter para continuar...');
    stdin.readLineSync();
  }
}