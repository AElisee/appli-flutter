import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: const Icon(
                Icons.person,
                size: 50,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              "Nom Prénom",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              "exemple@email.com",
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          const SizedBox(height: 24),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text("Modifier le profil"),
            onTap: () {
              // TODO: ouvrir l'écran de modification du profil
            },
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text("Numéro de téléphone"),
            onTap: () {
              // TODO: ouvrir l'écran de modification du numéro
            },
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("À propos"),
            onTap: () {
              // TODO: ouvrir l'écran "À propos"
            },
          ),
        ],
      ),
    );
  }
}
