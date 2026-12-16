
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui_loader.dart';

class AppHeader extends StatefulWidget
    implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final bool showProfileButton;
  final bool showNotificationButton;
  final VoidCallback? onBack;

  final Color backgroundColor;
  final Color titleColor;
  final Color notificationColor;
  final double height;
  final double titleSize;

  const AppHeader({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.showProfileButton = false,
    this.showNotificationButton = true,
    this.onBack,
    this.backgroundColor = Colors.black,
    this.titleColor = Colors.white,
    this.notificationColor = Colors.white,
    this.height = 72,
    this.titleSize = 19,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  void _goBack() {
    if (widget.onBack != null) {
      widget.onBack!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _showProfileMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 25),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD5D5D5),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Account',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF222222),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              _profileMenuItem(
                icon: Icons.login_outlined,
                title: 'Login / Sign Up',
                onTap: () {
                  Navigator.pop(sheetContext);
                  _showMessage('Login / Sign Up');
                },
              ),
              _profileMenuItem(
                icon: Icons.person_outline,
                title: 'Profile',
                onTap: () {
                  Navigator.pop(sheetContext);
                  _showMessage('Profile');
                },
              ),
              _profileMenuItem(
                icon: Icons.account_circle_outlined,
                title: 'Account Details',
                onTap: () {
                  Navigator.pop(sheetContext);
                  _showMessage('Account Details');
                },
              ),
              _profileMenuItem(
                icon: Icons.menu_book_outlined,
                title: 'Course Syllabus',
                onTap: () {
                  Navigator.pop(sheetContext);
                  _showMessage('Course Syllabus');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.black,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        content: Text(
          message,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _profileMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 54,
        margin: const EdgeInsets.only(bottom: 7),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F9FB),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Color(0xFFEAF2FF),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: const Color(0xFF0752A4),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF222222),
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF777777),
              size: 21,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: widget.height,
      color: widget.backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          if (widget.showBackButton) ...[
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _goBack,
              child: SizedBox(
                width: 24,
                height: widget.height,
                child: Center(
                  child: Icon(
                    Icons.arrow_back,
                    color: widget.titleColor,
                    size: 21,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],

          Expanded(
            child: Text(
              widget.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: widget.titleSize,
                fontWeight: FontWeight.w600,
                color: widget.titleColor,
              ),
            ),
          ),

          if (widget.showProfileButton)
            GestureDetector(
              onTap: _showProfileMenu,
              child: const Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(
                  Icons.person_outline,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),

          if (widget.showNotificationButton)
            AppNotificationButton(
              color: widget.notificationColor,
              iconSize: 29,
            ),
        ],
      ),
    );
  }
}

class AppNotificationButton extends StatefulWidget {
  final Color color;
  final double iconSize;

  const AppNotificationButton({
    super.key,
    this.color = Colors.white,
    this.iconSize = 29,
  });

  @override
  State<AppNotificationButton> createState() =>
      _AppNotificationButtonState();
}

class _AppNotificationButtonState
    extends State<AppNotificationButton> {
  List<dynamic> notifications = [];

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    try {
      final Map<String, dynamic> data = await loadUiData();
      final dynamic rawNotifications = data['notifications'];

      if (!mounted) return;

      setState(() {
        notifications = rawNotifications is List
            ? List<dynamic>.from(rawNotifications)
            : [];
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        notifications = [];
      });
    }
  }

  void _showNotificationPopup() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    if (notifications.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.black,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          content: Text(
            'No new notifications',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 13,
            ),
          ),
        ),
      );
      return;
    }

    for (final dynamic item in notifications) {
      String title = '';
      String message = '';

      if (item is Map) {
        title = item['title']?.toString() ?? '';
        message = item['message']?.toString() ??
            item['text']?.toString() ??
            '';

        if (message.isEmpty) {
          message = title;
        }
      } else {
        message = item.toString();
      }

      final String popupText =
      title.isNotEmpty ? '$title: $message' : message;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.black,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
          content: Text(
            popupText,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 13,
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 40,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _showNotificationPopup,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            SvgPicture.asset(
              'assets/images/notification_bell.svg',
              width: widget.iconSize,
              height: widget.iconSize,
              fit: BoxFit.contain,
              colorFilter: ColorFilter.mode(
                widget.color,
                BlendMode.srcIn,
              ),
              placeholderBuilder: (context) => Icon(
                Icons.notifications_none_outlined,
                color: widget.color,
                size: widget.iconSize,
              ),
            ),
            if (notifications.isNotEmpty)
              Positioned(
                top: 5,
                right: 2,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF14C8C7),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
