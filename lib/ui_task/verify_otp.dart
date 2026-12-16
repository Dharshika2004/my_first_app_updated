
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_header.dart';
import 'create_profile.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String mobileNumber;

  const VerifyOtpScreen({
    super.key,
    required this.mobileNumber,
  });

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();

  Timer? countdownTimer;

  int remainingSeconds = 28;

  bool isInvalidOtp = false;

  static const String correctOtp = '123456';

  static const Color backgroundColor = Color(0xFFF4F8FB);
  static const Color primaryColor = Color(0xFF18181B);
  static const Color bodyColor = Color(0xFF52525B);
  static const Color secondaryColor = Color(0xFF71717A);
  static const Color disabledColor = Color(0xFFA1A1AA);
  static const Color brandColor = Color(0xFF004097);
  static const Color errorColor = Color(0xFFFF3B45);

  @override
  void initState() {
    super.initState();
    startCountdown();
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    otpController.dispose();
    otpFocusNode.dispose();
    super.dispose();
  }

  // COUNTDOWN TIMER
  void startCountdown() {
    countdownTimer?.cancel();

    setState(() {
      remainingSeconds = 28;
    });

    countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        if (remainingSeconds > 0) {
          setState(() {
            remainingSeconds--;
          });
        } else {
          timer.cancel();
        }
      },
    );
  }

  String get timerText {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  // RESEND OTP
  void resendOtp() {
    if (remainingSeconds > 0) return;

    setState(() {
      otpController.clear();
      isInvalidOtp = false;
    });

    startCountdown();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('OTP resend requested'),
      ),
    );
  }

  // VERIFY OTP
  void verifyOtp() {
    FocusScope.of(context).unfocus();

    if (otpController.text.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the 6-digit OTP'),
        ),
      );
      return;
    }

    if (otpController.text == correctOtp) {
      setState(() {
        isInvalidOtp = false;
      });

      countdownTimer?.cancel();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const CreateProfileScreen(),
        ),
      );
    } else {
      setState(() {
        isInvalidOtp = true;
      });
    }
  }

  // TRY SMS
  void trySms() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('SMS OTP option will be connected later'),
      ),
    );
  }

  // TRY WHATSAPP
  void tryWhatsApp() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('WhatsApp OTP option will be connected later'),
      ),
    );
  }

  // OTP BOXES
  Widget buildOtpBoxes() {
    return GestureDetector(
      onTap: () {
        otpFocusNode.requestFocus();
      },
      child: SizedBox(
        height: 56,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) {
                final digits = otpController.text;

                final digit = index < digits.length
                    ? digits[index]
                    : '';

                return Container(
                  width: 48,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isInvalidOtp
                          ? errorColor
                          : brandColor,
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    digit,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: primaryColor,
                    ),
                  ),
                );
              }),
            ),

            // INVISIBLE INPUT FIELD
            Opacity(
              opacity: 0,
              child: TextField(
                controller: otpController,
                focusNode: otpFocusNode,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                maxLength: 6,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: const InputDecoration(
                  counterText: '',
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    isInvalidOtp = false;
                  });
                },
                onSubmitted: (_) {
                  verifyOtp();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // EXISTING APP HEADER
      appBar: const AppHeader(
        title: 'Verify OTP',
        height: 72,
        titleSize: 14,
        showBackButton: true,
      ),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(
          20,
          24,
          20,
          32,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ENTER OTP
            Text(
              'Enter OTP',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                height: 1.5,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 4),

            // MOBILE NUMBER
            Text(
              'We sent a 6-digit code to ${widget.mobileNumber}',
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.5,
                color: bodyColor,
              ),
            ),

            const SizedBox(height: 24),

            // OTP BOXES
            buildOtpBoxes(),

            // INVALID OTP MESSAGE
            if (isInvalidOtp) ...[
              const SizedBox(height: 8),
              Text(
                'Invalid OTP. Please check and try again.',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  color: errorColor,
                ),
              ),
            ],

            const SizedBox(height: 12),

            // RESEND OTP ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Resend OTP in $timerText',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    color: secondaryColor,
                  ),
                ),

                GestureDetector(
                  onTap: remainingSeconds == 0
                      ? resendOtp
                      : null,
                  child: Text(
                    'Resend OTP',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      decoration: TextDecoration.underline,
                      color: remainingSeconds == 0
                          ? brandColor
                          : disabledColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // VERIFY BUTTON
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: verifyOtp,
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
                  'Verify',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // DIDN'T RECEIVE CODE
            Center(
              child: Text(
                'Didn’t receive the code?',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  color: secondaryColor,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // TRY SMS AND WHATSAPP
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: trySms,
                  child: Text(
                    'Try SMS',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      decoration: TextDecoration.underline,
                      color: brandColor,
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                GestureDetector(
                  onTap: tryWhatsApp,
                  child: Text(
                    'Try WhatsApp',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      decoration: TextDecoration.underline,
                      color: brandColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
