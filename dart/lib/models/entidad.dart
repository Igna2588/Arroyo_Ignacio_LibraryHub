/// Clase abstracta base para todas las entidades de LibraryHub.
/// Demuestra abstracción y encapsulamiento en Dart.
abstract class Entidad {
  int? _id;

  Entidad({int? id}) : _id = id;

  // Getter y setter del atributo privado _id
  int? get id => _id;

  set id(int? nuevoId) {
    if (nuevoId != null && nuevoId <= 0) {
      throw ArgumentError('El ID debe ser un número positivo.');
    }
    _id = nuevoId;
  }

  /// Contrato obligatorio que cada subclase debe implementar
  /// para convertirse en un Mapa compatible con Supabase.
  Map<String, dynamic> toJson();
}
