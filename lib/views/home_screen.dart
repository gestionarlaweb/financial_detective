import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../viewmodels/detective_provider.dart';
import 'widgets/detective_widgets.dart'; // Importamos los widgets

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DetectiveProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("🕵️ The Financial Detective"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => provider.borrarHistorial(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            DetectiveWidgets.buildBudgetCard(provider),
            const SizedBox(height: 20),

            if (provider.isLoading)
              const CircularProgressIndicator()
            else if (provider.ultimoGasto != null)
              DetectiveWidgets.buildResultCard(provider.ultimoGasto!),

            const SizedBox(height: 30),
            DetectiveWidgets.buildHistoryList(provider),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final img = await ImagePicker().pickImage(source: ImageSource.camera);
          if (img != null) provider.analizarImagen(await img.readAsBytes());
        },
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}
