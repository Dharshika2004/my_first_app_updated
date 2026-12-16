
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'payment_processing.dart';

class CreditOrDebitCardScreen extends StatefulWidget {
  const CreditOrDebitCardScreen({super.key});

  @override
  State<CreditOrDebitCardScreen> createState() =>
      _CreditOrDebitCardScreenState();
}

class _CreditOrDebitCardScreenState
    extends State<CreditOrDebitCardScreen> {
  late Future<Map<String, dynamic>> cardData;

  final cardController = TextEditingController();
  final nameController = TextEditingController();
  final expiryController = TextEditingController();
  final cvvController = TextEditingController();

  final cardFocus = FocusNode();
  final nameFocus = FocusNode();
  final expiryFocus = FocusNode();
  final cvvFocus = FocusNode();

  bool saveCard = true;

  static const Color brandBlue = Color(0xFF004097);
  static const Color textPrimary = Color(0xFF18181B);
  static const Color textSecondary = Color(0xFF71717A);
  static const Color borderColor = Color(0xFFD4D4D8);

  @override
  void initState() {
    super.initState();
    cardData = loadCardData();
  }

  Future<Map<String, dynamic>> loadCardData() async {
    final jsonString =
    await rootBundle.loadString('lib/data/ui_data.json');

    final jsonData = json.decode(jsonString);

    return Map<String, dynamic>.from(
      jsonData['creditOrDebitCard'],
    );
  }

  @override
  void dispose() {
    cardController.dispose();
    nameController.dispose();
    expiryController.dispose();
    cvvController.dispose();

    cardFocus.dispose();
    nameFocus.dispose();
    expiryFocus.dispose();
    cvvFocus.dispose();

    super.dispose();
  }

  // HEADER
  Widget header() {
    return Container(
      width: double.infinity,
      height: 72,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              'Credit or Debit Card',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.5,
              ),
            ),
          ),

          const Icon(
            Icons.notifications_none,
            size: 24,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  // FIELD LABEL
  Widget fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
      ),
    );
  }

  // INPUT FIELD
  Widget inputField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    bool obscureText = false,
  }) {
    return SizedBox(
      height: 48,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        obscureText: obscureText,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: textPrimary,
        ),
        decoration: InputDecoration(
          hintText: focusNode.hasFocus ? null : hint,
          hintStyle: GoogleFonts.poppins(
            fontSize: 14,
            color: textPrimary,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: borderColor,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: brandBlue,
              width: 1.5,
            ),
          ),
        ),
        onTap: () {
          setState(() {});
        },
      ),
    );
  }

  // PAY NOW
  void payNow() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PaymentProcessingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: cardData,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          if (snapshot.hasError) {
            return Scaffold(
              backgroundColor: const Color(0xFFF4F8FB),
              body: Center(
                child: Text(
                  'Unable to load card details: ${snapshot.error}',
                ),
              ),
            );
          }

          return const Scaffold(
            backgroundColor: Color(0xFFF4F8FB),
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final data = snapshot.data!;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F8FB),

          body: SafeArea(
            child: Column(
              children: [
                // HEADER
                header(),

                // FORM AND PAY BUTTON
                Expanded(
                  child: Column(
                    children: [
                      // SCROLLABLE CARD FORM
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(
                            17,
                            20,
                            17,
                            20,
                          ),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              // CARD NUMBER
                              fieldLabel(data['cardNumberLabel']),

                              inputField(
                                controller: cardController,
                                focusNode: cardFocus,
                                hint: data['cardNumberHint'],
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(16),
                                  _CardNumberFormatter(),
                                ],
                              ),

                              const SizedBox(height: 14),

                              // NAME
                              fieldLabel(data['nameLabel']),

                              inputField(
                                controller: nameController,
                                focusNode: nameFocus,
                                hint: data['nameHint'],
                              ),

                              const SizedBox(height: 14),

                              // EXPIRY AND CVV
                              Row(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        fieldLabel(data['expiryLabel']),

                                        inputField(
                                          controller: expiryController,
                                          focusNode: expiryFocus,
                                          hint: data['expiryHint'],
                                          keyboardType:
                                          TextInputType.number,
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                            LengthLimitingTextInputFormatter(
                                              4,
                                            ),
                                            _ExpiryFormatter(),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        fieldLabel(data['cvvLabel']),

                                        inputField(
                                          controller: cvvController,
                                          focusNode: cvvFocus,
                                          hint: data['cvvHint'],
                                          keyboardType:
                                          TextInputType.number,
                                          obscureText: true,
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                            LengthLimitingTextInputFormatter(
                                              3,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 14),

                              // SAVE CARD
                              Container(
                                width: double.infinity,
                                height: 57,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                  BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                      Colors.black.withOpacity(0.05),
                                      blurRadius: 12,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            data['saveCardTitle'],
                                            style: GoogleFonts.poppins(
                                              fontSize: 12,
                                              fontWeight:
                                              FontWeight.w500,
                                              color: textPrimary,
                                            ),
                                          ),

                                          Text(
                                            data['saveCardHelper'],
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              color: textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Switch(
                                      value: saveCard,
                                      activeColor: Colors.white,
                                      activeTrackColor: brandBlue,
                                      inactiveThumbColor: Colors.white,
                                      inactiveTrackColor: borderColor,
                                      onChanged: (value) {
                                        setState(() {
                                          saveCard = value;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // PAY NOW BUTTON
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          20,
                          10,
                          20,
                          26,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: payNow,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brandBlue,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: Text(
                              data['payButton'],
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// CARD NUMBER FORMATTER
class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final digits = newValue.text.replaceAll(' ', '');
    final buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) {
        buffer.write(' ');
      }

      buffer.write(digits[i]);
    }

    final text = buffer.toString();

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(
        offset: text.length,
      ),
    );
  }
}

// EXPIRY FORMATTER
class _ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final digits = newValue.text.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    );

    final limited =
    digits.length > 4 ? digits.substring(0, 4) : digits;

    String text = limited;

    if (limited.length > 2) {
      text =
      '${limited.substring(0, 2)} / ${limited.substring(2)}';
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(
        offset: text.length,
      ),
    );
  }
}
