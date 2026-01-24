import 'package:flutter/material.dart';
import '../widgets/restaurant_card.dart';
import '../../data/repositories/restaurant_repository_impl.dart';
import 'restaurant_detail_page.dart';

class RestaurantListPage extends StatefulWidget {
  const RestaurantListPage({super.key});

  @override
  State<RestaurantListPage> createState() => RestaurantListPageState();
}

class RestaurantListPageState extends State<RestaurantListPage> {
  late final RestaurantRepositoryImpl _repository;

  @override
  void initState() {
    super.initState();
    _repository = RestaurantRepositoryImpl();
  }

  void refreshList() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurantes"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: refreshList,
          ),
        ],
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _repository.getAllRestaurants(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No hay restaurantes guardados"),
            );
          }

          final restaurants = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: restaurants.length,
            itemBuilder: (context, index) {
              final resto = restaurants[index] as Map<String, dynamic>;
              return RestaurantCard(
                name: resto['name'] ?? 'Sin nombre',
                note: resto['note'] ?? '',
                photoPath: resto['photoPath'],
                lat: resto['lat'] as double? ?? 0,
                lng: resto['lng'] as double? ?? 0,
                onTap: () async {
                  final shouldRefresh = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RestaurantDetailPage(
                        id: resto['id'] as int,
                        name: resto['name'] ?? 'Sin nombre',
                        note: resto['note'] ?? '',
                        photoPath: resto['photoPath'],
                        lat: resto['lat'] as double? ?? 0,
                        lng: resto['lng'] as double? ?? 0,
                      ),
                    ),
                  );
                  if (shouldRefresh == true) {
                    refreshList();
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
