import 'package:flutter/material.dart';
import '../../viewmodels/detective_provider.dart';
import '../../models/gasto_model.dart';

class DetectiveWidgets {
  static Widget buildResultCard(Gasto gasto) {
    return Card(
      color: const Color(0xFF1A1A1A),
      elevation: 8,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: gasto.esExcesivo ? Colors.red : Colors.greenAccent,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              gasto.producto.toUpperCase(),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "${gasto.precio.toStringAsFixed(2)} €",
              style: TextStyle(
                fontSize: 36,
                color: gasto.esExcesivo ? Colors.redAccent : Colors.greenAccent,
                fontWeight: FontWeight.w900,
              ),
            ),
            const Divider(color: Colors.white24, height: 30),
            Text(
              gasto.veredicto,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: Colors.white60,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildHistoryList(DetectiveProvider provider) {
    if (provider.historial.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20.0),
        child: Text(
          "No hay evidencias en el archivo, detective.",
          style: TextStyle(color: Colors.white38),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: provider.historial.length,
      itemBuilder: (context, index) {
        final gasto = provider.historial[index];

        return Dismissible(
          key: Key("${gasto.producto}_${index}"), // Clave única para Flutter
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            color: Colors.red.withOpacity(0.8),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (direction) {
            provider.eliminarGasto(index);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Evidencia de '${gasto.producto}' eliminada"),
              ),
            );
          },
          child: ListTile(
            leading: Icon(
              Icons.receipt_long,
              color: gasto.esExcesivo ? Colors.redAccent : Colors.white54,
            ),
            title: Text(
              gasto.producto,
              style: const TextStyle(color: Colors.white),
            ),
            subtitle: Text(
              gasto.veredicto,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white38),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "${gasto.precio.toStringAsFixed(2)} €",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: gasto.esExcesivo ? Colors.red : Colors.green,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: Colors.white24,
                    size: 18,
                  ),
                  onPressed: () => provider.eliminarGasto(index),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
