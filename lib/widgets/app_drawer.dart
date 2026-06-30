import 'package:appli/pages/form.dart';
import 'package:appli/pages/pays.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:appli/pages/profil.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color.fromARGB(255, 1, 60, 108)),
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profil'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.star),
            title: const Text('Favoris'),
            onTap: () {
              Navigator.pop(context);
              // TODO: ouvrir la page Favoris
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Paramètres'),
            onTap: () {
              Navigator.pop(context);
              // TODO: ouvrir la page Paramètres
            },
          ),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text('Formulaire'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Formulaire()),
              );
              // TODO: ouvrir la page Paramètres
            },
          ),
          ListTile(
            leading: const Icon(Icons.abc),
            title: const Text('Pays'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Pays()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text('Quitter'),
            onTap: () {
              SystemNavigator.pop();
            },
          ),
        ],
      ),
    );
  }
}
