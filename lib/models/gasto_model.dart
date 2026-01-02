class Gasto {
  final String producto;
  final double precio;
  final String veredicto;
  final bool esExcesivo; // Variable declarada

  Gasto({
    required this.producto,
    required this.precio,
    required this.veredicto,
    required this.esExcesivo, // CORREGIDO: ahora coincide exactamente
  });

  /// Factory para convertir el JSON de Gemini en un objeto Gasto.
  factory Gasto.fromJson(Map<String, dynamic> json) {
    return Gasto(
      producto: json['producto'] as String? ?? 'Objeto desconocido',
      precio: (json['precio'] as num? ?? 0.0).toDouble(),
      // Mapeamos 'juicio' del JSON a 'veredicto' para tu UI
      veredicto:
          json['juicio'] as String? ??
          json['veredicto'] as String? ??
          'El auditor no tiene palabras para este gasto.',
      // Mapeamos 'es_excesivo' del JSON a 'esExcesivo'
      esExcesivo: json['es_excesivo'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'producto': producto,
      'precio': precio,
      'veredicto': veredicto,
      'es_excesivo': esExcesivo,
    };
  }
}
