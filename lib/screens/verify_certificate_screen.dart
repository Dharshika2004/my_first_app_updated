
import 'package:flutter/material.dart';
import '../services/json_service.dart';

class VerifyCertificateScreen extends StatefulWidget {
  const VerifyCertificateScreen({super.key});

  @override
  State<VerifyCertificateScreen> createState() =>
      _VerifyCertificateScreenState();
}

class _VerifyCertificateScreenState
    extends State<VerifyCertificateScreen> {
  late Future<Map<String, dynamic>> _verifyFuture;

  final TextEditingController _certificateController =
  TextEditingController();

  bool _initialized = false;
  bool _isValid = true;
  bool _notificationOn = true;

  static const String validCertificateId = 'CERT-8894-902';

  @override
  void initState() {
    super.initState();
    _verifyFuture = JsonService.loadVerifyCertificate();
  }

  @override
  void dispose() {
    _certificateController.dispose();
    super.dispose();
  }

  void _verifyCertificate() {
    final enteredId =
    _certificateController.text.trim().toUpperCase();

    setState(() {
      _isValid = enteredId == validCertificateId;
    });
  }

  void _openNotifications() {
    setState(() {
      _notificationOn = false;
    });

    Navigator.pushNamed(context, '/notifications');
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: _verifyFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            ),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: Text(
                'Unable to load certificate verification',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        }

        final data = snapshot.data!;

        final title = data['title']?.toString() ??
            'Verify Certificate';

        final qrInstruction =
            data['qrInstruction']?.toString() ??
                'Align QR code within frame';

        final manualTitle =
            data['manualVerificationTitle']?.toString() ??
                'Or verify manually';

        final certificateNumber =
            data['certificateNumber']?.toString() ??
                validCertificateId;

        final verifyButton =
            data['verifyButton']?.toString() ?? 'Verify';

        final resultsTitle =
            data['verificationResultsTitle']?.toString() ??
                'Verification Results';

        final result = Map<String, dynamic>.from(
          data['result'] ?? {},
        );

        if (!_initialized) {
          _certificateController.text = certificateNumber;
          _isValid = certificateNumber.toUpperCase() ==
              validCertificateId;
          _initialized = true;
        }

        final recipient =
            result['recipient']?.toString() ?? 'Guru Siddharth';

        final course =
            result['course']?.toString() ??
                'Introduction to Strength & Training';

        final issuedBy =
            result['issuedBy']?.toString() ?? 'Unschool';

        final verifiedDate =
            result['verifiedDate']?.toString() ?? 'Oct 2026';

        return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                // HEADER
                Container(
                  height: 72,
                  width: double.infinity,
                  color: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 152,
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: const SizedBox(
                                width: 20,
                                height: 40,
                                child: Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            SizedBox(
                              width: 120,
                              child: Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: _openNotifications,
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              const Icon(
                                Icons.notifications_none,
                                color: Colors.white,
                                size: 24,
                              ),
                              if (_notificationOn)
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF10B981),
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
                ),

                // SHEET
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF4F8FB),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        20,
                        24,
                        20,
                        32,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // QR SCANNER CARD
                          Container(
                            width: 350,
                            height: 226,
                            padding: const EdgeInsets.all(16),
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
                                Image.asset(
                                  'assets/images/scan-frame.png',
                                  width: 160,
                                  height: 160,
                                  fit: BoxFit.contain,
                                  errorBuilder: (
                                      context,
                                      error,
                                      stackTrace,
                                      ) {
                                    return Container(
                                      width: 160,
                                      height: 160,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: const Color(0xFF004097),
                                          width: 2,
                                        ),
                                        borderRadius:
                                        BorderRadius.circular(12),
                                      ),
                                      child: const Icon(
                                        Icons.qr_code_2,
                                        size: 55,
                                        color: Color(0xFF004097),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(height: 16),
                                SizedBox(
                                  width: 164,
                                  height: 18,
                                  child: Text(
                                    qrInstruction,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    style: const TextStyle(
                                      color: Color(0xFF71717A),
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          // VERIFY MANUALLY
                          SizedBox(
                            width: 350,
                            height: 71,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 116,
                                  height: 15,
                                  child: Text(
                                    manualTitle.toUpperCase(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF71717A),
                                      fontFamily: 'Poppins',
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.6,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: 350,
                                  height: 48,
                                  child: Row(
                                    children: [
                                      // INPUT
                                      SizedBox(
                                        width: 248,
                                        height: 48,
                                        child: TextField(
                                          controller:
                                          _certificateController,
                                          textCapitalization:
                                          TextCapitalization.characters,
                                          onSubmitted: (_) =>
                                              _verifyCertificate(),
                                          style: const TextStyle(
                                            color: Color(0xFF18181B),
                                            fontFamily: 'Poppins',
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                          decoration: InputDecoration(
                                            filled: true,
                                            fillColor: Colors.white,
                                            contentPadding:
                                            const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 13,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(8),
                                              borderSide: const BorderSide(
                                                color: Color(0xFFD4D4D8),
                                              ),
                                            ),
                                            enabledBorder:
                                            OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(8),
                                              borderSide: const BorderSide(
                                                color: Color(0xFFD4D4D8),
                                              ),
                                            ),
                                            focusedBorder:
                                            OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(8),
                                              borderSide: const BorderSide(
                                                color: Color(0xFF004097),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      // VERIFY BUTTON
                                      SizedBox(
                                        width: 90,
                                        height: 48,
                                        child: ElevatedButton(
                                          onPressed: _verifyCertificate,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                            const Color(0xFF004097),
                                            foregroundColor: Colors.white,
                                            elevation: 0,
                                            padding: EdgeInsets.zero,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(50),
                                            ),
                                          ),
                                          child: Text(
                                            verifyButton,
                                            style: const TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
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

                          const SizedBox(height: 16),

                          // VERIFICATION RESULTS
                          SizedBox(
                            width: 350,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 15,
                                  child: Text(
                                    resultsTitle.toUpperCase(),
                                    style: const TextStyle(
                                      color: Color(0xFF71717A),
                                      fontFamily: 'Poppins',
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.6,
                                      height: 1.5,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                // RESULT CARD
                                Container(
                                  width: 350,
                                  height: 113,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: _isValid
                                        ? const Color(0xFFECFDF5)
                                        : const Color(0xFFFEF2F2),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: _isValid
                                          ? const Color(0xFFA7F3D0)
                                          : const Color(0xFFFECACA),
                                      width: 1,
                                    ),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      // STATUS ICON
                                      SizedBox(
                                        width: 28,
                                        height: 28,
                                        child: Image.asset(
                                          _isValid
                                              ? 'assets/images/status_icon.png'
                                              : 'assets/images/invalid_icon.png',
                                          width: 28,
                                          height: 28,
                                          fit: BoxFit.contain,
                                          errorBuilder: (
                                              context,
                                              error,
                                              stackTrace,
                                              ) {
                                            return Container(
                                              decoration: BoxDecoration(
                                                color: _isValid
                                                    ? const Color(0xFF10B981)
                                                    : const Color(0xFFEF4444),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(
                                                _isValid
                                                    ? Icons.check
                                                    : Icons.close,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                            );
                                          },
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      // RESULT CONTENT
                                      SizedBox(
                                        width: 276,
                                        height: 79,
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: 21,
                                              child: Text(
                                                _isValid
                                                    ? 'Valid Certificate'
                                                    : 'Invalid Certificate',
                                                maxLines: 1,
                                                style: const TextStyle(
                                                  color: Color(0xFF18181B),
                                                  fontFamily: 'Poppins',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ),

                                            const SizedBox(height: 4),

                                            Expanded(
                                              child: Text(
                                                _isValid
                                                    ? 'Recipient: $recipient\n'
                                                    'Course: $course\n'
                                                    '$issuedBy • Verified $verifiedDate'
                                                    : 'The certificate ID was not found in our database. Please double-check the ID or try scanning again.',
                                                maxLines: 3,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: Color(0xFF71717A),
                                                  fontFamily: 'Poppins',
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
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
}
