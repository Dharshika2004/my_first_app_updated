
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_header.dart';
import 'payment_processing.dart';

class PayWithUpiScreen extends StatefulWidget {
  final String amount;

  const PayWithUpiScreen({
    super.key,
    required this.amount,
  });

  @override
  State<PayWithUpiScreen> createState() =>
      _PayWithUpiScreenState();
}

class _PayWithUpiScreenState extends State<PayWithUpiScreen> {
  final TextEditingController upiController =
  TextEditingController(text: 'guru@okbank');

  static const Color backgroundColor = Color(0xFFF2F8FC);
  static const Color brandBlue = Color(0xFF004097);
  static const Color primaryText = Color(0xFF18181B);
  static const Color secondaryText = Color(0xFF71717A);

  @override
  void dispose() {
    upiController.dispose();
    super.dispose();
  }

  Widget _text(
      String value, {
        double size = 12,
        FontWeight weight = FontWeight.w400,
        Color color = primaryText,
      }) {
    return Text(
      value,
      style: GoogleFonts.poppins(
        fontSize: size,
        fontWeight: weight,
        color: color,
      ),
    );
  }

  // UPI Pay Now
  void _payNow() {
    final String upiId = upiController.text.trim();

    if (upiId.isEmpty || !upiId.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please enter a valid UPI ID',
            style: GoogleFonts.poppins(color: Colors.white),
          ),
          backgroundColor: Colors.black,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PaymentProcessingScreen(),
      ),
    );
  }

  Widget _amountCard() {
    return Container(
      width: double.infinity,
      height: 101,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _text(
            'Amount to Pay',
            size: 12,
            weight: FontWeight.w500,
            color: secondaryText,
          ),
          const SizedBox(height: 2),
          _text(
            '₹${widget.amount}',
            size: 28,
            weight: FontWeight.w600,
            color: brandBlue,
          ),
        ],
      ),
    );
  }

  Widget _upiInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _text(
          'UPI ID',
          size: 12,
          weight: FontWeight.w600,
        ),
        const SizedBox(height: 8),
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: brandBlue,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: upiController,
            keyboardType: TextInputType.emailAddress,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: primaryText,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: 'Enter your UPI ID',
              contentPadding: EdgeInsets.symmetric(vertical: 12),
              isDense: true,
            ),
          ),
        ),
        const SizedBox(height: 5),
        _text(
          'A payment request will be sent to your UPI app.',
          size: 10,
          color: secondaryText,
        ),
      ],
    );
  }

  Widget _securityInfo() {
    return Row(
      children: [
        const Icon(
          Icons.verified_user_outlined,
          size: 16,
          color: Color(0xFF10B981),
        ),
        const SizedBox(width: 7),
        _text(
          'Your payment is secure and encrypted',
          size: 10,
          color: secondaryText,
        ),
      ],
    );
  }

  Widget _payButton() {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: ElevatedButton(
        onPressed: _payNow,
        style: ElevatedButton.styleFrom(
          backgroundColor: brandBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: const StadiumBorder(),
        ),
        child: _text(
          'Pay ₹${widget.amount}',
          size: 13,
          weight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppHeader(
              title: 'Pay with UPI',
              showBackButton: true,
              height: 72,
              titleSize: 16,
              titleColor: Colors.white,
              notificationColor: Colors.white,
              backgroundColor: Colors.transparent,
              onBack: () => Navigator.pop(context),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(17, 20, 17, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _amountCard(),
                      const SizedBox(height: 18),
                      _upiInput(),
                      const SizedBox(height: 14),
                      _securityInfo(),
                      const Spacer(),
                      _payButton(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
