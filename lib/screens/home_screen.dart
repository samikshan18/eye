import 'package:flutter/material.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';
import 'upload_screen.dart'; // Will implement next

import 'dart:async';
import 'dart:math';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _eyeHeight = 120;
  Alignment _pupilAlignment = Alignment.center;
  Timer? _blinkTimer;
  Timer? _gazeTimer;

  @override
  void initState() {
    super.initState();
    _startBlinking();
    _startGazing();
  }

  @override
  void dispose() {
    _blinkTimer?.cancel();
    _gazeTimer?.cancel();
    super.dispose();
  }

  void _startBlinking() {
    _blinkTimer = Timer.periodic(const Duration(milliseconds: 3000), (timer) {
      _blink();
    });
  }

  void _blink() async {
    if (!mounted) return;
    setState(() => _eyeHeight = 20); // Close eye
    await Future.delayed(const Duration(milliseconds: 150));
    if (!mounted) return;
    setState(() => _eyeHeight = 120); // Open eye
  }

  void _startGazing() {
    // Random gaze every 2-4 seconds
    final random = Random();
    _gazeTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!mounted) return;
      // Random alignment between -0.5 and 0.5 to keep pupil somewhat contained
      final x = (random.nextDouble() * 1.0) - 0.5;
      final y = (random.nextDouble() * 1.0) - 0.5;
      setState(() {
        _pupilAlignment = Alignment(x, y);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              // Header
              const Text(
                'EYESENSE\nDETECTION\nSYSTEM',
                style: TextStyle(
                  fontSize: 40,
                  height: 0.9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.5,
                  color: AppColors.outline,
                ),
              ),
              const Spacer(),
              // Hero Graphic (Animated Eye)
              Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 200,
                  height: _eyeHeight,
                  curve: Curves.easeOut,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(width: 4),
                    borderRadius: BorderRadius.circular(60),
                    boxShadow: const [
                      BoxShadow(offset: Offset(6, 6), color: Colors.black),
                    ],
                  ),
                  child: AnimatedAlign(
                    duration: const Duration(milliseconds: 400),
                    alignment: _pupilAlignment,
                    curve: Curves.easeOutBack,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.electricBlue,
                        shape: BoxShape.circle,
                        border: Border.all(width: 3),
                      ),
                      child: Center(
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),

              // Primary Button
              NeoButton(
                text: "Start Detection",
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const UploadScreen()),
                  );
                },
                color: AppColors.softYellow,
                height: 64,
              ),
              const SizedBox(height: 24),

              // Secondary Buttons
              Row(
                children: [
                  Expanded(
                    child: NeoButton(
                      text: "About",
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => Dialog(
                            backgroundColor: Colors.transparent,
                            child: NeoContainer(
                              color: Colors.white,
                              width: double.infinity,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        "ABOUT",
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.close),
                                        onPressed: () => Navigator.pop(context),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  const Text(
                                    "EyeSense Detection System uses advanced computer vision to help identify potential eye conditions early. Our goal is to make eye health monitoring accessible to everyone.",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      color: Colors.white,
                      height: 48,
                      borderRadius: 24, // Pill shape
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: NeoButton(
                      text: "Instructions",
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => Dialog(
                            backgroundColor: Colors.transparent,
                            child: NeoContainer(
                              color: Colors.white,
                              width: double.infinity,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        "INSTRUCTIONS",
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.close),
                                        onPressed: () => Navigator.pop(context),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  const Text(
                                    "1. Tap 'Start Detection'.\n2. Align your eye within the frame.\n3. Capture the image.\n4. View the analysis results.",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      height: 1.6,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      color: Colors.white,
                      height: 48,
                      borderRadius: 24, // Pill shape
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
