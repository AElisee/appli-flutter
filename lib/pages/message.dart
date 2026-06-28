import 'package:flutter/material.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  State<MessagePage> createState() => StateMessagePage();
}

class StateMessagePage extends State<MessagePage> {
  Color _backgroundColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: ListView(
        children: [
          Center(
            child: Text(
              'Les boutons',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => {
              setState(() {
                _backgroundColor =
                    _backgroundColor == Colors.white
                        ? Colors.blue
                        : Colors.white;
              }),
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontSize: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            child: const Text("Bouton avec élevation"),
          ),
          OutlinedButton(
            onPressed: () => {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.blue, width: 2),
            ),
            child: const Text("Bouton avec contour"),
          ),
          TextButton(
            onPressed: () => {},
            style: TextButton.styleFrom(foregroundColor: Colors.blue),
            child: const Text("Bouton avec texte"),
          ),
          IconButton(onPressed: () => {}, icon: const Icon(Icons.thumb_up)),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
