import 'package:flutter/material.dart';

class RestaurantCard extends StatelessWidget {
  final String name;
  final String note;

  const RestaurantCard({
    super.key,
    required this.name,
    required this.note,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(
        title: Text(name),
        subtitle: Text(note),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
