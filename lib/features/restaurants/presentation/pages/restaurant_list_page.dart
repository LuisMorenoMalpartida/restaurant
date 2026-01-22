import 'package:flutter/material.dart';
import '../widgets/restaurant_card.dart';

class RestaurantListPage extends StatelessWidget {
  const RestaurantListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: const [
        RestaurantCard(
          name: "Ejemplo Restaurante",
          note: "Buen pollo a la brasa",
        ),
      ],
    );
  }
}
