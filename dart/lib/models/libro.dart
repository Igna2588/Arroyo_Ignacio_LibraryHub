class Libro {
  final int? id;
  final String titulo;
  final String autor;
  final String? isbn;
  final int anioPublicacion;
  final String? categoria;
  final int stockTotal;
  final int stockDisponible;
  final DateTime? createdAt;

  Libro({
    this.id,
    required this.titulo,
    required this.autor,
    required this.anioPublicacion,
    this.isbn,
    this.categoria,
    this.stockTotal = 1,
    this.stockDisponible = 1,
    this.createdAt,
  });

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

  Map<String, dynamic> toJson() {
    return {
      'titulo': titulo,
      'autor': autor,
      'anio_publicacion': anioPublicacion,
      'isbn': isbn,
      'categoria': categoria,
      'stock_total': stockTotal,
      'stock_disponible': stockDisponible,
    };
  }

  @override
  String toString() {
    return '[$id] $titulo - $autor | Disp: $stockDisponible/$stockTotal';
  }
}
