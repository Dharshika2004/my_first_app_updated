import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/json_service.dart';

class CertificateScreen extends StatelessWidget {
  const CertificateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: FutureBuilder<Map<String, dynamic>>(
        future: JsonService.loadCertificate(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              backgroundColor: Colors.black,
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return const Scaffold(
              backgroundColor: Colors.black,
              body: Center(
                child: Text(
                  'Unable to load certificate',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          }

          final data = snapshot.data!;

          return Scaffold(
            backgroundColor: Colors.black,
            body: SafeArea(
              top: false,
              bottom: true,
              child: Column(
                children: [
                  // BLACK HEADER
                  Container(
                    width: double.infinity,
                    height: 119,
                    color: Colors.black,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 21,
                        top: 51,
                      ),
                      child: SizedBox(
                        width: 350,
                        height: 40,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 40,
                              height: 40,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Course Complete',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                height: 24 / 18,
                                letterSpacing: 0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // MAIN BODY WITH CURVED TOP CORNERS
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF4F7FB),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25),
                        ),
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(
                          16,
                          19,
                          16,
                          28,
                        ),
                        child: Column(
                          children: [
                            // CONGRATULATIONS CARD
                            SizedBox(
                              width: 358,
                              height: 128,
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEFFFF7),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFF71E8B8),
                                    width: 1,
                                  ),
                                ),
                                child: OverflowBox(
                                  alignment: Alignment.topCenter,
                                  minWidth: 330,
                                  maxWidth: 330,
                                  minHeight: 100,
                                  maxHeight: 100,
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        width: 44,
                                        height: 44,
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            color: Color(0xFF08B982),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: 27,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      SizedBox(
                                        width: 330,
                                        height: 46,
                                        child: Column(
                                          children: [
                                            SizedBox(
                                              width: 330,
                                              height: 24,
                                              child: Text(
                                                data['successTitle']
                                                    ?.toString() ??
                                                    '',
                                                textAlign: TextAlign.center,
                                                maxLines: 1,
                                                overflow:
                                                TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: Color(0xFF005E48),
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w800,
                                                  fontStyle: FontStyle.normal,
                                                  height: 24 / 18,
                                                  letterSpacing: 0,
                                                ),
                                              ),
                                            ),

                                            const SizedBox(height: 4),

                                            SizedBox(
                                              width: 330,
                                              height: 18,
                                              child: Text(
                                                data['successMessage']
                                                    ?.toString() ??
                                                    '',
                                                textAlign: TextAlign.center,
                                                maxLines: 1,
                                                overflow:
                                                TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: Color(0xFF00785B),
                                                  fontFamily: 'Inter',
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w400,
                                                  fontStyle: FontStyle.normal,
                                                  height: 18 / 13,
                                                  letterSpacing: 0,
                                                ),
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

                            const SizedBox(height: 15),

                            // OFFICIAL CERTIFICATE
                            SizedBox(
                              width: 358,
                              height: 248,
                              child: Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0xFF0754A8),
                                    width: 2.5,
                                  ),
                                ),
                                child: ClipRect(
                                  child: OverflowBox(
                                    alignment: Alignment.topLeft,
                                    minWidth: 318,
                                    maxWidth: 318,
                                    minHeight: 208,
                                    maxHeight: 208,
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        // CERTIFICATE BADGE
                                        SizedBox(
                                          width: 130,
                                          height: 20,
                                          child: Container(
                                            padding: const EdgeInsets.only(
                                              top: 4,
                                              right: 8,
                                              bottom: 4,
                                              left: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                              const Color(0xFF0754A8),
                                              borderRadius:
                                              BorderRadius.circular(4),
                                            ),
                                            child: Text(
                                              data['certificateLabel']
                                                  ?.toString() ??
                                                  '',
                                              maxLines: 1,
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w700,
                                                height: 1.2,
                                                letterSpacing: 0,
                                              ),
                                            ),
                                          ),
                                        ),

                                        const SizedBox(height: 16),

                                        // COURSE DETAILS
                                        SizedBox(
                                          width: 318,
                                          height: 100,
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width: 318,
                                                height: 48,
                                                child: Text(
                                                  data['courseTitle']
                                                      ?.toString() ??
                                                      '',
                                                  maxLines: 2,
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    color:
                                                    Color(0xFF202124),
                                                    fontSize: 18,
                                                    fontWeight:
                                                    FontWeight.w800,
                                                    height: 24 / 18,
                                                    letterSpacing: 0,
                                                  ),
                                                ),
                                              ),

                                              const SizedBox(height: 8),

                                              SizedBox(
                                                width: 318,
                                                height: 18,
                                                child: RichText(
                                                  maxLines: 1,
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                  text: TextSpan(
                                                    style: const TextStyle(
                                                      color:
                                                      Color(0xFF737580),
                                                      fontSize: 13,
                                                      fontWeight:
                                                      FontWeight.w400,
                                                      height: 18 / 13,
                                                    ),
                                                    children: [
                                                      TextSpan(
                                                        text:
                                                        '${data['recipientLabel'] ?? ''} ',
                                                        style:
                                                        const TextStyle(
                                                          fontWeight:
                                                          FontWeight.w600,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: data['recipient']
                                                            ?.toString() ??
                                                            '',
                                                        style:
                                                        const TextStyle(
                                                          fontWeight:
                                                          FontWeight.w700,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),

                                              const SizedBox(height: 8),

                                              SizedBox(
                                                width: 318,
                                                height: 18,
                                                child: Text(
                                                  '${data['issuedLabel'] ?? ''} ${data['issuedDate'] ?? ''} • ${data['certificateIdLabel'] ?? ''} ${data['certificateId'] ?? ''}',
                                                  maxLines: 1,
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    color:
                                                    Color(0xFF9A9CA8),
                                                    fontSize: 11,
                                                    fontWeight:
                                                    FontWeight.w400,
                                                    height: 18 / 11,
                                                    letterSpacing: 0,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        const SizedBox(height: 16),

                                        // SIGNATURE + QR
                                        SizedBox(
                                          width: 318,
                                          height: 56,
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceBetween,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                            children: [
                                              // AUTHORIZED SEAL
                                              SizedBox(
                                                width: 100,
                                                height: 17,
                                                child: Column(
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment
                                                      .start,
                                                  children: [
                                                    Container(
                                                      width: 100,
                                                      height: 1,
                                                      color: const Color(
                                                        0xFFD0D0D0,
                                                      ),
                                                    ),

                                                    const SizedBox(height: 4),

                                                    // 100 x 12 TEXT AREA
                                                    SizedBox(
                                                      width: 100,
                                                      height: 12,
                                                      child: Align(
                                                        alignment:
                                                        Alignment.topLeft,
                                                        child: Text(
                                                          data[
                                                          'authorizedSeal']
                                                              ?.toString() ??
                                                              '',
                                                          maxLines: 1,
                                                          softWrap: false,
                                                          overflow:
                                                          TextOverflow
                                                              .visible,
                                                          style:
                                                          const TextStyle(
                                                            color: Color(
                                                              0xFF656872,
                                                            ),
                                                            fontSize: 10,
                                                            fontWeight:
                                                            FontWeight
                                                                .w400,
                                                            fontStyle:
                                                            FontStyle
                                                                .normal,
                                                            height: 1.2,
                                                            letterSpacing: 0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              // QR PLACEHOLDER
                                              SizedBox(
                                                width: 56,
                                                height: 56,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: const Color(
                                                      0xFFF5F5F7,
                                                    ),
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                      4,
                                                    ),
                                                    border: Border.all(
                                                      color: const Color(
                                                        0xFFD3D3D8,
                                                      ),
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: const Center(
                                                    child: Icon(
                                                      Icons.qr_code_2,
                                                      size: 29,
                                                      color: Color(
                                                        0xFF70727A,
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
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            // DOWNLOAD + SHARE
                            SizedBox(
                              width: 358,
                              height: 98,
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: 358,
                                    height: 44,
                                    child: ElevatedButton.icon(
                                      onPressed: () {},
                                      icon: const Icon(
                                        Icons.download,
                                        size: 18,
                                      ),
                                      label: Text(
                                        data['downloadButton']
                                            ?.toString() ??
                                            '',
                                        maxLines: 1,
                                        overflow:
                                        TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          height: 1,
                                          letterSpacing: 0,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                        const Color(0xFF0754A8),
                                        foregroundColor: Colors.white,
                                        elevation: 0,
                                        padding:
                                        const EdgeInsets.all(12),
                                        shape:
                                        RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(58),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  SizedBox(
                                    width: 358,
                                    height: 44,
                                    child: OutlinedButton.icon(
                                      onPressed: () {},
                                      icon: const Icon(
                                        Icons.ios_share,
                                        size: 18,
                                      ),
                                      label: Text(
                                        data['shareButton']
                                            ?.toString() ??
                                            '',
                                        maxLines: 1,
                                        overflow:
                                        TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          height: 1,
                                          letterSpacing: 0,
                                        ),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor:
                                        const Color(0xFF0754A8),
                                        padding:
                                        const EdgeInsets.all(12),
                                        side: const BorderSide(
                                          color: Color(0xFF0754A8),
                                          width: 1,
                                        ),
                                        shape:
                                        RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(58),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            // SECURE QR VERIFICATION
                            SizedBox(
                              width: 358,
                              height: 70,
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                  BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                      Colors.black.withOpacity(0.05),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: Image.asset(
                                        'assets/images/secure_qr_verification_logo.png',
                                        width: 24,
                                        height: 24,
                                        fit: BoxFit.contain,
                                        errorBuilder: (
                                            context,
                                            error,
                                            stackTrace,
                                            ) {
                                          return const Icon(
                                            Icons.shield,
                                            color:
                                            Color(0xFF1769C2),
                                            size: 24,
                                          );
                                        },
                                      ),
                                    ),

                                    const SizedBox(width: 12),

                                    SizedBox(
                                      width: 298,
                                      height: 46,
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 298,
                                            height: 16,
                                            child: Text(
                                              data['secureQrTitle']
                                                  ?.toString() ??
                                                  '',
                                              maxLines: 1,
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color:
                                                Color(0xFF0754A8),
                                                fontSize: 13,
                                                fontWeight:
                                                FontWeight.w700,
                                                height: 1,
                                                letterSpacing: 0,
                                              ),
                                            ),
                                          ),

                                          const SizedBox(height: 2),

                                          SizedBox(
                                            width: 298,
                                            height: 28,
                                            child: Text(
                                              data['secureQrMessage']
                                                  ?.toString() ??
                                                  '',
                                              maxLines: 2,
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color:
                                                Color(0xFF666872),
                                                fontSize: 11,
                                                fontWeight:
                                                FontWeight.w400,
                                                height: 14 / 11,
                                                letterSpacing: 0,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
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
      ),
    );
  }
}