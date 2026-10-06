import 'package:flutter/material.dart';
import '../services/json_service.dart';
import 'certificate_screen.dart';

class VerifyCertificateScreen extends StatelessWidget {
  const VerifyCertificateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: JsonService.loadVerifyCertificate(),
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
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
            ),
          );
        }

        final data = snapshot.data!;

        final title = data['title'];
        final qrInstruction = data['qrInstruction'];
        final manualVerificationTitle =
        data['manualVerificationTitle'];
        final certificateNumber = data['certificateNumber'];
        final verifyButton = data['verifyButton'];
        final verificationResultsTitle =
        data['verificationResultsTitle'];

        final result =
        Map<String, dynamic>.from(data['result']);

        return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Column(
              children: [
                // ============================================================
                // HEADER / STATUS AREA
                // ============================================================
                SizedBox(
                  height: 72,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 21,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          title,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                  ),
                ),

                // ============================================================
                // CURVED DISPLAY
                // Width: 390
                // Top: 119
                // Radius: 25
                // ============================================================
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3F6FA),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        16,
                        26,
                        16,
                        30,
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.center,
                        children: [
                          // ==================================================
                          // SCANNER CONTAINER
                          // 358 x 240
                          // Padding: 20
                          // Gap: 12
                          // Radius: 16
                          // ==================================================
                          Container(
                            width: 358,
                            height: 240,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                              BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                  Colors.black.withOpacity(0.07),
                                  blurRadius: 12,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                // ==========================================
                                // VIEWFINDER
                                // 140 x 140
                                // Radius: 12
                                // Border: 3
                                // Dash: 15 / 10
                                // ==========================================
                                SizedBox(
                                  width: 140,
                                  height: 140,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      CustomPaint(
                                        size:
                                        const Size(140, 140),
                                        painter:
                                        _DashedBorderPainter(),
                                      ),

                                      // ====================================
                                      // QR CODE
                                      // 44 x 44
                                      // Opacity: 0.15
                                      // ====================================
                                      Opacity(
                                        opacity: 0.15,
                                        child: Image.asset(
                                          'assets/images/qr-code.png',
                                          width: 44,
                                          height: 44,
                                          fit: BoxFit.contain,
                                          errorBuilder: (
                                              context,
                                              error,
                                              stackTrace,
                                              ) {
                                            return const Icon(
                                              Icons.qr_code_2,
                                              size: 44,
                                              color:
                                              Color(0xFF252525),
                                            );
                                          },
                                        ),
                                      ),

                                      // ====================================
                                      // RED SCAN LINE
                                      // ====================================
                                      Positioned(
                                        left: 8,
                                        right: 8,
                                        child: Container(
                                          height: 2,
                                          color: const Color(
                                            0xFFFF4B4B,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // ==========================================
                                // ALIGN QR CODE WITHIN FRAME
                                // 179 x 20
                                // Poppins SemiBold 13
                                // ==========================================
                                SizedBox(
                                  width: 179,
                                  height: 20,
                                  child: Text(
                                    qrInstruction,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow:
                                    TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF6B6D77),
                                      fontFamily: 'Poppins',
                                      fontSize: 13,
                                      fontWeight:
                                      FontWeight.w600,
                                      height: 1.0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),

                          // ==================================================
                          // MANUAL SECTION
                          // 358 x 73
                          // Gap: 10
                          // ==================================================
                          SizedBox(
                            width: 358,
                            height: 73,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                // ==========================================
                                // OR VERIFY MANUALLY
                                // EXACT: 130 x 18
                                // ==========================================
                                SizedBox(
                                  width: 130,
                                  height: 18,
                                  child: FittedBox(
                                    alignment:
                                    Alignment.centerLeft,
                                    fit: BoxFit.contain,
                                    child: Text(
                                      manualVerificationTitle,
                                      maxLines: 1,
                                      style: const TextStyle(
                                        color:
                                        Color(0xFF6C6D75),
                                        fontFamily: 'Poppins',
                                        fontSize: 12,
                                        fontWeight:
                                        FontWeight.w700,
                                        height: 1.0,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 10),

                                // ==========================================
                                // INPUT + VERIFY BUTTON
                                // ==========================================
                                SizedBox(
                                  height: 45,
                                  child: Row(
                                    children: [
                                      // ====================================
                                      // TEXT INPUT
                                      // 268 x 45
                                      // ====================================
                                      SizedBox(
                                        width: 268,
                                        height: 45,
                                        child: TextField(
                                          controller:
                                          TextEditingController(
                                            text:
                                            certificateNumber,
                                          ),
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(0xFF252525),
                                            fontFamily: 'Poppins',
                                            fontSize: 14,
                                            fontWeight:
                                            FontWeight.w400,
                                            height: 1.0,
                                          ),
                                          decoration:
                                          InputDecoration(
                                            filled: true,
                                            fillColor:
                                            Colors.white,
                                            contentPadding:
                                            const EdgeInsets
                                                .fromLTRB(
                                              16,
                                              12,
                                              16,
                                              12,
                                            ),
                                            border:
                                            OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius
                                                  .circular(8),
                                              borderSide:
                                              const BorderSide(
                                                color: Color(
                                                    0xFFD1D1D1),
                                                width: 1,
                                              ),
                                            ),
                                            enabledBorder:
                                            OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius
                                                  .circular(8),
                                              borderSide:
                                              const BorderSide(
                                                color: Color(
                                                    0xFFD1D1D1),
                                                width: 1,
                                              ),
                                            ),
                                            focusedBorder:
                                            OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius
                                                  .circular(8),
                                              borderSide:
                                              const BorderSide(
                                                color: Color(
                                                    0xFFD1D1D1),
                                                width: 1,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(width: 8),

                                      // ====================================
                                      // VERIFY BUTTON
                                      // 82 x 45
                                      // ====================================
                                      SizedBox(
                                        width: 82,
                                        height: 45,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                const CertificateScreen(),
                                              ),
                                            );
                                          },
                                          style: ElevatedButton
                                              .styleFrom(
                                            backgroundColor:
                                            const Color(
                                                0xFF0754A8),
                                            foregroundColor:
                                            Colors.white,
                                            padding:
                                            const EdgeInsets
                                                .fromLTRB(
                                              20,
                                              12,
                                              20,
                                              12,
                                            ),
                                            minimumSize:
                                            const Size(82, 45),
                                            shape:
                                            RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius
                                                  .circular(78),
                                            ),
                                            elevation: 0,
                                          ),
                                          child: Text(
                                            verifyButton,
                                            maxLines: 1,
                                            overflow:
                                            TextOverflow
                                                .ellipsis,
                                            style:
                                            const TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 14,
                                              fontWeight:
                                              FontWeight.w600,
                                              height: 1.0,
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

                          const SizedBox(height: 20),

                          // ==================================================
                          // RESULT SECTION
                          // 358 x 148
                          // Gap: 12
                          // ==================================================
                          SizedBox(
                            width: 358,
                            height: 148,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                // ==========================================
                                // VERIFICATION RESULTS
                                // EXACT: 137 x 18
                                // ==========================================
                                SizedBox(
                                  width: 137,
                                  height: 18,
                                  child: FittedBox(
                                    alignment:
                                    Alignment.centerLeft,
                                    fit: BoxFit.contain,
                                    child: Text(
                                      verificationResultsTitle,
                                      maxLines: 1,
                                      style: const TextStyle(
                                        color:
                                        Color(0xFF6C6D75),
                                        fontFamily: 'Poppins',
                                        fontSize: 12,
                                        fontWeight:
                                        FontWeight.w700,
                                        height: 1.0,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // ==========================================
                                // RESULT CARD
                                // ==========================================
                                Container(
                                  width: 358,
                                  height: 118,
                                  padding:
                                  const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color:
                                    const Color(0xFFE9FFF6),
                                    borderRadius:
                                    BorderRadius.circular(11),
                                    border: Border.all(
                                      color: const Color(
                                          0xFF64E6B5),
                                      width: 1,
                                    ),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      // ====================================
                                      // STATUS BADGE
                                      // 24 x 24
                                      // ====================================
                                      Container(
                                        width: 24,
                                        height: 24,
                                        decoration:
                                        const BoxDecoration(
                                          color:
                                          Color(0xFF08B982),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      // ====================================
                                      // INFO STACK
                                      // 290 x 86
                                      // Gap: 4
                                      // ====================================
                                      SizedBox(
                                        width: 290,
                                        height: 86,
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                          children: [
                                            // ==============================
                                            // VALID CERTIFICATE
                                            // 118 x 21
                                            // ==============================
                                            SizedBox(
                                              width: 118,
                                              height: 21,
                                              child: Text(
                                                result['status'],
                                                maxLines: 1,
                                                overflow:
                                                TextOverflow
                                                    .ellipsis,
                                                style:
                                                const TextStyle(
                                                  color: Color(
                                                      0xFF202124),
                                                  fontFamily:
                                                  'Poppins',
                                                  fontSize: 14,
                                                  fontWeight:
                                                  FontWeight
                                                      .w700,
                                                  height: 1.0,
                                                ),
                                              ),
                                            ),

                                            const SizedBox(
                                                height: 4),

                                            // ==============================
                                            // RECIPIENT
                                            // ==============================
                                            RichText(
                                              maxLines: 1,
                                              overflow:
                                              TextOverflow
                                                  .ellipsis,
                                              text: TextSpan(
                                                style:
                                                const TextStyle(
                                                  color: Color(
                                                      0xFF666872),
                                                  fontFamily:
                                                  'Poppins',
                                                  fontSize: 12,
                                                  fontWeight:
                                                  FontWeight
                                                      .w400,
                                                  height: 1.0,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                    '${result['recipientLabel']} ',
                                                  ),
                                                  TextSpan(
                                                    text: result[
                                                    'recipient'],
                                                    style:
                                                    const TextStyle(
                                                      color: Color(
                                                          0xFF252525),
                                                      fontFamily:
                                                      'Poppins',
                                                      fontSize: 12,
                                                      fontWeight:
                                                      FontWeight
                                                          .w700,
                                                      height: 1.0,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            const SizedBox(
                                                height: 4),

                                            // ==============================
                                            // COURSE
                                            // ==============================
                                            RichText(
                                              maxLines: 1,
                                              overflow:
                                              TextOverflow
                                                  .ellipsis,
                                              text: TextSpan(
                                                style:
                                                const TextStyle(
                                                  color: Color(
                                                      0xFF666872),
                                                  fontFamily:
                                                  'Poppins',
                                                  fontSize: 12,
                                                  fontWeight:
                                                  FontWeight
                                                      .w400,
                                                  height: 1.0,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                    '${result['courseLabel']} ',
                                                  ),
                                                  TextSpan(
                                                    text: result[
                                                    'course'],
                                                    style:
                                                    const TextStyle(
                                                      color: Color(
                                                          0xFF252525),
                                                      fontFamily:
                                                      'Poppins',
                                                      fontSize: 12,
                                                      fontWeight:
                                                      FontWeight
                                                          .w700,
                                                      height: 1.0,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            const SizedBox(
                                                height: 4),

                                            // ==============================
                                            // ISSUED BY + DATE
                                            // ==============================
                                            Text(
                                              '${result['issuedBy']} • ${result['verifiedDate']}',
                                              maxLines: 1,
                                              overflow:
                                              TextOverflow
                                                  .ellipsis,
                                              style:
                                              const TextStyle(
                                                color: Color(
                                                    0xFF666872),
                                                fontFamily:
                                                'Poppins',
                                                fontSize: 11,
                                                fontWeight:
                                                FontWeight.w400,
                                                height: 1.0,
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

// ============================================================================
// DASHED VIEWFINDER BORDER
// Width  : 140
// Height : 140
// Border : 3px
// Radius : 12px
// Dashes : 15px
// Space  : 10px
// ============================================================================

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final paint = Paint()
      ..color = const Color(0xFF252525)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    const double dashWidth = 15.0;
    const double dashSpace = 10.0;
    const double radius = 12.0;

    final RRect roundedRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        1.5,
        1.5,
        size.width - 3,
        size.height - 3,
      ),
      const Radius.circular(radius),
    );

    final Path path = Path()..addRRect(roundedRect);

    final metrics = path.computeMetrics();

    for (final metric in metrics) {
      double distance = 0;

      while (distance < metric.length) {
        final double next = distance + dashWidth;

        canvas.drawPath(
          metric.extractPath(
            distance,
            next > metric.length
                ? metric.length
                : next,
          ),
          paint,
        );

        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(
      covariant CustomPainter oldDelegate,
      ) {
    return false;
  }
}