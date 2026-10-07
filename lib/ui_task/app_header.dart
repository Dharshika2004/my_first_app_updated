import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui_loader.dart';
import 'page8.dart';

class AppHeader extends StatefulWidget
    implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final bool showProfileButton;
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
    this.onBack,
    this.backgroundColor = Colors.black,
    this.titleColor = Colors.white,
    this.notificationColor = Colors.white,
    this.height = 70,
    this.titleSize = 19,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  // ============================================================
  // BACK
  // ============================================================

  void _goBack() {
    if (widget.onBack != null) {
      widget.onBack!();
    } else {
      Navigator.pop(context);
    }
  }

  // ============================================================
  // PROFILE MENU
  // ============================================================

  void _showProfileMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(
            20,
            18,
            20,
            25,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ==================================================
              // TOP HANDLE
              // ==================================================

              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD5D5D5),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 20),

              // ==================================================
              // ACCOUNT
              // ==================================================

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

              // ==================================================
              // LOGIN / SIGN UP
              // ==================================================

              _profileMenuItem(
                icon: Icons.login_outlined,
                title: 'Login / Sign Up',
                onTap: () {
                  Navigator.pop(context);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.black,
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                      content: Text(
                        'Login / Sign Up',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),

              // ==================================================
              // PROFILE
              // ==================================================

              _profileMenuItem(
                icon: Icons.person_outline,
                title: 'Profile',
                onTap: () {
                  Navigator.pop(context);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.black,
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                      content: Text(
                        'Profile',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),

              // ==================================================
              // ACCOUNT DETAILS
              // ==================================================

              _profileMenuItem(
                icon: Icons.account_circle_outlined,
                title: 'Account Details',
                onTap: () {
                  Navigator.pop(context);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.black,
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                      content: Text(
                        'Account Details',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),

              // ==================================================
              // COURSE SYLLABUS -> PAGE 8
              // ==================================================

              _profileMenuItem(
                icon: Icons.menu_book_outlined,
                title: 'Course Syllabus',
                onTap: () {
                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const Page8(),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================================
  // PROFILE MENU ITEM
  // ============================================================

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
        margin: const EdgeInsets.only(
          bottom: 7,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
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

  // ============================================================
  // HEADER
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      color: widget.backgroundColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
        ),
        child: Row(
          children: [
            // ==================================================
            // PAGE 5 PROFILE HEADER
            // ==================================================

            if (widget.showProfileButton) ...[
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _showProfileMenu,
                child: SizedBox(
                  width: 90,
                  height: 68,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.10),
                              blurRadius: 3,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.person_outline,
                          color: Color(0xFF222222),
                          size: 21,
                        ),
                      ),

                      const SizedBox(height: 1),

                      Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: widget.titleSize,
                          fontWeight: FontWeight.w600,
                          color: widget.titleColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),
            ]

            // ==================================================
            // OTHER PAGES -> BACK ARROW
            // ==================================================

            else ...[
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _goBack,
                child: SizedBox(
                  width: 42,
                  height: 60,
                  child: Icon(
                    Icons.arrow_back,
                    color: widget.titleColor,
                    size: 27,
                  ),
                ),
              ),

              const SizedBox(width: 5),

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
            ],

            // ==================================================
            // NOTIFICATION
            // ==================================================

            AppNotificationButton(
              color: widget.notificationColor,
              iconSize: 29,
            ),

            const SizedBox(width: 5),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// NOTIFICATION BUTTON
// ============================================================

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

  // ============================================================
  // LOAD NOTIFICATIONS
  // ============================================================

  Future<void> _loadNotifications() async {
    try {
      final Map<String, dynamic> data = await loadUiData();

      final dynamic rawNotifications = data['notifications'];

      if (!mounted) return;

      if (rawNotifications is List) {
        setState(() {
          notifications = List<dynamic>.from(
            rawNotifications,
          );
        });
      } else {
        setState(() {
          notifications = [];
        });
      }
    } catch (_) {
      if (!mounted) return;

      setState(() {
        notifications = [];
      });
    }
  }

  // ============================================================
  // SHOW NOTIFICATION
  // ============================================================

  void _showNotificationPopup() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    // ----------------------------------------------------------
    // NO NOTIFICATIONS
    // ----------------------------------------------------------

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
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );

      return;
    }

    // ----------------------------------------------------------
    // NOTIFICATIONS
    // ----------------------------------------------------------

    for (final dynamic item in notifications) {
      String title = '';
      String message = '';

      if (item is Map) {
        title = item['title']?.toString() ?? '';

        message =
            item['message']?.toString() ??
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
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }
  }

  // ============================================================
  // BUILD NOTIFICATION
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 42,
      height: 50,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _showNotificationPopup,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.notifications_none_outlined,
              color: widget.color,
              size: widget.iconSize,
            ),

            // RED DOT
            if (notifications.isNotEmpty)
              Positioned(
                top: 8,
                right: 6,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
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