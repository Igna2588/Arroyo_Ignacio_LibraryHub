import 'package:dart/models/libro.dart';
import 'package:dart/models/usuario.dart';
import 'package:test/test.dart';

void main() {
  test('Libro valida el stock disponible correctamente', () {
    final libro = Libro(
      id: 1,
      titulo: 'El Quijote',
      autor: 'Cervantes',
      anioPublicacion: 1605,
      stockTotal: 3,
      stockDisponible: 2,
    );

    expect(libro.stockDisponible, 2);
    expect(() => libro.stockDisponible = 5, throwsArgumentError);
    expect(() => libro.stockDisponible = -1, throwsArgumentError);
  });

  test('Usuario valida el estado correctamente', () {
    final usuario = Usuario(
      id: 1,
      nombre: 'Ignacio',
      email: 'ignacio@libraryhub.com',
      estado: 'activo',
    );

    expect(usuario.estado, 'activo');
    expect(() => usuario.estado = 'invalido', throwsArgumentError);
  });
}
