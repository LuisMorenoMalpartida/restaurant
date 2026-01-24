import 'dart:io';
import 'package:camera/camera.dart';
import 'package:path_provider/path_provider.dart';

class CameraService {
  CameraController? _controller;

  Future<File?> takePhoto() async {
    final cameras = await availableCameras();
    final camera = cameras.first;

    _controller = CameraController(camera, ResolutionPreset.medium);
    await _controller!.initialize();

    final picture = await _controller!.takePicture();

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');

    return File(picture.path).copy(file.path);
  }

  void dispose() {
    _controller?.dispose();
  }
}
