import 'dart:io';
import 'package:flutter/material.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';
import '../services/api_service.dart';

class ResultScreen extends StatefulWidget {
  final File imageFile;

  const ResultScreen({super.key, required this.imageFile});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  String? _condition;
  String? _description;
  double? _confidence;
  Color? _conditionColor;
  Map<String, double>? _allPredictions;
  bool _isLoading = true;
  String? _errorMessage;

  final Map<String, Map<String, dynamic>> _conditionData = {
    "Cataract": {
      "description":
          "Cloudy area in the lens of the eye that leads to a decrease in vision.",
      "color": AppColors.softYellow,
    },
    "Conjunctivitis": {
      "description":
          "Inflammation or infection of the outer membrane of the eyeball and the inner eyelid.",
      "color": AppColors.coralRed,
    },
    "Eyelid": {
      "description":
          "Detection of potential issues or inflammation in the eyelid area.",
      "color": AppColors.coralRed,
    },
    "Normal": {
      "description":
          "Your eyes appear healthy. No significant conditions detected.",
      "color": AppColors.mint,
    },
    "Uveitis": {
      "description":
          "A form of eye inflammation that affects the middle layer of tissue in the eye wall (uvea).",
      "color": AppColors.coralRed,
    },
  };

  @override
  void initState() {
    super.initState();
    _analyzeImage();
  }

  Future<void> _analyzeImage() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await ApiService.predict(widget.imageFile);
      final prediction = result['prediction'] as String;
      final confidence = result['confidence'] as double;

      final data =
          _conditionData[prediction] ??
          {
            "description": "Condition detected, but details are unavailable.",
            "color": Colors.grey,
          };

      if (!mounted) return;
      setState(() {
        _condition = prediction;
        _description = data['description'];
        _conditionColor = data['color'];
        _confidence = confidence / 100.0; // API returns 0-100
        _allPredictions = (result['all_predictions'] as Map<String, dynamic>?)
            ?.map((key, value) => MapEntry(key, (value as num).toDouble()));
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString().replaceAll('Exception: ', '');
      });
    }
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

              if (_isLoading)
                NeoContainer(
                  color: Colors.white,
                  child: const Column(
                    children: [
                      CircularProgressIndicator(color: AppColors.electricBlue),
                      SizedBox(height: 16),
                      Text(
                        "ANALYZING EYE CONDITION...",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                )
              else if (_errorMessage != null)
                NeoContainer(
                  color: Colors.white,
                  child: Column(
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: AppColors.coralRed,
                        size: 48,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      NeoButton(
                        text: "Retry",
                        onPressed: _analyzeImage,
                        color: AppColors.electricBlue,
                        height: 40,
                      ),
                    ],
                  ),
                )
              else ...[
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
                          Flexible(
                            child: Text(
                              _condition?.toUpperCase() ?? "UNKNOWN",
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                color: _conditionColor == AppColors.coralRed
                                    ? Colors.red[700]
                                    : Colors.black,
                              ),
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
                              "${((_confidence ?? 0) * 100).toStringAsFixed(1)}%",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),
                      const Divider(color: Colors.black, thickness: 2),
                      const SizedBox(height: 16),

                      Text(
                        _description ?? "",
                        style: const TextStyle(
                          fontSize: 18,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // All Predictions Section
                      if (_allPredictions != null) ...[
                        const Text(
                          "PROBABILITY BREAKDOWN",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ..._allPredictions!.entries.map((entry) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 120,
                                  child: Text(
                                    entry.key,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 12,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      border: Border.all(width: 1),
                                    ),
                                    child: FractionallySizedBox(
                                      alignment: Alignment.centerLeft,
                                      widthFactor: entry.value / 100,
                                      child: Container(
                                        color: entry.key == _condition
                                            ? _conditionColor
                                            : AppColors.electricBlue
                                                  .withOpacity(0.5),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                SizedBox(
                                  width: 45,
                                  child: Text(
                                    "${entry.value.toStringAsFixed(1)}%",
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        const SizedBox(height: 16),
                      ],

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
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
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
                                          onPressed: () =>
                                              Navigator.pop(context),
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

                const SizedBox(height: 24),

                // Disclaimer
                NeoContainer(
                  color: AppColors.mint.withOpacity(0.8),
                  child: const Text(
                    "Note: The data might not be as accurate; it may be due to the lack of images for training or similar factors. Always consult a professional for medical advice.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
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
