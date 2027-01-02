import 'entidad.dart';

class Libro extends Entidad {
  final String titulo;
  final String autor;
  final String? isbn;
  final int anioPublicacion;
  final String? categoria;
  final int stockTotal;
  int _stockDisponible;
  final DateTime? createdAt;

  Libro({
    super.id,
    required this.titulo,
    required this.autor,
    required this.anioPublicacion,
    this.isbn,
    this.categoria,
    this.stockTotal = 1,
    int stockDisponible = 1,
    this.createdAt,
  }) : _stockDisponible = stockDisponible;

  // Getter y setter con validación para el stock disponible
  int get stockDisponible => _stockDisponible;

  set stockDisponible(int nuevoStock) {
    if (nuevoStock < 0 || nuevoStock > stockTotal) {
      throw ArgumentError(
        'El stock disponible ($nuevoStock) debe estar entre 0 y $stockTotal.',
      );
    }
    _stockDisponible = nuevoStock;
  }

  factory Libro.fromJson(Map<String, dynamic> json) {
    return Libro(
      id: json['id'] as int?,
      titulo: json['titulo'] as String,
      autor: json['autor'] as String,
      anioPublicacion: json['anio_publicacion'] as int,
      isbn: json['isbn'] as String?,
      categoria: json['categoria'] as String?,
      stockTotal: json['stock_total'] as int? ?? 0,
      stockDisponible: json['stock_disponible'] as int? ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'titulo': titulo,
      'autor': autor,
      'anio_publicacion': anioPublicacion,
      'isbn': isbn,
      'categoria': categoria,
      'stock_total': stockTotal,
      'stock_disponible': _stockDisponible,
    };
  }

  @override
  String toString() {
    return '[$id] $titulo - $autor | Disp: $_stockDisponible/$stockTotal';
  }
}
