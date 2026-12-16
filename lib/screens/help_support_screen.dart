import 'package:flutter/material.dart';
import 'payments_refunds_screen.dart';
import 'contact_support_screen.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  static bool hasUnreadNotification = true;

  final TextEditingController searchController =
  TextEditingController();

  static const Color primaryBlue = Color(0xFF004097);
  static const Color appBackground = Color(0xFFF4F8FB);
  static const Color primaryText = Color(0xFF18181B);
  static const Color secondaryText = Color(0xFF52525B);
  static const Color unreadGreen = Color(0xFF22C55E);

  final List<Map<String, String>> topics = [
    {
      'title': 'Payments & Refunds',
      'asset': 'assets/images/payment.png',
    },
    {
      'title': 'Courses & Learning',
      'asset': 'assets/images/learning.png',
    },
    {
      'title': 'Certificates',
      'asset': 'assets/images/certificate_card.png',
    },
    {
      'title': 'Wallet & Rewards',
      'asset': 'assets/images/wallet.png',
    },
    {
      'title': 'Account & KYC',
      'asset': 'assets/images/identity.png',
    },
  ];

  List<Map<String, String>> get filteredTopics {
    final query = searchController.text.toLowerCase().trim();

    if (query.isEmpty) {
      return topics;
    }

    return topics.where((topic) {
      return topic['title']!.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _openNotifications() async {
    setState(() {
      hasUnreadNotification = false;
    });

    await Navigator.pushNamed(context, '/notifications');
  }

  void _openTopic(String title) {
    if (title == 'Payments & Refunds') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const PaymentsRefundsScreen(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$title page coming soon'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _openContactSupport() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ContactSupportScreen(),
      ),
    );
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
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back,
                  size: 20,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Help & Support',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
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

  Widget _buildSearchField() {
    return Container(
      width: double.infinity,
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            size: 20,
            color: secondaryText,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {});
              },
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                color: primaryText,
              ),
              decoration: const InputDecoration(
                hintText: 'Search for help...',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  color: Color(0xFF9CA3AF),
                ),
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
          if (searchController.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                searchController.clear();
                setState(() {});
              },
              child: const Icon(
                Icons.close,
                size: 18,
                color: secondaryText,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTopicRow(Map<String, String> topic) {
    return GestureDetector(
      onTap: () => _openTopic(topic['title']!),
      child: Container(
        width: double.infinity,
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        color: Colors.transparent,
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: appBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(7),
                child: Image.asset(
                  topic['asset']!,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.help_outline,
                      size: 20,
                      color: primaryBlue,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                topic['title']!,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: primaryText,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 20,
              color: secondaryText,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularTopics() {
    final visibleTopics = filteredTopics;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Popular Topics',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: primaryText,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: visibleTopics.isEmpty
              ? const Padding(
            padding: EdgeInsets.all(20),
            child: Center(
              child: Text(
                'No topics found',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  color: secondaryText,
                ),
              ),
            ),
          )
              : Column(
            children: [
              for (int i = 0; i < visibleTopics.length; i++) ...[
                _buildTopicRow(visibleTopics[i]),
                if (i != visibleTopics.length - 1)
                  const Divider(
                    height: 1,
                    thickness: 0.5,
                    indent: 12,
                    endIndent: 12,
                    color: Color(0xFFE5E7EB),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactSupport() {
    return GestureDetector(
      onTap: _openContactSupport,
      child: Container(
        width: double.infinity,
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 36,
              height: 36,
              child: Image.asset(
                'assets/images/contact.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.support_agent,
                    size: 24,
                    color: primaryBlue,
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Contact Support',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: primaryText,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 20,
              color: secondaryText,
            ),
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
            _buildSearchField(),
            const SizedBox(height: 24),
            _buildPopularTopics(),
            const SizedBox(height: 16),
            _buildContactSupport(),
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
