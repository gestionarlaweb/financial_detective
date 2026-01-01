class Gasto {
  final String id;
  final String producto;
  final double precio;
  final String moneda;
  final String veredicto;
  final DateTime fecha;
  final String? imagePath; // Para guardar la referencia a la foto

  Gasto({
    required this.id,
    required this.producto,
    required this.precio,
    this.moneda = 'EUR',
    required this.veredicto,
    required this.fecha,
    this.imagePath,
  });

  // Constructor "Factory" para convertir el JSON de Gemini en un objeto Gasto
  factory Gasto.fromJson(Map<String, dynamic> json, {String? path}) {
    return Gasto(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      producto: json['producto'] ?? 'Desconocido',
      precio: (json['precio'] as num).toDouble(),
      moneda: json['moneda'] ?? 'EUR',
      veredicto: json['veredicto'] ?? 'Sin comentarios',
      fecha: DateTime.now(),
      imagePath: path,
    );
  }

  // Útil si luego quieres guardar el historial en LocalStorage o base de datos
  Map<String, dynamic> toJson() => {
    'id': id,
    'producto': producto,
    'precio': precio,
    'moneda': moneda,
    'veredicto': veredicto,
    'fecha': fecha.toIso8601String(),
    'imagePath': imagePath,
  };
}
