
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'LockedExamModeScreen.dart';

class FinalExamIntroScreen extends StatefulWidget {
  const FinalExamIntroScreen({super.key});

  @override
  State<FinalExamIntroScreen> createState() =>
      _FinalExamIntroScreenState();
}

class _FinalExamIntroScreenState extends State<FinalExamIntroScreen> {
  late Future<Map<String, dynamic>> examData;

  static const Color brandBlue = Color(0xFF004097);
  static const Color backgroundColor = Color(0xFFF4F8FB);
  static const Color textPrimary = Color(0xFF18181B);
  static const Color textSecondary = Color(0xFF71717A);

  @override
  void initState() {
    super.initState();
    examData = loadExamData();
  }

  Future<Map<String, dynamic>> loadExamData() async {
    final jsonString =
    await rootBundle.loadString('lib/data/ui_data.json');

    final jsonData = json.decode(jsonString);

    return Map<String, dynamic>.from(
      jsonData['finalExamIntro'],
    );
  }

  // Final Exam Header
  Widget examHeader() {
    return Container(
      height: 72,
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 24,
              minHeight: 24,
            ),
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 22,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              'Final Exam',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.5,
              ),
            ),
          ),

          const Icon(
            Icons.notifications_none,
            color: Colors.white,
            size: 24,
          ),
        ],
      ),
    );
  }

  Widget infoCard(String value, String label) {
    return Expanded(
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(
          horizontal: 6,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: brandBlue,
                height: 1.5,
              ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w400,
                color: textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget ruleItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 16,
            color: brandBlue,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF52525B),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Start Exam Navigation
  void startExam() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LockedExamModeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: examData,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Text(
                'Unable to load exam details: ${snapshot.error}',
              ),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final data = snapshot.data!;

        return Scaffold(
          backgroundColor: backgroundColor,

          // Same style as Locked Exam Mode header
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(72),
            child: SafeArea(
              bottom: false,
              child: examHeader(),
            ),
          ),

          body: SafeArea(
            top: false,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      20,
                      16,
                      20,
                      20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['heading']?.toString() ?? '',
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            infoCard(
                              data['questionValue']?.toString() ?? '',
                              data['questionLabel']?.toString() ?? '',
                            ),

                            const SizedBox(width: 8),

                            infoCard(
                              data['durationValue']?.toString() ?? '',
                              data['durationLabel']?.toString() ?? '',
                            ),

                            const SizedBox(width: 8),

                            infoCard(
                              data['passMarkValue']?.toString() ?? '',
                              data['passMarkLabel']?.toString() ?? '',
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data['rulesTitle']?.toString() ?? '',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: textPrimary,
                                  height: 1.5,
                                ),
                              ),

                              const SizedBox(height: 12),

                              ruleItem(
                                Icons.lock_outline_rounded,
                                data['rule1']?.toString() ?? '',
                              ),

                              ruleItem(
                                Icons.warning_amber_rounded,
                                data['rule2']?.toString() ?? '',
                              ),

                              ruleItem(
                                Icons.access_time_rounded,
                                data['rule3']?.toString() ?? '',
                              ),

                              ruleItem(
                                Icons.history_rounded,
                                data['rule4']?.toString() ?? '',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Start Exam Button
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    10,
                    20,
                    20,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: startExam,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: brandBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                        ),
                        shape: const StadiumBorder(),
                      ),
                      child: Text(
                        data['startButton']?.toString() ?? 'Start Exam',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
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
