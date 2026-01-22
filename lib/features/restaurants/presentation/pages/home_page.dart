import 'package:flutter/material.dart';
import 'restaurant_list_page.dart';
import 'nearby_restaurants_page.dart';
import 'add_restaurant_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  final List<Widget> _pages = const [
    RestaurantListPage(),
    NearbyRestaurantsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resto Tracker"),
        centerTitle: true,
      ),

      body: _pages[_index],

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddRestaurantPage()),
          );
        },
        child: const Icon(Icons.add),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (value) {
          setState(() {
            _index = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: "Restaurantes",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: "Cerca de mí",
          ),
        ],
      ),
    );
  }
}
