import 'package:flutter/material.dart';
import 'package:appli/pages/appel.dart';
import 'package:appli/pages/communautes.dart';
import 'package:appli/pages/message.dart';
import 'package:appli/pages/status.dart';
import 'package:appli/widgets/app_drawer.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 1, 60, 108),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    ),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const MessagePage(),
    const StatusPage(),
    const CommunautesPage(),
    const AppelPage(),
  ];

  final List<String> _titles = [
    "Messagerie",
    "Status",
    "Communautées",
    "Appels",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: const Icon(Icons.menu),
        title: Text(_titles[_selectedIndex]),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
        elevation: 12,
        // backgroundColor: Theme.of(context).colorScheme.primary,
      ),

      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.grey.shade300, width: 1),
          ),
        ),
        child: NavigationBar(
          backgroundColor: Colors.white,
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(icon: Icon(Icons.message), label: "Messages"),
            NavigationDestination(
              icon: Icon(Icons.donut_large),
              label: "Status",
            ),
            NavigationDestination(
              icon: Icon(Icons.group),
              label: "Communautées",
            ),
            NavigationDestination(icon: Icon(Icons.call), label: "Appels"),
          ],
        ),
      ),
    );
  }
}
