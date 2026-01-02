import 'dart:convert';
import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/gasto_model.dart';

class GeminiService {
  final GenerativeModel _model;

  GeminiService(String apiKey)
    : _model = GenerativeModel(
        model: 'gemini-2.0-flash',
        apiKey: apiKey,
        generationConfig: GenerationConfig(
          responseMimeType: 'application/json',
        ),
        systemInstruction: Content.system(
          "Eres 'El Detective Financiero', un auditor sarcástico y tacaño. "
          "Analiza fotos de compras y responde ÚNICAMENTE en JSON: "
          "{"
          "  \"producto\": \"nombre\","
          "  \"precio\": 0.0,"
          "  \"juicio\": \"tu frase sarcástica\","
          "  \"es_excesivo\": true"
          "}",
        ),
      );

  Future<Gasto> analizarCompra(Uint8List imageBytes) async {
    try {
      final content = [
        Content.multi([
          DataPart('image/jpeg', imageBytes),
          TextPart("Analiza este gasto y sé despiadado."),
        ]),
      ];

      final response = await _model.generateContent(content);

      if (response.text == null) throw Exception("Respuesta vacía");

      final Map<String, dynamic> data = jsonDecode(response.text!);

      return Gasto.fromJson(data);
    } catch (e) {
      // CORRECCIÓN: El precio es 0.0 (double), no "0.0" (String)
      return Gasto(
        producto: "Error de Auditoría",
        precio: 0.0,
        veredicto:
            "Mi conexión es tan pobre como tu cuenta bancaria. Intenta de nuevo.",
        esExcesivo: true,
      );
    }
  }
}
