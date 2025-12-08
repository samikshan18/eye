import 'package:flutter/material.dart';
import '../theme/theme.dart';
import '../widgets/neo_progress_indicator.dart'; // import locally if not exported in widgets.dart yet
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _startLoading();
  }

  void _startLoading() async {
    for (int i = 0; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      if (mounted) {
        setState(() {
          _progress = i / 10;
        });
      }
    }
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.softYellow,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Eye Icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(width: 4),
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(offset: Offset(6, 6), color: Colors.black),
                  ],
                ),
                child: const Icon(
                  Icons.remove_red_eye_outlined,
                  size: 60,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'EYESENSE',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  height: 1.0,
                  letterSpacing: -1.0,
                ),
              ),
              const SizedBox(height: 60),
              NeoLinearProgressIndicator(
                value: _progress,
                color: AppColors.electricBlue,
              ),
              const SizedBox(height: 10),
              const Text(
                "LOADING...",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
