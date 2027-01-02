import 'package:dart/menu/menu_principal.dart';

Future<void> main() async {
  final menu = MenuPrincipal();
  await menu.iniciar();
}
