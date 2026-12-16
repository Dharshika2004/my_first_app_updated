
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_header.dart';
import 'choose_interests.dart';

class CreateProfileScreen extends StatefulWidget {
  final VoidCallback? onContinue;

  const CreateProfileScreen({
    super.key,
    this.onContinue,
  });

  @override
  State<CreateProfileScreen> createState() =>
      _CreateProfileScreenState();
}

class _CreateProfileScreenState extends State<CreateProfileScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final dobController = TextEditingController();

  late Future<Map<String, dynamic>> profileDataFuture;

  @override
  void initState() {
    super.initState();
    profileDataFuture = loadProfileData();
  }

  Future<Map<String, dynamic>> loadProfileData() async {
    final jsonString =
    await rootBundle.loadString('lib/data/ui_data.json');

    final Map<String, dynamic> jsonData = jsonDecode(jsonString);

    return jsonData['createProfile'];
  }

  Color getColor(String value) {
    return Color(
      int.parse(value.replaceFirst('#', 'FF'), radix: 16),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    dobController.dispose();
    super.dispose();
  }

  void continueToNextStep() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final dob = dobController.text.trim();

    if (name.isEmpty || email.isEmpty || dob.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all profile details'),
        ),
      );
      return;
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email address'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ChooseInterestsScreen(),
      ),
    );

    widget.onContinue?.call();
  }

  Widget buildInputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required Color primaryColor,
    required Color borderColor,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 48,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: primaryColor,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.poppins(
                fontSize: 12,
                color: const Color(0xFFA1A1AA),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: borderColor,
                  width: 1.5,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: borderColor,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Color(0xFF004097),
                  width: 1.5,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildProfileScreen(Map<String, dynamic> data) {
    final backgroundColor = getColor(data['backgroundColor']);
    final primaryColor = getColor(data['primaryColor']);
    final secondaryColor = getColor(data['secondaryColor']);
    final borderColor = getColor(data['borderColor']);
    final progressColor = getColor(data['progressColor']);
    final trackColor = getColor(data['trackColor']);
    final photoBackground = getColor(data['photoBackground']);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: const AppHeader(
        title: 'Create Your Profile',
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
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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

              const SizedBox(height: 8),

              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  height: 6,
                  width: double.infinity,
                  color: trackColor,
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.45,
                    height: 6,
                    decoration: BoxDecoration(
                      color: progressColor,
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Center(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Photo selection will be added later',
                            ),
                          ),
                        );
                      },
                      child: Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          color: photoBackground,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          size: 24,
                          color: Color(0xFF004097),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      data['photoText'],
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: progressColor,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              buildInputField(
                label: data['fullNameLabel'],
                hint: data['fullNameHint'],
                controller: nameController,
                primaryColor: primaryColor,
                borderColor: progressColor,
              ),

              const SizedBox(height: 10),

              buildInputField(
                label: data['emailLabel'],
                hint: data['emailHint'],
                controller: emailController,
                primaryColor: primaryColor,
                borderColor: borderColor,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 10),

              buildInputField(
                label: data['dobLabel'],
                hint: data['dobHint'],
                controller: dobController,
                primaryColor: primaryColor,
                borderColor: borderColor,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  DateOfBirthFormatter(),
                ],
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: continueToNextStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: progressColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                    ),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    data['continueButton'],
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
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
      future: profileDataFuture,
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
              child: Text('Unable to load profile data'),
            ),
          );
        }

        return buildProfileScreen(snapshot.data!);
      },
    );
  }
}

class DateOfBirthFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final digits = newValue.text.replaceAll('/', '');

    final limitedDigits = digits.length > 8
        ? digits.substring(0, 8)
        : digits;

    final buffer = StringBuffer();

    for (int i = 0; i < limitedDigits.length; i++) {
      buffer.write(limitedDigits[i]);

      if ((i == 1 || i == 3) &&
          i != limitedDigits.length - 1) {
        buffer.write('/');
      }
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(
        offset: formatted.length,
      ),
    );
  }
}
