import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'verify_otp.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({
    super.key,
    this.onSendOtp,
    this.onGoogleLogin,
    this.onAppleLogin,
  });

  final VoidCallback? onSendOtp;
  final VoidCallback? onGoogleLogin;
  final VoidCallback? onAppleLogin;

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final TextEditingController mobileController =
  TextEditingController();

  static const Color backgroundColor = Color(0xFFF4F8FB);
  static const Color primaryColor = Color(0xFF18181B);
  static const Color bodyColor = Color(0xFF52525B);
  static const Color secondaryColor = Color(0xFF71717A);
  static const Color brandColor = Color(0xFF004097);
  static const Color borderColor = Color(0xFFD4D4D8);

  TextStyle poppins({
    double size = 14,
    FontWeight weight = FontWeight.normal,
    Color color = primaryColor,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color,
    );
  }

  @override
  void dispose() {
    mobileController.dispose();
    super.dispose();
  }

  // SEND OTP AND NAVIGATE TO VERIFY OTP PAGE
  void sendOtp() {
    final String mobileNumber = mobileController.text.trim();

    if (mobileNumber.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter a valid 10-digit mobile number',
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VerifyOtpScreen(
          mobileNumber: '+91 $mobileNumber',
        ),
      ),
    );

    widget.onSendOtp?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // HEADER
        Container(
          width: double.infinity,
          height: 72,
          color: Colors.black,
          alignment: Alignment.center,
          child: Transform.translate(
            offset: const Offset(0, 12),
            child: SvgPicture.asset(
              'assets/images/welcome_header_logo.svg',
              width: 176,
              height: 41,
              fit: BoxFit.contain,
            ),
          ),
        ),

        // WELCOME BACK CONTENT
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(
              20,
              24,
              20,
              32,
            ),
            decoration: const BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // WELCOME BACK
                Text(
                  'Welcome Back',
                  style: poppins(
                    size: 20,
                    weight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                // SUBTITLE
                Text(
                  'Log in with your mobile number to continue',
                  style: poppins(
                    size: 12,
                    color: bodyColor,
                  ),
                ),

                const SizedBox(height: 24),

                // LABELS
                Row(
                  children: [
                    SizedBox(
                      width: 76,
                      child: Text(
                        'Code',
                        style: poppins(
                          size: 12,
                          weight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        'Mobile Number',
                        style: poppins(
                          size: 12,
                          weight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // MOBILE NUMBER FIELDS
                Row(
                  children: [
                    Container(
                      width: 76,
                      height: 48,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: borderColor,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '+91',
                        style: poppins(size: 14),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: TextField(
                          controller: mobileController,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          style: poppins(size: 14),
                          decoration: InputDecoration(
                            counterText: '',
                            hintText: 'Mobile Number',
                            hintStyle: poppins(
                              size: 12,
                              color: secondaryColor,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding:
                            const EdgeInsets.symmetric(
                              horizontal: 12,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: brandColor,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: brandColor,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // SEND OTP BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: sendOtp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brandColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'Send OTP',
                      style: poppins(
                        size: 14,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // OR
                Center(
                  child: Text(
                    'OR',
                    style: poppins(
                      size: 10,
                      color: secondaryColor,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // GOOGLE BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton(
                    onPressed: widget.onGoogleLogin ?? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Google login is not connected yet',
                          ),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: primaryColor,
                      elevation: 0,
                      side: const BorderSide(
                        color: borderColor,
                      ),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'Continue with Google',
                      style: poppins(
                        size: 14,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // APPLE BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton(
                    onPressed: widget.onAppleLogin ?? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Apple login is not connected yet',
                          ),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: primaryColor,
                      elevation: 0,
                      side: const BorderSide(
                        color: borderColor,
                      ),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'Continue with Apple',
                      style: poppins(
                        size: 14,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const Spacer(),

                // TERMS AND PRIVACY
                Center(
                  child: Text.rich(
                    TextSpan(
                      style: poppins(
                        size: 10,
                        color: secondaryColor,
                      ),
                      children: const [
                        TextSpan(
                          text: 'By continuing, you agree to our ',
                        ),
                        TextSpan(
                          text: 'Terms of Service',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Policy.',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}