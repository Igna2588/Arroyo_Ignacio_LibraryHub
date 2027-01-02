class Prestamo {
  final int? id;
  final int libroId;
  final int usuarioId;
  final DateTime fechaPrestamo;
  final DateTime fechaVencimiento;
  final DateTime? fechaDevolucion;
  final String estado;
  final DateTime? createdAt;

  Prestamo({
    this.id,
    required this.libroId,
    required this.usuarioId,
    required this.fechaPrestamo,
    required this.fechaVencimiento,
    this.fechaDevolucion,
    this.estado = 'activo',
    this.createdAt,
  });

  factory Prestamo.fromJson(Map<String, dynamic> json) {
    return Prestamo(
      id: json['id'] as int?,
      libroId: json['libro_id'] as int,
      usuarioId: json['usuario_id'] as int,
      fechaPrestamo: DateTime.parse(json['fecha_prestamo'] as String),
      fechaVencimiento: DateTime.parse(json['fecha_vencimiento'] as String),
      fechaDevolucion: json['fecha_devolucion'] != null
          ? DateTime.parse(json['fecha_devolucion'] as String)
          : null,
      estado: json['estado'] as String? ?? 'activo',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'libro_id': libroId,
      'usuario_id': usuarioId,
      'fecha_prestamo': _formatearFecha(fechaPrestamo),
      'fecha_vencimiento': _formatearFecha(fechaVencimiento),
      'fecha_devolucion': fechaDevolucion != null
          ? _formatearFecha(fechaDevolucion!)
          : null,
      'estado': estado,
    };
  }

  String _formatearFecha(DateTime fecha) {
    return fecha.toIso8601String().split('T').first;
  }

  @override
  String toString() {
    final dev = fechaDevolucion != null ? _formatearFecha(fechaDevolucion!) : '-';
    return '[$id] Libro #$libroId -> Usuario #$usuarioId | '
        'Préstamo: ${_formatearFecha(fechaPrestamo)} | '
        'Vence: ${_formatearFecha(fechaVencimiento)} | '
        'Dev: $dev | Estado: $estado';
  }
}