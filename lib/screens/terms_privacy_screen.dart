
import 'package:flutter/material.dart';

class TermsPrivacyScreen extends StatefulWidget {
  const TermsPrivacyScreen({super.key});

  @override
  State<TermsPrivacyScreen> createState() =>
      _TermsPrivacyScreenState();
}

class _TermsPrivacyScreenState extends State<TermsPrivacyScreen> {
  static bool hasUnreadNotification = true;

  int selectedTab = 0;

  static const Color appBackground = Color(0xFFF4F8FB);
  static const Color primaryText = Color(0xFF18181B);
  static const Color bodyText = Color(0xFF52525B);
  static const Color secondaryText = Color(0xFF71717A);
  static const Color borderColor = Color(0xFFD4D4D8);
  static const Color primaryBlue = Color(0xFF004097);
  static const Color unreadGreen = Color(0xFF22C55E);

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
            width: 148,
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
                const Expanded(
                  child: Text(
                    'Terms & Privacy',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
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

  Widget _buildTabs() {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: Row(
        children: [
          _buildTab(
            title: 'Terms of Use',
            index: 0,
          ),
          _buildTab(
            title: 'Privacy Policy',
            index: 1,
          ),
        ],
      ),
    );
  }

  Widget _buildTab({
    required String title,
    required int index,
  }) {
    final bool isActive = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isActive ? primaryBlue : borderColor,
                width: isActive ? 2 : 1,
              ),
            ),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              fontWeight:
              isActive ? FontWeight.w600 : FontWeight.w400,
              height: 1.5,
              color: isActive ? primaryText : secondaryText,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String heading,
    required String content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1.5,
            color: primaryText,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          content,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.5,
            color: bodyText,
          ),
        ),
      ],
    );
  }

  Widget _buildTermsContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSection(
          heading: '1. Introduction',
          content:
          'Legal text goes here. Replace this placeholder with your approved Terms of Use.',
        ),
        const SizedBox(height: 16),
        _buildSection(
          heading: '2. Use of Services',
          content:
          'Legal text goes here. Replace this placeholder with your approved Terms of Use.',
        ),
      ],
    );
  }

  Widget _buildPrivacyContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSection(
          heading: '1. Information We Collect',
          content:
          'Legal text goes here. Replace this placeholder with your approved Privacy Policy.',
        ),
        const SizedBox(height: 16),
        _buildSection(
          heading: '2. How We Use Your Information',
          content:
          'Legal text goes here. Replace this placeholder with your approved Privacy Policy.',
        ),
      ],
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
            _buildTabs(),
            const SizedBox(height: 16),
            const Text(
              'Last updated: Oct 2026',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10,
                fontWeight: FontWeight.w400,
                height: 1.5,
                color: secondaryText,
              ),
            ),
            const SizedBox(height: 16),
            if (selectedTab == 0)
              _buildTermsContent()
            else
              _buildPrivacyContent(),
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
