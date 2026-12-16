
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MyCertificatesScreen extends StatefulWidget {
  const MyCertificatesScreen({super.key});

  @override
  State<MyCertificatesScreen> createState() =>
      _MyCertificatesScreenState();
}

class _MyCertificatesScreenState
    extends State<MyCertificatesScreen> {
  static const Color primaryBlue = Color(0xFF004097);
  static const Color backgroundColor = Color(0xFFF4F8FB);

  // Notification green indicator
  bool hasUnreadNotifications = true;

  // Certificate data
  // Empty list = Empty State
  final List<Map<String, String>> certificates = [
    {
      'title': 'Introduction to Strength & Training',
      'date': 'Issued on Oct 24, 2026',
      'id': 'CERT-8894-902',
    },
  ];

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
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: certificates.isNotEmpty
                      ? _buildCertificatesList()
                      : _buildEmptyState(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // APP HEADER - 390 x 72

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // LEADING - 140 x 21

          SizedBox(
            width: 140,
            height: 21,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const SizedBox(
                    width: 20,
                    height: 21,
                    child: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const SizedBox(
                  width: 108,
                  height: 21,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'My Certificates',
                      maxLines: 1,
                      overflow: TextOverflow.visible,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // NOTIFICATION BELL - 24 x 24

          GestureDetector(
            onTap: () async {
              await Navigator.pushNamed(
                context,
                '/notifications',
              );

              if (!mounted) return;

              setState(() {
                hasUnreadNotifications = false;
              });
            },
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

                  if (hasUnreadNotifications)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF22C55E),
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

  // POPULATED CERTIFICATES STATE

  Widget _buildCertificatesList() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        20,
        24,
        20,
        32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...certificates.map(
                (certificate) =>
                _buildCertificateCard(certificate),
          ),
          const SizedBox(height: 16),
          _buildVerifyButton(),
        ],
      ),
    );
  }

  // CERTIFICATE CARD - 350 x 112

  Widget _buildCertificateCard(
      Map<String, String> certificate,
      ) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/certificate');
      },
      child: Container(
        width: double.infinity,
        height: 112,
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
        child: Row(
          children: [
            // CERTIFICATE IMAGE

            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFD8E9FF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/certificate_card.png',
                  width: 44,
                  height: 44,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.workspace_premium_outlined,
                      color: primaryBlue,
                      size: 26,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(width: 12),

            // CERTIFICATE DETAILS

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    certificate['title'] ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      color: Color(0xFF18181B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    certificate['date'] ?? '',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                      color: Color(0xFF71717A),
                    ),
                  ),
                  Text(
                    certificate['id'] ?? '',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                      color: Color(0xFF71717A),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            const Icon(
              Icons.chevron_right,
              size: 16,
              color: Color(0xFF71717A),
            ),
          ],
        ),
      ),
    );
  }

  // VERIFY CERTIFICATE BUTTON - 350 x 48

  Widget _buildVerifyButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/verify-certificate',
          );
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: primaryBlue,
          side: const BorderSide(
            color: primaryBlue,
            width: 1.5,
          ),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
          ),
        ),
        child: const Text(
          'Verify a Certificate',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1.5,
            color: primaryBlue,
          ),
        ),
      ),
    );
  }

  // EMPTY STATE - FIGMA DESIGN

  Widget _buildEmptyState() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          20,
          24,
          20,
          32,
        ),
        child: Column(
          children: [
            // TOP SPACER - 350 x 207

            const SizedBox(height: 207),

            // EMPTY STATE CONTENT - 350 x 162

            SizedBox(
              width: double.infinity,
              height: 162,
              child: Column(
                children: [
                  // AWARD ICON CIRCLE - 96 x 96

                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.10),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Image.asset(
                      'assets/images/empty_certificate_award.png',
                      width: 32,
                      height: 32,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.workspace_premium_outlined,
                          size: 32,
                          color: primaryBlue,
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // EMPTY STATE MESSAGE - 350 x 50

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: Column(
                      children: [
                        // TITLE - 148 x 24

                        const SizedBox(
                          width: double.infinity,
                          height: 24,
                          child: Center(
                            child: Text(
                              'No certificates yet',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                height: 1.5,
                                color: Color(0xFF18181B),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        // DESCRIPTION - 350 x 18

                        const SizedBox(
                          width: double.infinity,
                          height: 18,
                          child: Center(
                            child: Text(
                              'Pass a final exam to earn your first verified certificate.',
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.visible,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                height: 1.5,
                                color: Color(0xFF52525B),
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

            // GO TO MY COURSES BUTTON - 350 x 48

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBlue,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                ),
                child: const Text(
                  'Go to My Courses',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // BOTTOM SPACER - 350 x 207

            const SizedBox(height: 207),
          ],
        ),
      ),
    );
  }
}
