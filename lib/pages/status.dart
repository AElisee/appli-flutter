import 'package:flutter/material.dart';

class StatusPage extends StatelessWidget {
  const StatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(child: Text("Status")),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            heroTag: "edit",
            onPressed: () {
              // TODO: ouvrir l'écran d'écriture de status texte
            },
            child: const Icon(Icons.edit),
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            heroTag: "camera",
            onPressed: () {
              // TODO: ouvrir l'appareil photo pour un status image
            },
            child: const Icon(Icons.camera_alt),
          ),
        ],
      ),
    );
  }
}