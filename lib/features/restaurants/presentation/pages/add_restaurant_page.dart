import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/constanst/app_colors.dart';
import '../../domain/repositories/restaurant_repository.dart';
import '../../../../services/camera/camera_service.dart';
import '../../data/repositories/restaurant_repository_impl.dart';

class AddRestaurantPage extends StatefulWidget {
  const AddRestaurantPage({super.key});

  @override
  State<AddRestaurantPage> createState() => _AddRestaurantPageState();
}

class _AddRestaurantPageState extends State<AddRestaurantPage> {
  final _nameCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  final CameraService _cameraService = CameraService();
  late final RestaurantRepository _repository;

  File? _photo;

  @override
  void initState() {
    super.initState();
    _repository = RestaurantRepositoryImpl();
  }

  @override
  void dispose() {
    _cameraService.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_nameCtrl.text.isEmpty || _photo == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Falta nombre o foto")),
      );
      return;
    }

    // Obtener ubicación actual
    double lat = 0, lng = 0;
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      lat = position.latitude;
      lng = position.longitude;
    } catch (e) {
      debugPrint("Error al obtener ubicación: $e");
    }

    await _repository.createRestaurant(
      name: _nameCtrl.text,
      note: _noteCtrl.text,
      photoPath: _photo!.path,
      lat: lat,
      lng: lng,
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Restaurante guardado")),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agregar restaurante")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                hintText: "Nombre del restaurante",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteCtrl,
              decoration: const InputDecoration(
                hintText: "Nota",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () async {
                final image = await _cameraService.takePhoto();
                if (image != null) {
                  setState(() => _photo = image);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
              icon: const Icon(Icons.camera_alt),
              label: const Text("Tomar foto de la carta"),
            ),
            const SizedBox(height: 16),
            if (_photo != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(_photo!, height: 180, fit: BoxFit.cover),
              ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
              icon: const Icon(Icons.save),
              label: const Text("Guardar restaurante"),
            ),
          ],
        ),
      ),
    );
  }
}
