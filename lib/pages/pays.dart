import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class Pays extends StatefulWidget {
  const Pays({super.key});

  @override
  _PaysState createState() => _PaysState();
}

class _PaysState extends State<Pays> {
  final dio = Dio();

  List countries = [];

  @override
  void initState() {
    super.initState();
    getCountries();
  }

  getCountries() async {
    try {
      final response = await dio.get(
        'https://api.restcountries.com/countries/v5?limit=25',
        options: Options(
          headers: {
            'Authorization': 'Bearer rc_live_14b0e2ca3d6641b2ab700fd4d5e1e0f3',
          },
        ),
      );
      setState(() {
        countries = response.data['data']['objects'];
      });
      print(response.data['data']['objects']);
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pays'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              getCountries();
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: countries.length,
        itemBuilder: (context, index) {
          final country = countries[index];
          return ListTile(
            title: Text(country['names']?['common'] ?? 'Inconnu'),
            subtitle: Text(
              (country['capitals'] is List &&
                      (country['capitals'] as List).isNotEmpty)
                  ? country['capitals'][0]['name'] ?? 'Inconnu'
                  : 'Inconnu',
            ),
          );
        },
      ),
    );
  }
}
