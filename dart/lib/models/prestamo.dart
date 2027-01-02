import 'entidad.dart';

class Prestamo extends Entidad {
  final int libroId;
  final int usuarioId;
  final DateTime fechaPrestamo;
  final DateTime fechaVencimiento;
  final DateTime? fechaDevolucion;
  String _estado;
  final DateTime? createdAt;

  Prestamo({
    super.id,
    required this.libroId,
    required this.usuarioId,
    required this.fechaPrestamo,
    required this.fechaVencimiento,
    this.fechaDevolucion,
    String estado = 'activo',
    this.createdAt,
  }) : _estado = estado;

  // Getter y setter con validación para el estado del préstamo
  String get estado => _estado;

  set estado(String nuevoEstado) {
    final estadoLimpio = nuevoEstado.trim().toLowerCase();
    if (estadoLimpio != 'activo' &&
        estadoLimpio != 'devuelto' &&
        estadoLimpio != 'retrasado') {
      throw ArgumentError(
        'El estado "$nuevoEstado" no es válido. Usa "activo", "devuelto" o "retrasado".',
      );
    }
    _estado = estadoLimpio;
  }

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

  @override
  Map<String, dynamic> toJson() {
    return {
      'libro_id': libroId,
      'usuario_id': usuarioId,
      'fecha_prestamo': _formatearFecha(fechaPrestamo),
      'fecha_vencimiento': _formatearFecha(fechaVencimiento),
      'fecha_devolucion': fechaDevolucion != null
          ? _formatearFecha(fechaDevolucion!)
          : null,
      'estado': _estado,
    };
  }

  String _formatearFecha(DateTime fecha) {
    return fecha.toIso8601String().split('T').first;
  }

  @override
  String toString() {
    final devolucionTexto = fechaDevolucion != null
        ? _formatearFecha(fechaDevolucion!)
        : '-';
    return '[$id] Libro #$libroId -> Usuario #$usuarioId | '
        'Préstamo: ${_formatearFecha(fechaPrestamo)} | '
        'Vence: ${_formatearFecha(fechaVencimiento)} | '
        'Dev: $devolucionTexto | Estado: $_estado';
  }
}
