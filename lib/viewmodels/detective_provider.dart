import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../models/gasto_model.dart';
import '../services/gemini_service.dart';
import '../utils/detective_utils.dart'; // Importamos la utilidad de vibración

class DetectiveProvider extends ChangeNotifier {
  final GeminiService _geminiService;

  // --- ESTADO ---
  double budget = 50.0;
  bool isLoading = false;
  List<Gasto> historial = [];
  Gasto? ultimoGasto;

  DetectiveProvider(this._geminiService);

  // --- ACCIONES ---

  void setBudget(String value) {
    budget = double.tryParse(value) ?? 50.0;
    notifyListeners(); // Notifica para que el historial cambie de color (rojo/verde)
  }

  Future<void> analizarImagen(Uint8List imageBytes) async {
    isLoading = true;
    ultimoGasto = null;
    notifyListeners();

    try {
      // 1. Llamada al servicio
      final rawResponse = await _geminiService.analyzeExpense(imageBytes);

      // 2. Limpieza de la respuesta de la IA
      final cleanJson = rawResponse
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();

      final Map<String, dynamic> data = jsonDecode(cleanJson);

      // 3. Creación del modelo
      final nuevoGasto = Gasto.fromJson(data);

      // 4. Actualización del estado
      ultimoGasto = nuevoGasto;
      historial.insert(0, nuevoGasto);

      // 5. Lógica de alerta delegada a Utils
      if (nuevoGasto.precio > budget) {
        DetectiveUtils.ejecutarAlertaExtrema();
      }
    } catch (e) {
      debugPrint("Error en DetectiveProvider: $e");
      // Opcional: Podrías setear un String error que la UI muestre
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void borrarHistorial() {
    historial.clear();
    ultimoGasto = null;
    notifyListeners();
  }
}
