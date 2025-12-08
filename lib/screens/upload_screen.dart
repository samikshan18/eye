import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';
import 'result_screen.dart'; // Will implement next

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error picking image: $e')));
    }
  }

  void _analyzeImage() {
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select or capture an image first!'),
          backgroundColor: AppColors.coralRed,
        ),
      );
      return;
    }

    // Navigate to result screen with the image
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => ResultScreen(imageFile: _image!)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "UPLOAD IMAGE",
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: Container(color: AppColors.outline, height: 3.0),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Image Preview Area
            Expanded(
              child: NeoContainer(
                color: Colors.white,
                width: double.infinity,
                padding: EdgeInsets.zero,
                child: _image != null
                    ? Image.file(
                        _image!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image_not_supported_outlined,
                              size: 64,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 16),
                            Text(
                              "No Image Selected",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 24),

            // Upload Buttons
            Row(
              children: [
                Expanded(
                  child: NeoButton(
                    text: "Gallery",
                    onPressed: () => _pickImage(ImageSource.gallery),
                    color: AppColors.softYellow,
                    height: 80,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: NeoButton(
                    text: "Camera",
                    onPressed: () => _pickImage(ImageSource.camera),
                    color: AppColors.mint,
                    height: 80,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Analyze Button
            NeoButton(
              text: "ANALYZE IMAGE",
              onPressed: _analyzeImage,
              color: AppColors.electricBlue,
              textColor: AppColors.outline,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
