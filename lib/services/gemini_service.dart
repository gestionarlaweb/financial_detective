import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  final String apiKey;
  late GenerativeModel _model;

  GeminiService(this.apiKey) {
    _model = GenerativeModel(
      model: 'gemini-2.0-flash', // El modelo que confirmaste
      apiKey: apiKey,
    );
  }

  Future<String> analyzeExpense(Uint8List imageBytes) async {
    final prompt =
        "Analiza la imagen. Responde SOLO un JSON: "
        "{\"precio\": 0.0, \"producto\": \"nombre\", \"veredicto\": \"consejo corto\"}";

    final content = [
      Content.multi([TextPart(prompt), DataPart('image/jpeg', imageBytes)]),
    ];

    final response = await _model.generateContent(content);
    return response.text ?? "";
  }
}
