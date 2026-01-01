import 'package:flutter/material.dart';
import '../../viewmodels/detective_provider.dart';
import '../../models/gasto_model.dart';

class DetectiveWidgets {
  static Widget buildBudgetCard(DetectiveProvider provider) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.orange),
            const SizedBox(width: 10),
            const Text("Límite: "),
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(suffixText: "€"),
                onChanged: (val) => provider.setBudget(val),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildResultCard(Gasto gasto) {
    return Card(
      color: Colors.blueGrey[900],
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              gasto.producto.toUpperCase(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              "${gasto.precio} €",
              style: const TextStyle(fontSize: 32, color: Colors.greenAccent),
            ),
            const Divider(),
            Text(
              gasto.veredicto,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildHistoryList(DetectiveProvider provider) {
    if (provider.historial.isEmpty) return const Text("No hay registros.");

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: provider.historial.length,
      itemBuilder: (context, index) {
        final gasto = provider.historial[index];
        return ListTile(
          leading: const Icon(Icons.receipt_long),
          title: Text(gasto.producto),
          subtitle: Text(gasto.veredicto),
          trailing: Text(
            "${gasto.precio} €",
            style: TextStyle(
              color: gasto.precio > provider.budget ? Colors.red : Colors.green,
            ),
          ),
        );
      },
    );
  }
}
