
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_header.dart';

class ChooseInterestsScreen extends StatefulWidget {
  const ChooseInterestsScreen({super.key});

  @override
  State<ChooseInterestsScreen> createState() =>
      _ChooseInterestsScreenState();
}

class _ChooseInterestsScreenState
    extends State<ChooseInterestsScreen> {
  Set<String> selectedInterests = {};

  Future<Map<String, dynamic>> loadData() async {
    final jsonString =
    await rootBundle.loadString('lib/data/ui_data.json');

    final Map<String, dynamic> jsonData = jsonDecode(jsonString);

    return jsonData['chooseInterests'];
  }

  Color getColor(String value) {
    return Color(
      int.parse(value.replaceFirst('#', 'FF'), radix: 16),
    );
  }

  void toggleInterest(String interest) {
    setState(() {
      if (selectedInterests.contains(interest)) {
        selectedInterests.remove(interest);
      } else {
        selectedInterests.add(interest);
      }
    });
  }

  void getStarted() {
    if (selectedInterests.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one interest'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Selected: ${selectedInterests.join(', ')}',
        ),
      ),
    );
  }

  Widget buildInterestChip({
    required String interest,
    required Color brandColor,
    required Color borderColor,
  }) {
    final isSelected = selectedInterests.contains(interest);

    return GestureDetector(
      onTap: () => toggleInterest(interest),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isSelected ? brandColor : Colors.white,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: isSelected ? brandColor : borderColor,
            width: 1,
          ),
        ),
        child: Text(
          interest,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            height: 1.5,
            color: isSelected ? Colors.white : const Color(0xFF71717A),
          ),
        ),
      ),
    );
  }

  Widget buildScreen(Map<String, dynamic> data) {
    final backgroundColor = getColor(data['backgroundColor']);
    final primaryColor = getColor(data['primaryColor']);
    final bodyColor = getColor(data['bodyColor']);
    final secondaryColor = getColor(data['secondaryColor']);
    final brandColor = getColor(data['brandColor']);
    final borderColor = getColor(data['borderColor']);

    final List<String> interests =
    List<String>.from(data['interests']);

    if (selectedInterests.isEmpty) {
      selectedInterests =
      Set<String>.from(data['selectedInterests']);
    }

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: const AppHeader(
        title: 'Your Interests',
        height: 72,
        titleSize: 14,
        showBackButton: true,
      ),

      body: SafeArea(
        top: false,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(
            16,
            20,
            16,
            20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // STEP 2 OF 2
              Text(
                data['stepText'],
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                  letterSpacing: 0.6,
                  color: secondaryColor,
                ),
              ),

              const SizedBox(height: 12),

              // FULL PROGRESS BAR
              Container(
                width: double.infinity,
                height: 6,
                decoration: BoxDecoration(
                  color: brandColor,
                  borderRadius: BorderRadius.circular(50),
                ),
              ),

              const SizedBox(height: 16),

              // TITLE
              Text(
                data['title'],
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                  color: primaryColor,
                ),
              ),

              const SizedBox(height: 4),

              // DESCRIPTION
              Text(
                data['description'],
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  color: bodyColor,
                ),
              ),

              const SizedBox(height: 16),

              // INTEREST OPTIONS
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: interests.map((interest) {
                  return buildInterestChip(
                    interest: interest,
                    brandColor: brandColor,
                    borderColor: borderColor,
                  );
                }).toList(),
              ),

              const Spacer(),

              // GET STARTED BUTTON
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: getStarted,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                    ),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    data['buttonText'],
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: loadData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Color(0xFFF4F8FB),
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: Text('Unable to load interests data'),
            ),
          );
        }

        return buildScreen(snapshot.data!);
      },
    );
  }
}
