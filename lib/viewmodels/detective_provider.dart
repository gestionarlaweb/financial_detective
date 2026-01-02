import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import '../services/gemini_service.dart';
import '../models/gasto_model.dart';

class DetectiveProvider with ChangeNotifier {
  final GeminiService _geminiService;

  Gasto? _ultimoGasto;
  bool _isLoading = false;
  final List<Gasto> _historial = [];

  DetectiveProvider(this._geminiService);

  Gasto? get ultimoGasto => _ultimoGasto;
  bool get isLoading => _isLoading;
  List<Gasto> get historial => _historial;

  Future<void> analizarImagen(Uint8List imageBytes) async {
    _isLoading = true;
    _ultimoGasto = null;
    notifyListeners();

    try {
      final Gasto resultado = await _geminiService.analizarCompra(imageBytes);
      _ultimoGasto = resultado;
      _historial.insert(0, resultado);

      if (resultado.esExcesivo) {
        await _activarAlertaTactica();
      }
    } catch (e) {
      debugPrint("Error en el DetectiveProvider: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ELIMINACIÓN INDIVIDUAL
  void eliminarGasto(int index) {
    if (index >= 0 && index < _historial.length) {
      _historial.removeAt(index);
      notifyListeners();
    }
  }

  void borrarHistorial() {
    _historial.clear();
    _ultimoGasto = null;
    notifyListeners();
  }

  Future<void> _activarAlertaTactica() async {
    final bool? tieneVibrador = await Vibration.hasVibrator();
    if (tieneVibrador == true) {
      Vibration.vibrate(
        pattern: [0, 500, 200, 500],
        intensities: [0, 128, 0, 255],
      );
    }
  }
}
