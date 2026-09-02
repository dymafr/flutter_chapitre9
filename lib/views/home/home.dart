import 'package:flutter/material.dart';
import '../widgets/city_card.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Map<String, Object>> cities = [
    {'name': 'Paris', 'image': 'assets/images/paris.jpg', 'checked': false},
    {'name': 'Lyon', 'image': 'assets/images/lyon.jpg', 'checked': false},
    {'name': 'Nice', 'image': 'assets/images/nice.jpg', 'checked': false},
  ];

  void switchChecked(Map<String, Object> city) {
    final index = cities.indexOf(city);
    setState(() {
      cities[index]['checked'] = !(cities[index]['checked'] as bool);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.home),
        title: const Text('Dyma Trip'),
        actions: const <Widget>[Icon(Icons.more_vert)],
      ),
      body: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: cities
              .map(
                (city) => CityCard(
                  name: city['name'] as String,
                  image: city['image'] as String,
                  checked: city['checked'] as bool,
                  updateChecked: () => switchChecked(city),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
