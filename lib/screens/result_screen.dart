import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

class ResultScreen extends StatefulWidget {
  final File imageFile;

  const ResultScreen({super.key, required this.imageFile});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  // Mock Data
  late String _condition;
  late String _description;
  late double _confidence;
  late Color _conditionColor;

  final List<Map<String, dynamic>> _mockConditions = [
    {
      "condition": "Normal",
      "description":
          "Your eyes appear healthy. No signs of infection or dryness detected.",
      "color": AppColors.mint,
    },
    {
      "condition": "Dry Eye",
      "description":
          "Symptoms suggest dry eyes. Consider using artificial tears and taking breaks from screens.",
      "color": AppColors.softYellow,
    },
    {
      "condition": "Red Eye",
      "description":
          "Redness detected. This could be due to irritation, allergies, or fatigue.",
      "color": AppColors.coralRed,
    },
    {
      "condition": "Infection",
      "description":
          "Possible infection detected. Please consult an ophthalmologist for a checkup.",
      "color": AppColors.coralRed,
    },
  ];

  @override
  void initState() {
    super.initState();
    _analyzeImage();
  }

  void _analyzeImage() {
    // Random mock analysis
    final random = Random();
    final result = _mockConditions[random.nextInt(_mockConditions.length)];

    setState(() {
      _condition = result['condition'];
      _description = result['description'];
      _conditionColor = result['color'];
      _confidence = 0.85 + (random.nextDouble() * 0.14); // 0.85 to 0.99
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "RESULTS",
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: Container(color: AppColors.outline, height: 3.0),
        ),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image Display
              NeoContainer(
                padding: EdgeInsets.zero,
                child: SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: Image.file(widget.imageFile, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 24),

              // Result Card
              NeoContainer(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "DETECTED CONDITION",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _condition.toUpperCase(),
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: _conditionColor == AppColors.coralRed
                                ? Colors.red[700]
                                : Colors.black,
                          ),
                        ),

                        // Confidence Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.electricBlue,
                            border: Border.all(width: 2),
                            boxShadow: const [
                              BoxShadow(
                                offset: Offset(2, 2),
                                color: Colors.black,
                              ),
                            ],
                          ),
                          child: Text(
                            "${(_confidence * 100).toStringAsFixed(1)}%",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    const Divider(color: Colors.black, thickness: 2),
                    const SizedBox(height: 16),

                    Text(
                      _description,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    NeoButton(
                      text: "More Info",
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
                                      const Flexible(
                                        child: Text(
                                          "PREVENTIVE MEASURES",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w900,
                                          ),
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
                                    "• Maintain good eye hygiene.\n• Take regular breaks from screens (20-20-20 rule).\n• Protect eyes from UV light.",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      height: 1.6,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  const Divider(
                                    color: Colors.black,
                                    thickness: 2,
                                  ),
                                  const SizedBox(height: 16),
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppColors.coralRed.withOpacity(
                                        0.2,
                                      ),
                                      border: Border.all(
                                        color: AppColors.coralRed,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.warning_amber_rounded,
                                          color: Colors.black,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            "If symptoms persist or worsen, please consult an ophthalmologist immediately.",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      color: AppColors.electricBlue,
                      height: 40,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Actions
              NeoButton(
                text: "Scan Another Image",
                onPressed: () {
                  Navigator.of(context).pop();
                },
                color: AppColors.softYellow,
                height: 60,
              ),
              const SizedBox(height: 16),
              NeoButton(
                text: "Go Home",
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                color: Colors.white,
                height: 60,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
