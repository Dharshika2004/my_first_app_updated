
import 'package:flutter/material.dart';

class PaymentsRefundsScreen extends StatefulWidget {
  const PaymentsRefundsScreen({super.key});

  @override
  State<PaymentsRefundsScreen> createState() =>
      _PaymentsRefundsScreenState();
}

class _PaymentsRefundsScreenState
    extends State<PaymentsRefundsScreen> {
  static bool hasUnreadNotification = true;

  int expandedIndex = 0;

  static const Color primaryBlack = Color(0xFF18181B);
  static const Color bodyText = Color(0xFF52525B);
  static const Color appBackground = Color(0xFFF4F8FB);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color unreadGreen = Color(0xFF22C55E);

  final List<Map<String, String>> faqs = [
    {
      'question': 'How do I download my invoice?',
      'answer':
      'Go to Profile, open My Invoices, and tap the download icon next to your purchase.',
    },
    {
      'question': 'Why did my payment fail?',
      'answer':
      'Your payment may fail due to an insufficient balance, incorrect payment details, or a temporary bank issue. Please check your payment details and try again.',
    },
    {
      'question': 'How long do wallet transfers take?',
      'answer':
      'Wallet transfer processing time may vary depending on your payment provider. Please check your transaction status for the latest update.',
    },
    {
      'question': 'Can I use my wallet at checkout?',
      'answer':
      'Yes, you can use your available wallet balance during checkout. If the balance is insufficient, you may need to pay the remaining amount using another payment method.',
    },
  ];

  Future<void> _openNotifications() async {
    setState(() {
      hasUnreadNotification = false;
    });

    await Navigator.pushNamed(context, '/notifications');
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 180,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const SizedBox(
                    width: 20,
                    height: 20,
                    child: Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const SizedBox(
                  width: 148,
                  child: Text(
                    'Payments & Refunds',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: _openNotifications,
            child: SizedBox(
              width: 24,
              height: 24,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_none_rounded,
                    size: 24,
                    color: Colors.white,
                  ),
                  if (hasUnreadNotification)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: unreadGreen,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqCard(int index) {
    final bool isExpanded = expandedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          expandedIndex = isExpanded ? -1 : index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardWhite,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F000000),
              offset: Offset(0, 4),
              blurRadius: 16,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    faqs[index]['question']!,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: isExpanded ? 14 : 12,
                      fontWeight: isExpanded
                          ? FontWeight.w600
                          : FontWeight.w500,
                      height: 1.5,
                      color: primaryBlack,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  size: 18,
                  color: primaryBlack,
                ),
              ],
            ),
            if (isExpanded) ...[
              const SizedBox(height: 8),
              Text(
                faqs[index]['answer']!,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  color: bodyText,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSheet() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: appBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < faqs.length; i++) ...[
              _buildFaqCard(i),
              if (i != faqs.length - 1)
                const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        top: true,
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: _buildSheet(),
            ),
          ],
        ),
      ),
    );
  }
}
