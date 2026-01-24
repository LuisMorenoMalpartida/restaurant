import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import '../../data/repositories/restaurant_repository_impl.dart';

class NearbyPage extends StatefulWidget {
  const NearbyPage({super.key});

  @override
  State<NearbyPage> createState() => _NearbyPageState();
}

class _NearbyPageState extends State<NearbyPage> {
  late final RestaurantRepositoryImpl _repository;
  late GoogleMapController _mapController;
  final Set<Marker> _markers = {};
  LatLng _currentLocation = const LatLng(-12.0464, -77.0428); // Lima, Perú por defecto

  @override
  void initState() {
    super.initState();
    _repository = RestaurantRepositoryImpl();
    _loadMap();
  }

  Future<void> _loadMap() async {
    try {
      // Pedir permisos de ubicación
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }

      // Obtener ubicación actual
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      if (!mounted) return;
      setState(() {
        _currentLocation = LatLng(position.latitude, position.longitude);
      });

      // Cargar restaurantes y agregarlos como marcadores
      final restaurants = await _repository.getAllRestaurants();
      
      if (!mounted) return;
      
      final Set<Marker> markers = {};
      for (int i = 0; i < restaurants.length; i++) {
        final resto = restaurants[i] as Map<String, dynamic>;
        final lat = resto['lat'] as double? ?? -12.0464;
        final lng = resto['lng'] as double? ?? -77.0428;
        final name = resto['name'] as String? ?? 'Sin nombre';

        markers.add(
          Marker(
            markerId: MarkerId('restaurant_$i'),
            position: LatLng(lat, lng),
            infoWindow: InfoWindow(title: name),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueRed,
            ),
          ),
        );
      }

      // Agregar marcador de ubicación actual
      markers.add(
        Marker(
          markerId: const MarkerId('current_location'),
          position: _currentLocation,
          infoWindow: const InfoWindow(title: 'Mi ubicación'),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueBlue,
          ),
        ),
      );

      if (!mounted) return;
      setState(() {
        _markers.clear();
        _markers.addAll(markers);
      });
    } catch (e) {
      debugPrint("Error al cargar mapa: $e");
    }
  }

  @override
  void dispose() {
    if (_mapController != null) {
      _mapController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurantes Cercanos"),
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _currentLocation,
          zoom: 15,
        ),
        onMapCreated: (controller) {
          _mapController = controller;
        },
        markers: _markers,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
      ),
    );
  }
}
