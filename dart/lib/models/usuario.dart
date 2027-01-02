import 'entidad.dart';

class Usuario extends Entidad {
  final String nombre;
  final String email;
  final String? telefono;
  String _estado;
  final DateTime? createdAt;

  Usuario({
    super.id,
    required this.nombre,
    required this.email,
    this.telefono,
    String estado = 'activo',
    this.createdAt,
  }) : _estado = estado;

  // Getter y setter con validación para el estado del usuario
  String get estado => _estado;

  set estado(String nuevoEstado) {
    final estadoLimpio = nuevoEstado.trim().toLowerCase();
    if (estadoLimpio != 'activo' && estadoLimpio != 'suspendido') {
      throw ArgumentError(
        'El estado "$nuevoEstado" no es válido. Usa "activo" o "suspendido".',
      );
    }
    _estado = estadoLimpio;
  }

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] as int?,
      nombre: json['nombre'] as String,
      email: json['email'] as String,
      telefono: json['telefono'] as String?,
      estado: json['estado'] as String? ?? 'activo',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'email': email,
      'telefono': telefono,
      'estado': _estado,
    };
  }

  @override
  String toString() {
    return '[$id] $nombre ($email) | Tel: ${telefono ?? '-'} | Estado: $_estado';
  }
}
