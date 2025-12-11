// lib/presentation/pages/camera_page.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hakkilo/core/themes/app_colors.dart';
import 'package:hakkilo/core/themes/app_text_styles.dart';
import 'package:hakkilo/presentation/widgets/custom_bottom_navigation.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  late CameraController _cameraController;
  bool _isCameraInitialized = false;
  bool _isProcessing = false;
  bool _hasDetection = false;
  bool _isAdded = false;
  XFile? _capturedImage;

  // Mock data for detection
  final List<Map<String, String>> _mockDetections = [
    {'object': 'Lekki', 'translation': 'Arbre', 'image': 'tree,nature'},
    {'object': 'Nage', 'translation': 'Vache', 'image': 'cow,farm'},
    {'object': 'Mburu', 'translation': 'Pain', 'image': 'bread,food'},
    {'object': 'Naange', 'translation': 'Soleil', 'image': 'sun,sky'},
    {'object': 'Ndiyam', 'translation': 'Eau', 'image': 'water,drop'},
  ];

  Map<String, String>? _currentDetection;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  @override
  void dispose() {
    _cameraController.dispose();
    super.dispose();
  }

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      final firstCamera = cameras.first;

      _cameraController = CameraController(
        firstCamera,
        ResolutionPreset.high,
      );

      await _cameraController.initialize();

      if (mounted) {
        setState(() => _isCameraInitialized = true);
      }
    } catch (e) {
      debugPrint('Error initializing camera: $e');
    }
  }

  Future<void> _captureImage() async {
    if (!_isCameraInitialized || _isProcessing) return;

    setState(() => _isProcessing = true);

    try {
      final image = await _cameraController.takePicture();
      setState(() => _capturedImage = image);

      // Simulate AI processing
      await Future.delayed(const Duration(seconds: 1));

      // Get random mock detection
      final randomDetection = _mockDetections[
        DateTime.now().millisecond % _mockDetections.length
      ];

      setState(() {
        _currentDetection = randomDetection;
        _hasDetection = true;
        _isProcessing = false;
        _isAdded = false;
      });
    } catch (e) {
      debugPrint('Error capturing image: $e');
      setState(() => _isProcessing = false);
    }
  }

  Future<void> _pickImageFromGallery() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() => _capturedImage = image);

      // Simulate AI processing
      setState(() => _isProcessing = true);
      await Future.delayed(const Duration(seconds: 1));

      final randomDetection = _mockDetections[
        DateTime.now().millisecond % _mockDetections.length
      ];

      setState(() {
        _currentDetection = randomDetection;
        _hasDetection = true;
        _isProcessing = false;
        _isAdded = false;
      });
    }
  }

  void _addToVocabulary() {
    setState(() => _isAdded = true);

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        context.go('/vocabulary');
      }
    });
  }

  void _playAudio() {
    // TODO: Implement audio playback
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray900,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: Colors.black.withOpacity(0.5),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(LucideIcons.chevronLeft, color: Colors.white),
                    onPressed: () => context.go('/'),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Reconnaissance IA',
                    style: AppTextStyles.heading6.copyWith(color: Colors.white),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(LucideIcons.image, color: Colors.white),
                    onPressed: _pickImageFromGallery,
                  ),
                ],
              ),
            ),

            // Camera Preview
            Expanded(
              child: _buildCameraPreview(),
            ),

            // Capture Button
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: GestureDetector(
                onTap: _captureImage,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    LucideIcons.camera,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
            ),

            // Result Area
            if (_hasDetection && _currentDetection != null) ...[
              _buildResultCard(),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavigation(),
    );
  }

  Widget _buildCameraPreview() {
    if (_isProcessing) {
      return Container(
        color: AppColors.primary.withOpacity(0.2),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Analyse...',
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_hasDetection && _capturedImage != null) {
      return Container(
        color: Colors.black,
        child: Center(
          child: Image.file(
            File(_capturedImage!.path),
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        ),
      );
    }

    if (!_isCameraInitialized) {
      return Container(
        color: AppColors.gray800,
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(LucideIcons.camera, size: 64, color: AppColors.gray600),
              SizedBox(height: 16),
              Text(
                'Initialisation de la caméra...',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      );
    }

    return Stack(
      children: [
        CameraPreview(_cameraController),
        // Focus Frame
        Center(
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.accent,
                width: 4,
              ),
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Objet détecté',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _currentDetection!['object']!,
                        style: AppTextStyles.heading5.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _currentDetection!['translation']!,
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: _playAudio,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      LucideIcons.volume2,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isAdded ? null : _addToVocabulary,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isAdded
                    ? AppColors.success
                    : AppColors.accent,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_isAdded)
                    const Icon(LucideIcons.check, color: Colors.white, size: 20)
                  else
                    const Icon(LucideIcons.plus, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    _isAdded
                        ? '✓ Ajouté au vocabulaire'
                        : 'Ajouter au vocabulaire',
                    style: AppTextStyles.button.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                setState(() {
                  _hasDetection = false;
                  _capturedImage = null;
                  _currentDetection = null;
                  _isAdded = false;
                });
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                side: const BorderSide(color: AppColors.gray800),
              ),
              child: const Text('Nouvelle capture'),
            ),
          ],
        ),
      ),
    );
  }
}
