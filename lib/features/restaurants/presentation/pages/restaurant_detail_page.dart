import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../core/constanst/app_colors.dart';
import '../../../restaurants/data/repositories/restaurant_repository_impl.dart';

class RestaurantDetailPage extends StatelessWidget {
  final int id;
  final String name;
  final String note;
  final String? photoPath;
  final double lat;
  final double lng;

  const RestaurantDetailPage({
    super.key,
    required this.id,
    required this.name,
    required this.note,
    this.photoPath,
    required this.lat,
    required this.lng,
  });

  @override
  Widget build(BuildContext context) {
    final repository = RestaurantRepositoryImpl();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalles"),
        backgroundColor: AppColors.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.white),
            onPressed: () => _showDeleteDialog(context, repository),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (photoPath != null && File(photoPath!).existsSync())
              Image.file(
                File(photoPath!),
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              )
            else
              Container(
                width: double.infinity,
                height: 300,
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported, size: 100),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Nota:",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    note.isNotEmpty ? note : "Sin nota",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Ubicación:",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Lat: $lat, Lng: $lng",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, RestaurantRepositoryImpl repository) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Eliminar restaurante"),
          content: const Text("¿Estás seguro de que deseas eliminar este restaurante?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text("Cancelar"),
            ),
            TextButton(
              onPressed: () async {
                try {
                  await repository.deleteRestaurant(id);
                  if (!context.mounted) return;
                  Navigator.pop(dialogContext); // Cierra el diálogo
                  Navigator.pop(context, true); // Vuelve a la lista y señala cambio
                } catch (e) {
                  if (!context.mounted) return;
                  Navigator.pop(dialogContext);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Error al eliminar: $e")),
                  );
                }
              },
              child: const Text("Eliminar", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
