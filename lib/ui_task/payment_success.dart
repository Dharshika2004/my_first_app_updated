
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentSuccessScreen extends StatefulWidget {
  final String orderId;
  final String courseName;
  final String paidVia;
  final String date;
  final String amount;
  final VoidCallback? onStartLearning;
  final VoidCallback? onDownloadInvoice;

  const PaymentSuccessScreen({
    super.key,
    this.orderId = 'ORD-2026-1048',
    this.courseName = 'Strength & Conditioning',
    this.paidVia = 'UPI',
    this.date = 'Oct 24, 2026',
    this.amount = '₹4,999',
    this.onStartLearning,
    this.onDownloadInvoice,
  });

  @override
  State<PaymentSuccessScreen> createState() =>
      _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState extends State<PaymentSuccessScreen> {
  int selectedButton = 0;

  static const blue = Color(0xFF004097);
  static const bg = Color(0xFFF4F8FB);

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

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: poppins(
              size: 12,
              color: const Color(0xFF71717A),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: poppins(size: 12),
            ),
          ),
        ],
      ),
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
                    color: Color(0xFF10B981),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 40,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Payment Successful',
                  textAlign: TextAlign.center,
                  style: poppins(
                    size: 20,
                    weight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "You're enrolled. Your course is ready to start.",
                  textAlign: TextAlign.center,
                  style: poppins(
                    size: 12,
                    color: const Color(0xFF52525B),
                  ),
                ),

                const SizedBox(height: 16),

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
                  child: Column(
                    children: [
                      detailRow('Order ID', widget.orderId),
                      detailRow('Course', widget.courseName),
                      detailRow('Paid via', widget.paidVia),
                      detailRow('Date', widget.date),
                      detailRow('Amount Paid', widget.amount),
                    ],
                  ),
                ),

                const Spacer(),

                actionButton(
                  label: 'Start Learning',
                  index: 0,
                  onTap: () {
                    if (widget.onStartLearning != null) {
                      widget.onStartLearning!();
                    } else {
                      showDemoMessage('Start Learning clicked');
                    }
                  },
                ),

                const SizedBox(height: 12),

                actionButton(
                  label: 'Download Invoice',
                  index: 1,
                  onTap: () {
                    if (widget.onDownloadInvoice != null) {
                      widget.onDownloadInvoice!();
                    } else {
                      showDemoMessage('Invoice demo');
                    }
                  },
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
