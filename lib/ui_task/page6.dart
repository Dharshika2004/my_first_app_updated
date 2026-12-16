
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui_loader.dart';
import 'page7.dart';
import 'app_header.dart';
import 'pay_with_upi.dart';
import 'credit_or_debit_card.dart';

class Page6 extends StatefulWidget {
  final Map<String, dynamic>? course;

  const Page6({
    super.key,
    this.course,
  });

  @override
  State<Page6> createState() => _Page6State();
}

class _Page6State extends State<Page6> {
  static const Color blue = Color(0xFF0752A4);
  static const Color lightBg = Color(0xFFF2F8FC);
  static const Color brandBlue = Color(0xFF004097);

  Map<String, dynamic>? pageData;
  List<Map<String, dynamic>> lessons = [];

  bool isLoading = true;
  bool promoApplied = true;
  bool isTermsAccepted = true;

  // 0 = UPI, 1 = Credit/Debit Card, 2 = Net Banking
  int selectedPaymentIndex = 0;

  late TextEditingController promoController;

  @override
  void initState() {
    super.initState();

    promoController = TextEditingController(
      text: 'PROMODEAL60',
    );

    _loadData();
  }

  @override
  void dispose() {
    promoController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final Map<String, dynamic> data = await loadUiData();

      final Map<String, dynamic> loadedPage6 =
      Map<String, dynamic>.from(data['page6'] ?? {});

      final Map<String, dynamic> loadedPage7 =
      Map<String, dynamic>.from(data['page7'] ?? {});

      final List<dynamic> rawLessons =
          loadedPage7['lessons'] as List? ?? [];

      final List<Map<String, dynamic>> loadedLessons =
      rawLessons
          .map((lesson) => Map<String, dynamic>.from(lesson))
          .toList();

      if (!mounted) return;

      setState(() {
        pageData = loadedPage6;
        lessons = loadedLessons;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      debugPrint('PAGE 6 ERROR: $e');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.black,
          content: Text(
            'Unable to load checkout data',
            style: GoogleFonts.poppins(color: Colors.white),
          ),
        ),
      );
    }
  }

  void _applyPromo() {
    final String code = promoController.text.trim().toUpperCase();

    if (code == 'PROMODEAL60') {
      setState(() {
        promoApplied = true;
      });

      FocusScope.of(context).unfocus();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.black,
          behavior: SnackBarBehavior.floating,
          content: Text(
            'Valid promo code',
            style: GoogleFonts.poppins(color: Colors.white),
          ),
        ),
      );
    } else {
      setState(() {
        promoApplied = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.black,
          behavior: SnackBarBehavior.floating,
          content: Text(
            'Invalid promo code',
            style: GoogleFonts.poppins(color: Colors.white),
          ),
        ),
      );
    }
  }

  String get courseName {
    return widget.course?['name']?.toString() ??
        widget.course?['title']?.toString() ??
        pageData?['courseName']?.toString() ??
        'Strength & Conditioning Course';
  }

  String get courseCost {
    return widget.course?['cost']?.toString() ??
        pageData?['cost']?.toString() ??
        '5,999';
  }

  String get courseDuration {
    return widget.course?['duration']?.toString() ??
        pageData?['duration']?.toString() ??
        '6 Months';
  }

  String get courseImage {
    return widget.course?['image']?.toString() ??
        'assets/images/strength_conditioning.png';
  }

  Widget _text(
      String text, {
        double size = 14,
        FontWeight weight = FontWeight.w400,
        Color color = Colors.black,
        double height = 1.0,
        TextAlign? textAlign,
      }) {
    return Text(
      text,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
      style: GoogleFonts.poppins(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      ),
    );
  }

  Widget _checkoutHeader() {
    return AppHeader(
      title: 'Checkout',
      showBackButton: true,
      height: 72,
      titleSize: 16,
      titleColor: Colors.white,
      notificationColor: Colors.white,
      backgroundColor: Colors.transparent,
      onBack: () => Navigator.pop(context),
    );
  }

  Widget _orderSummary() {
    return Container(
      height: 116,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(23, 17, 23, 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _text(
            'ORDER SUMMARY',
            size: 15,
            weight: FontWeight.w700,
            color: blue,
          ),
          const SizedBox(height: 13),
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  clipBehavior: Clip.antiAlias,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    courseImage,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFE6EEF5),
                        child: const Icon(
                          Icons.fitness_center,
                          color: blue,
                          size: 27,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _text(
                        courseName,
                        size: 13,
                        weight: FontWeight.w600,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _text(
                                'Cost',
                                size: 9,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(height: 3),
                              _text(
                                '₹$courseCost',
                                size: 15,
                                weight: FontWeight.w600,
                                color: blue,
                              ),
                            ],
                          ),
                          const SizedBox(width: 27),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _text(
                                'Duration',
                                size: 9,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(height: 3),
                              _text(
                                courseDuration,
                                size: 15,
                                weight: FontWeight.w600,
                                color: blue,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _promoSection() {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: const Color(0xFFE1E1E1)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: promoController,
                      textInputAction: TextInputAction.done,
                      onChanged: (value) {
                        if (promoApplied) {
                          setState(() {
                            promoApplied = false;
                          });
                        }
                      },
                      onSubmitted: (_) => _applyPromo(),
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        hintText: 'Enter promo code',
                      ),
                    ),
                  ),
                  if (promoApplied)
                    const Icon(
                      Icons.check_circle_outline,
                      color: Color(0xFF65C996),
                      size: 20,
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 9),
          GestureDetector(
            onTap: _applyPromo,
            child: Container(
              width: 112,
              height: 40,
              decoration: BoxDecoration(
                color: blue,
                borderRadius: BorderRadius.circular(25),
              ),
              alignment: Alignment.center,
              child: _text(
                promoApplied ? 'Applied' : 'Apply',
                size: 13,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _billingSection() {
    final List<dynamic> items =
        pageData?['billingBreakdown'] as List? ??
            [
              {'label': 'Original Subtotal', 'value': '₹10,999'},
              {'label': 'Course Discount', 'value': '-₹5,000'},
              {'label': 'Promo Code Discount', 'value': '-₹600'},
              {'label': 'Wallet Credit Applied', 'value': '-₹400'},
              {'label': 'GST (18%, included)', 'value': '₹763'},
            ];

    return Container(
      width: double.infinity,
      height: 226,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(23, 17, 23, 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: _text(
                'BILLING BREAKDOWN',
                size: 15,
                weight: FontWeight.w700,
                color: blue,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 23),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: items.map((item) {
                  final Map<String, dynamic> billing =
                  Map<String, dynamic>.from(item);

                  return Row(
                    children: [
                      Expanded(
                        child: _text(
                          billing['label']?.toString() ?? '',
                          size: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      _text(
                        billing['value']?.toString() ?? '',
                        size: 12,
                        color: Colors.grey.shade600,
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          Container(
            height: 47,
            padding: const EdgeInsets.symmetric(horizontal: 23),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Color(0xFFE0E0E0)),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _text(
                    'Total Price',
                    size: 14,
                    weight: FontWeight.w700,
                  ),
                ),
                _text(
                  '₹4,999',
                  size: 14,
                  weight: FontWeight.w700,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _safeImage(
      String path, {
        required double width,
        required double height,
      }) {
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return SizedBox(width: width, height: height);
      },
    );
  }

  Widget _upiLogo() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _safeImage(
          'assets/images/google_pay.png',
          width: 31,
          height: 24,
        ),
        const SizedBox(width: 5),
        _safeImage(
          'assets/images/phonepe.png',
          width: 31,
          height: 24,
        ),
        const SizedBox(width: 5),
        _safeImage(
          'assets/images/upi.png',
          width: 39,
          height: 24,
        ),
      ],
    );
  }

  Widget _mastercardLogo() {
    return _safeImage(
      'assets/images/ma.png',
      width: 34,
      height: 23,
    );
  }

  Widget _visaLogo() {
    return _safeImage(
      'assets/images/visa.png',
      width: 42,
      height: 23,
    );
  }

  Widget _rupayLogo() {
    return _safeImage(
      'assets/images/rupay.png',
      width: 44,
      height: 23,
    );
  }

  // UPI page navigation
  void _openUpiScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PayWithUpiScreen(
          amount: '4,999',
        ),
      ),
    );
  }

  // Credit/Debit Card page navigation
  void _openCardScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CreditOrDebitCardScreen(),
      ),
    );
  }

  Widget _paymentCard({
    required int index,
    required String title,
    required Widget logo,
  }) {
    final bool selected = selectedPaymentIndex == index;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        setState(() {
          selectedPaymentIndex = index;
        });

        if (index == 0) {
          _openUpiScreen();
        } else if (index == 1) {
          _openCardScreen();
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 50,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: selected ? blue : const Color(0xFFE7E7E7),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: _text(
                title,
                size: 12,
                weight: FontWeight.w600,
                color: blue,
              ),
            ),
            logo,
            if (index == 1) ...[
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: selected ? blue : Colors.grey,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _paymentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _text(
          'Select Payment Method',
          size: 15,
          weight: FontWeight.w700,
          color: blue,
        ),
        const SizedBox(height: 11),
        _paymentCard(
          index: 0,
          title: 'UPI (Google Pay, PhonePe)',
          logo: _upiLogo(),
        ),
        const SizedBox(height: 9),
        _paymentCard(
          index: 1,
          title: 'Credit or Debit Card',
          logo: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _mastercardLogo(),
              const SizedBox(width: 5),
              _visaLogo(),
              const SizedBox(width: 5),
              _rupayLogo(),
            ],
          ),
        ),
        const SizedBox(height: 9),
        _paymentCard(
          index: 2,
          title: 'Net Banking',
          logo: const SizedBox(width: 1, height: 1),
        ),
      ],
    );
  }

  Widget _terms() {
    return SizedBox(
      height: 43,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                isTermsAccepted = !isTermsAccepted;
              });
            },
            child: Container(
              width: 23,
              height: 23,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isTermsAccepted
                    ? const Color(0xFF65C996)
                    : Colors.white,
                border: Border.all(
                  color: isTermsAccepted
                      ? const Color(0xFF65C996)
                      : const Color(0xFFB8BDC2),
                  width: 1.5,
                ),
              ),
              child: isTermsAccepted
                  ? const Icon(
                Icons.check,
                size: 14,
                color: Colors.white,
              )
                  : null,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: _text(
              'By continuing, you agree to our Terms of Use and authorize\n'
                  'immediate transaction charge on card termination',
              size: 9,
              color: const Color(0xFF70757A),
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }

  // Insufficient Balance Popup
  void _showInsufficientBalancePopup() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 25, 22, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFF1E8),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: Color(0xFFE58A36),
                    size: 30,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Insufficient Balance',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF202124),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Your wallet balance (₹200) is not enough for this purchase (₹4,999).',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: const Color(0xFF70757A),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF5EB),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'You need ₹4,799 more',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFE58A36),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Add Money - closes popup only
                SizedBox(
                  width: double.infinity,
                  height: 43,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Text(
                      'Add Money',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 9),

                // Pay with Other Method - closes popup only
                SizedBox(
                  width: double.infinity,
                  height: 43,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: blue,
                      side: const BorderSide(color: blue),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Text(
                      'Pay with Other Method',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 5),

                // Cancel - closes popup only
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: Text(
                    'Cancel',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade600,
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

  // Pay Now -> Insufficient Balance Popup
  void _payNow() {
    if (!isTermsAccepted) return;

    _showInsufficientBalancePopup();
  }

  Widget _payButton() {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: ElevatedButton(
        onPressed: isTermsAccepted ? _payNow : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: blue,
          disabledBackgroundColor: const Color(0xFFBFC8D1),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: _text(
          'Pay Now (₹$courseCost)',
          size: 13,
          weight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  // Scrollable checkout content
  // Terms and Pay Now are intentionally NOT inside this section.
  Widget _checkoutBody() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: lightBg,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(34),
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
          child: Column(
            children: [
              _orderSummary(),
              const SizedBox(height: 10),
              _promoSection(),
              const SizedBox(height: 10),
              _billingSection(),
              const SizedBox(height: 10),
              _paymentSection(),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: CircularProgressIndicator(
            color: Colors.white,
          ),
        ),
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _checkoutHeader(),
            Expanded(
              child: _checkoutBody(),
            ),
          ],
        ),
      ),

      // Fixed bottom section: Terms above Pay Now
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          color: lightBg,
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _terms(),
              const SizedBox(height: 8),
              _payButton(),
            ],
          ),
        ),
      ),
    );
  }
}
