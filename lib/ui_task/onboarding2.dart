
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'onboarding3.dart';

class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({
    super.key,
    this.onNext,
    this.onSkip,
  });

  final VoidCallback? onNext;
  final VoidCallback? onSkip;

  Color _getColor(String color) {
    return Color(
      int.parse(color.replaceFirst('#', 'FF'), radix: 16),
    );
  }

  Widget _inactiveDot() {
    return Container(
      width: 6,
      height: 6,
      decoration: const BoxDecoration(
        color: Color(0xFFD4D4D8),
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: rootBundle.loadString('lib/data/ui_data.json'),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: Text('Unable to load onboarding data'),
            ),
          );
        }

        final Map<String, dynamic> jsonData =
        jsonDecode(snapshot.data!);

        final Map<String, dynamic> data =
        jsonData['onboarding2'];

        final Color primaryColor =
        _getColor(data['backgroundColor']);

        const Color sheetColor = Color(0xFFF4F8FB);
        const Color headingColor = Color(0xFF18181B);
        const Color descriptionColor = Color(0xFF52525B);
        const Color skipColor = Color(0xFF71717A);

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: primaryColor,
            statusBarIconBrightness: Brightness.light,
            systemNavigationBarColor: sheetColor,
            systemNavigationBarIconBrightness: Brightness.dark,
          ),
          child: Scaffold(
            backgroundColor: primaryColor,
            body: Column(
              children: [
                // Top illustration section
                SizedBox(
                  height: 420,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 420,
                        color: primaryColor,
                      ),
                      Positioned(
                        top: 132,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Image.asset(
                            data['image'],
                            width: 230,
                            height: 288,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Bottom sheet
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: sheetColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                    padding: const EdgeInsets.only(
                      top: 32,
                      left: 20,
                      right: 20,
                      bottom: 32,
                    ),
                    child: Column(
                      children: [
                        // Page indicators
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _inactiveDot(),
                            const SizedBox(width: 6),
                            Container(
                              width: 18,
                              height: 6,
                              decoration: BoxDecoration(
                                color: primaryColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            const SizedBox(width: 6),
                            _inactiveDot(),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Heading
                        SizedBox(
                          width: 350,
                          height: 30,
                          child: Text(
                            data['title'],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                              height: 1.5,
                              color: headingColor,
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Description
                        SizedBox(
                          width: 350,
                          height: 36,
                          child: Text(
                            data['description'],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              height: 1.5,
                              color: descriptionColor,
                            ),
                          ),
                        ),

                        const Spacer(),

                        // Next button
                        SizedBox(
                          width: 350,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              if (onNext != null) {
                                onNext!();
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                    const Onboarding3Screen(),
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(0xFF004097),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                              ),
                              shape: const StadiumBorder(),
                            ),
                            child: Text(
                              data['nextButton'],
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Skip button
                        SizedBox(
                          height: 18,
                          child: TextButton(
                            onPressed: onSkip,
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                              foregroundColor: skipColor,
                            ),
                            child: const Text(
                              'Skip',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                height: 1.5,
                                decoration: TextDecoration.underline,
                                color: skipColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
