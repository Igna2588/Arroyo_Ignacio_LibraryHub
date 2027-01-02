class Usuario {
  final int? id;
  final String nombre;
  final String email;
  final String? telefono;
  final String estado;
  final DateTime? createdAt;

  Usuario({
    this.id,
    required this.nombre,
    required this.email,
    this.telefono,
    this.estado = 'activo',
    this.createdAt,
  });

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

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'email': email,
      'telefono': telefono,
      'estado': estado,
    };
  }

  @override
  String toString() {
    return '[$id] $nombre ($email) | Tel: ${telefono ?? '-'} | Estado: $estado';
  }
}
