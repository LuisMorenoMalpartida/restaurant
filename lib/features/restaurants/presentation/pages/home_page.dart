import 'package:flutter/material.dart';
import 'package:resto_tracker/features/restaurants/presentation/pages/add_restaurant_page.dart';
import 'package:resto_tracker/features/restaurants/presentation/pages/nearby_page.dart';
import 'package:resto_tracker/features/restaurants/presentation/pages/restaurant_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;
  final GlobalKey<RestaurantListPageState> _listPageKey = GlobalKey();

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      RestaurantListPage(key: _listPageKey),
      const NearbyPage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Guardados",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: "Cerca de mí",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddRestaurantPage()),
          );
          // Recargar la lista cuando regresa
          _listPageKey.currentState?.refreshList();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
