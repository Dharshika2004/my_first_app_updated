import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui_loader.dart';
import 'page7.dart';
import 'app_header.dart';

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

  Map<String, dynamic>? pageData;
  List<Map<String, dynamic>> lessons = [];

  bool isLoading = true;
  bool promoApplied = true;

  int selectedPaymentIndex = 0;

  bool isTermsAccepted = true;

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
      Map<String, dynamic>.from(
        data['page6'] ?? {},
      );

      final Map<String, dynamic> loadedPage7 =
      Map<String, dynamic>.from(
        data['page7'] ?? {},
      );

      final List<dynamic> rawLessons =
          loadedPage7['lessons'] as List? ?? [];

      final List<Map<String, dynamic>> loadedLessons =
      rawLessons
          .map(
            (lesson) =>
        Map<String, dynamic>.from(lesson),
      )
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
            style: GoogleFonts.poppins(
              color: Colors.white,
            ),
          ),
        ),
      );
    }
  }

  void _applyPromo() {
    final String code =
    promoController.text.trim().toUpperCase();

    if (code == 'PROMODEAL60') {
      setState(() {
        promoApplied = true;
      });

      FocusScope.of(context).unfocus();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.black,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          content: Text(
            'Valid promo code',
            style: GoogleFonts.poppins(
              color: Colors.white,
            ),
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
          duration: const Duration(seconds: 2),
          content: Text(
            'Invalid promo code',
            style: GoogleFonts.poppins(
              color: Colors.white,
            ),
          ),
        ),
      );
    }
  }

  String get courseName {
    if (widget.course != null) {
      return widget.course!['name']?.toString() ??
          widget.course!['title']?.toString() ??
          pageData?['courseName']?.toString() ??
          'Strength & Conditioning Course';
    }

    return pageData?['courseName']?.toString() ??
        'Strength & Conditioning Course';
  }

  String get courseCost {
    if (widget.course != null) {
      return widget.course!['cost']?.toString() ??
          pageData?['cost']?.toString() ??
          '5,999';
    }

    return pageData?['cost']?.toString() ??
        '5,999';
  }

  String get courseDuration {
    if (widget.course != null) {
      return widget.course!['duration']?.toString() ??
          pageData?['duration']?.toString() ??
          '6 Months';
    }

    return pageData?['duration']?.toString() ??
        '6 Months';
  }

  String get courseImage {
    if (widget.course != null) {
      return widget.course!['image']?.toString() ??
          'assets/images/strength_conditioning.png';
    }

    return 'assets/images/strength_conditioning.png';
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
      height: 60,
      titleSize: 20,
      titleColor: Colors.white,
      notificationColor: Colors.white,
      backgroundColor: Colors.transparent,
      onBack: () {
        Navigator.pop(context);
      },
    );
  }

  Widget _orderSummary() {
    return Container(
      height: 116,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        23,
        17,
        23,
        13,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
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
                    errorBuilder: (
                        context,
                        error,
                        stackTrace,
                        ) {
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
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    mainAxisAlignment:
                    MainAxisAlignment.center,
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
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              _text(
                                'Cost',
                                size: 9,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(height: 3),
                              _text(
                                '\$$courseCost',
                                size: 15,
                                weight: FontWeight.w600,
                                color: blue,
                              ),
                            ],
                          ),
                          const SizedBox(width: 27),
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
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
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(25),
                border: Border.all(
                  color: const Color(0xFFE1E1E1),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: promoController,
                      textInputAction:
                      TextInputAction.done,
                      onChanged: (value) {
                        if (promoApplied) {
                          setState(() {
                            promoApplied = false;
                          });
                        }
                      },
                      onSubmitted: (_) {
                        _applyPromo();
                      },
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration:
                      const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding:
                        EdgeInsets.zero,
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
            behavior: HitTestBehavior.opaque,
            onTap: _applyPromo,
            child: Container(
              width: 112,
              height: 40,
              decoration: BoxDecoration(
                color: blue,
                borderRadius:
                BorderRadius.circular(25),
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
              {
                'label': 'Course Price',
                'value': '\$129.99',
              },
              {
                'label': 'PROMODEAL60',
                'value': '-\$20',
              },
              {
                'label': 'Discount',
                'value': '-\$60',
              },
              {
                'label': 'Special Offer',
                'value': '-\$10',
              },
              {
                'label': 'GST',
                'value': '\$129.99',
              },
            ];

    return Container(
      width: double.infinity,
      height: 226,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(23),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              23,
              17,
              23,
              10,
            ),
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
              padding:
              const EdgeInsets.symmetric(
                horizontal: 23,
              ),
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,
                children: items.map(
                      (item) {
                    final Map<String, dynamic>
                    billing =
                    Map<String, dynamic>.from(
                      item,
                    );

                    return Row(
                      children: [
                        Expanded(
                          child: _text(
                            billing['label']
                                ?.toString() ??
                                '',
                            size: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        _text(
                          _dollarValue(
                            billing['value']
                                ?.toString() ??
                                '',
                          ),
                          size: 12,
                          color: Colors.grey.shade600,
                        ),
                      ],
                    );
                  },
                ).toList(),
              ),
            ),
          ),
          Container(
            height: 47,
            padding:
            const EdgeInsets.symmetric(
              horizontal: 23,
            ),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Color(0xFFE0E0E0),
                ),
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
                  '\$129.99',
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

  String _dollarValue(String value) {
    if (value.isEmpty) {
      return value;
    }

    if (value.contains('\$')) {
      return value;
    }

    if (value.contains('₹')) {
      return value.replaceAll(
        '₹',
        '\$',
      );
    }

    if (value.startsWith('-')) {
      return '-\$${value.substring(1)}';
    }

    return '\$$value';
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
    return Image.asset(
      'assets/images/ma.png',
      width: 34,
      height: 23,
      fit: BoxFit.contain,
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
      errorBuilder: (
          context,
          error,
          stackTrace,
          ) {
        debugPrint(
          'IMAGE ERROR [$path]: $error',
        );

        return SizedBox(
          width: width,
          height: height,
        );
      },
    );
  }

  Widget _paymentCard({
    required int index,
    required String title,
    required Widget logo,
  }) {
    final bool selected =
        selectedPaymentIndex == index;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        setState(() {
          selectedPaymentIndex = index;
        });
      },
      child: AnimatedContainer(
        duration:
        const Duration(milliseconds: 180),
        height: 50,
        width: double.infinity,
        padding:
        const EdgeInsets.symmetric(
          horizontal: 22,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFEAF4FF)
              : Colors.white,
          borderRadius:
          BorderRadius.circular(25),
          border: Border.all(
            color: selected
                ? blue
                : const Color(0xFFE7E7E7),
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
          ],
        ),
      ),
    );
  }

  Widget _paymentSection() {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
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
          title:
          'UPI (Google Pay, PhonePe)',
          logo: _upiLogo(),
        ),
        const SizedBox(height: 9),
        _paymentCard(
          index: 1,
          title:
          'Credit or Debit Card',
          logo: Row(
            mainAxisSize:
            MainAxisSize.min,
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
          logo: const SizedBox(
            width: 1,
            height: 1,
          ),
        ),
      ],
    );
  }

  Widget _terms() {
    return SizedBox(
      height: 43,
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.center,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              setState(() {
                isTermsAccepted =
                !isTermsAccepted;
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

  Widget _payButton() {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: ElevatedButton(
        // ============================================================
        // NAVIGATION ONLY
        // PAGE 6 -> PAGE 7
        // ============================================================
        onPressed: isTermsAccepted
            ? () {
          if (lessons.isEmpty) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(
              SnackBar(
                backgroundColor:
                Colors.black,
                content: Text(
                  'Lessons are not available',
                  style:
                  GoogleFonts.poppins(
                    color: Colors.white,
                  ),
                ),
              ),
            );

            return;
          }

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  Page7(
                    lessonIndex: 0,
                    lessons: lessons,
                  ),
            ),
          );
        }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: blue,
          disabledBackgroundColor:
          const Color(0xFFBFC8D1),
          disabledForegroundColor:
          Colors.white,
          foregroundColor:
          Colors.white,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(25),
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

  Widget _checkoutBody() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: lightBg,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(34),
        ),
      ),
      child: LayoutBuilder(
        builder: (
            BuildContext context,
            BoxConstraints constraints,
            ) {
          return SingleChildScrollView(
            physics:
            const NeverScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                10,
                12,
                10,
                10,
              ),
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
                  _terms(),
                  const SizedBox(height: 8),
                  _payButton(),
                ],
              ),
            ),
          );
        },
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
    );
  }
}