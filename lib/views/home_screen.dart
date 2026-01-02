import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../viewmodels/detective_provider.dart';
import 'widgets/detective_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _obtenerImagen(BuildContext context, ImageSource source) async {
    final picker = ImagePicker();
    final provider = Provider.of<DetectiveProvider>(context, listen: false);

    final XFile? image = await picker.pickImage(
      source: source,
      imageQuality:
          80, // Optimizamos para no enviar bytes innecesarios a Gemini
    );

    if (image != null) {
      final bytes = await image.readAsBytes();
      await provider.analizarImagen(bytes);
    }
  }

  void _mostrarOpciones(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.orangeAccent),
              title: const Text(
                "Cámara",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
                _obtenerImagen(context, ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.photo_library,
                color: Colors.orangeAccent,
              ),
              title: const Text(
                "Galería",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
                _obtenerImagen(context, ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DetectiveProvider>();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "THE FINANCIAL DETECTIVE",
          style: TextStyle(
            fontFamily: 'Courier',
            fontWeight: FontWeight.bold,
            color: Colors.white38,
            fontSize: 16,
            letterSpacing: 1.5,
          ),
        ),
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.delete_sweep,
              color: Color.fromARGB(255, 173, 109, 109),
            ),
            onPressed: () => provider.borrarHistorial(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              if (provider.isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: CircularProgressIndicator(
                      color: Colors.orangeAccent,
                    ),
                  ),
                ),

              if (provider.ultimoGasto != null && !provider.isLoading)
                DetectiveWidgets.buildResultCard(provider.ultimoGasto!),

              const SizedBox(height: 20),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "HISTORIAL DE SOSPECHAS",
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 12,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const Divider(color: Colors.white12),
              DetectiveWidgets.buildHistoryList(provider),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.orangeAccent,
        onPressed: () => _mostrarOpciones(context),
        label: const Text(
          "INTERROGAR OBJETO",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        icon: const Icon(Icons.search, color: Colors.black),
      ),
    );
  }
}
