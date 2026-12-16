
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentFailedScreen extends StatefulWidget {
  final VoidCallback? onRetry;
  final VoidCallback? onChooseAnotherMethod;
  final VoidCallback? onContactSupport;

  const PaymentFailedScreen({
    super.key,
    this.onRetry,
    this.onChooseAnotherMethod,
    this.onContactSupport,
  });

  @override
  State<PaymentFailedScreen> createState() =>
      _PaymentFailedScreenState();
}

class _PaymentFailedScreenState extends State<PaymentFailedScreen> {
  int selectedButton = 0;

  static const blue = Color(0xFF004097);
  static const bg = Color(0xFFF4F8FB);
  static const red = Color(0xFFEF4444);

  TextStyle poppins({
    double size = 12,
    FontWeight weight = FontWeight.w400,
    Color color = const Color(0xFF18181B),
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.5,
    );
  }

  Widget actionButton({
    required String label,
    required int index,
    required VoidCallback onTap,
  }) {
    final isSelected = selectedButton == index;

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: () {
          setState(() {
            selectedButton = index;
          });
          onTap();
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: isSelected ? blue : Colors.white,
          foregroundColor: isSelected ? Colors.white : blue,
          side: const BorderSide(color: blue),
          shape: const StadiumBorder(),
        ),
        child: Text(
          label,
          style: poppins(
            size: 14,
            weight: FontWeight.w600,
            color: isSelected ? Colors.white : blue,
          ),
        ),
      ),
    );
  }

  void showDemoMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 110),

                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: red,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 40,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Payment Failed',
                  style: poppins(
                    size: 20,
                    weight: FontWeight.w600,
                    color: red,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  "We couldn't complete your payment. Please try again or choose another method.",
                  textAlign: TextAlign.center,
                  style: poppins(
                    size: 12,
                    color: const Color(0xFF52525B),
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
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
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: blue,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'If money was deducted, it will be refunded to your original payment method.',
                          style: poppins(
                            size: 10,
                            color: const Color(0xFF71717A),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                actionButton(
                  label: 'Try Again',
                  index: 0,
                  onTap: () {
                    if (widget.onRetry != null) {
                      widget.onRetry!();
                    } else {
                      showDemoMessage('Retry demo');
                    }
                  },
                ),

                const SizedBox(height: 12),

                actionButton(
                  label: 'Choose Another Method',
                  index: 1,
                  onTap: () {
                    if (widget.onChooseAnotherMethod != null) {
                      widget.onChooseAnotherMethod!();
                    } else {
                      showDemoMessage('Choose another method');
                    }
                  },
                ),

                const SizedBox(height: 12),

                TextButton(
                  onPressed: () {
                    if (widget.onContactSupport != null) {
                      widget.onContactSupport!();
                    } else {
                      showDemoMessage('Contact Support');
                    }
                  },
                  child: Text(
                    'Contact Support',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF71717A),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
