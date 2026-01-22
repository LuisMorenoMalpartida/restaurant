import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../services/camera/camera_service.dart';

class AddRestaurantPage extends StatefulWidget {
  const AddRestaurantPage({super.key});

  @override
  State<AddRestaurantPage> createState() => _AddRestaurantPageState();
}

class _AddRestaurantPageState extends State<AddRestaurantPage> {
  final CameraService _cameraService = CameraService();
  File? _photo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agregar Restaurante")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // FOTO PREVIEW
            if (_photo != null) ...[
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: FileImage(_photo!),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],

            const Text("Nombre del restaurante"),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Ej. Pollos Don Tito",
              ),
            ),

            const SizedBox(height: 20),
            const Text("Nota"),
            const SizedBox(height: 8),
            TextField(
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Ej. Buen pollo a la brasa",
              ),
            ),

            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                final File? image = await _cameraService.takePhoto();
                if (image != null) {
                  setState(() {
                    _photo = image;
                  });
                }
              },
              icon: const Icon(Icons.camera_alt),
              label: const Text("Tomar foto de la carta"),
            ),

            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.save),
              label: const Text("Guardar restaurante"),
            ),
          ],
        ),
      ),
    );
  }
}
