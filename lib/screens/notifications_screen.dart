
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/json_service.dart';
import '../services/notification_state.dart';

const Color navy = Color(0xFF004097);
const Color appBackground = Color(0xFFF4F8FB);
const Color secondaryText = Color(0xFF71717A);
const Color primaryText = Color(0xFF18181B);
const Color subtleBlue = Color(0xFFD8E9FF);

// =============================================================
// NOTIFICATIONS SCREEN
// =============================================================

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int selectedTab = 0;

  final List<String> tabs = [
    'All',
    'Courses',
    'Wallet',
    'System',
  ];

  late Future<Map<String, dynamic>> notificationsFuture;

  @override
  void initState() {
    super.initState();
    notificationsFuture = JsonService.loadNotifications();
  }

  List<dynamic> getFilteredNotifications(
      List<dynamic> notifications,
      ) {
    switch (selectedTab) {
      case 1:
        return notifications.where((item) {
          final notification = Map<String, dynamic>.from(item);
          return notification['type'] == 'course' ||
              notification['type'] == 'certificate';
        }).toList();

      case 2:
        return notifications.where((item) {
          final notification = Map<String, dynamic>.from(item);
          return notification['type'] == 'wallet';
        }).toList();

      case 3:
        return notifications.where((item) {
          final notification = Map<String, dynamic>.from(item);
          return notification['type'] == 'kyc' ||
              notification['type'] == 'sale' ||
              notification['type'] == 'system';
        }).toList();

      default:
        return notifications;
    }
  }

  void markAsRead(Map<String, dynamic> notification) {
    NotificationState.markAsRead(notification);
    setState(() {});
  }

  void markAllAsRead(List<dynamic> notifications) {
    NotificationState.markAllAsRead(notifications);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: appBackground,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).padding.top,
            ),

            const _NotificationsHeader(),

            Expanded(
              child: _SheetContainer(
                child: FutureBuilder<Map<String, dynamic>>(
                  future: notificationsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: navy,
                        ),
                      );
                    }

                    if (snapshot.hasError || !snapshot.hasData) {
                      return const Center(
                        child: Text(
                          'Unable to load notifications',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            color: secondaryText,
                          ),
                        ),
                      );
                    }

                    final List<dynamic> notifications =
                        snapshot.data!['notifications'] ?? [];

                    NotificationState.initialize(notifications);

                    if (notifications.isEmpty) {
                      return EmptyNotificationsContent(
                        selectedTab: selectedTab,
                        onTabChanged: (index) {
                          setState(() {
                            selectedTab = index;
                          });
                        },
                      );
                    }

                    final filteredNotifications =
                    getFilteredNotifications(notifications);

                    final unreadCount =
                    NotificationState.unreadCount(
                      filteredNotifications,
                    );

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _NotificationFilters(
                          selectedTab: selectedTab,
                          onChanged: (index) {
                            setState(() {
                              selectedTab = index;
                            });
                          },
                        ),

                        const SizedBox(height: 16),

                        // LIST HEADER
                        SizedBox(
                          width: double.infinity,
                          height: 18,
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '$unreadCount Unread Notifications',
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  height: 1.5,
                                  color: secondaryText,
                                ),
                              ),

                              if (unreadCount > 0)
                                GestureDetector(
                                  onTap: () {
                                    markAllAsRead(notifications);
                                  },
                                  child: const Text(
                                    'Mark all as read',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      height: 1.5,
                                      color: navy,
                                      decoration:
                                      TextDecoration.underline,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // NOTIFICATION LIST
                        Expanded(
                          child: filteredNotifications.isEmpty
                              ? const Center(
                            child: Text(
                              'No notifications in this category',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12,
                                color: secondaryText,
                              ),
                            ),
                          )
                              : ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount:
                            filteredNotifications.length,
                            itemBuilder: (context, index) {
                              final notification =
                              Map<String, dynamic>.from(
                                filteredNotifications[index],
                              );

                              final isRead =
                              NotificationState.isRead(
                                notification,
                              );

                              return GestureDetector(
                                onTap: () {
                                  markAsRead(notification);
                                },
                                child: _NotificationCard(
                                  notification: notification,
                                  isRead: isRead,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================
// EMPTY NOTIFICATIONS SCREEN
// =============================================================

class EmptyNotificationsScreen extends StatelessWidget {
  const EmptyNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            _TopStatusSpace(),
            _NotificationsHeader(),
            Expanded(
              child: _SheetContainer(
                child: EmptyNotificationsContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopStatusSpace extends StatelessWidget {
  const _TopStatusSpace();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).padding.top,
    );
  }
}

class EmptyNotificationsContent extends StatelessWidget {
  final int selectedTab;
  final ValueChanged<int>? onTabChanged;

  const EmptyNotificationsContent({
    super.key,
    this.selectedTab = 0,
    this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _NotificationFilters(
          selectedTab: selectedTab,
          onChanged: onTabChanged ?? (_) {},
        ),

        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.07),
                          blurRadius: 18,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.notifications_none_rounded,
                      size: 30,
                      color: primaryText,
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'No notifications yet',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: primaryText,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Updates about your courses, wallet and account will appear here.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      height: 1.6,
                      color: secondaryText,
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/explore-courses',
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: navy,
                        side: const BorderSide(
                          color: navy,
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Browse Courses',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: navy,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// =============================================================
// SHEET CONTAINER
// =============================================================

class _SheetContainer extends StatelessWidget {
  final Widget child;

  const _SheetContainer({
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: appBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: 32,
      ),
      child: child,
    );
  }
}

// =============================================================
// HEADER
// =============================================================

class _NotificationsHeader extends StatelessWidget {
  const _NotificationsHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 72,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 123,
            height: 21,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const SizedBox(
                    width: 20,
                    height: 20,
                    child: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                const SizedBox(
                  width: 91,
                  height: 21,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Notifications',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(
                Icons.notifications_none_rounded,
                size: 24,
                color: Colors.white,
              ),

              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color(0xFF22C55E),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// =============================================================
// FILTER CHIPS
// =============================================================

class _NotificationFilters extends StatelessWidget {
  final int selectedTab;
  final ValueChanged<int> onChanged;

  const _NotificationFilters({
    required this.selectedTab,
    required this.onChanged,
  });

  static const List<String> labels = [
    'All',
    'Courses',
    'Wallet',
    'System',
  ];

  static const List<double> widths = [
    47,
    87,
    73,
    79,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(labels.length, (index) {
          final bool selected = selectedTab == index;

          return GestureDetector(
            onTap: () => onChanged(index),
            child: Container(
              width: widths[index],
              height: 32,
              margin: EdgeInsets.only(
                right: index == labels.length - 1 ? 0 : 8,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? navy : Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: selected
                      ? navy
                      : const Color(0xFFD4D4D8),
                  width: 1,
                ),
              ),
              child: Text(
                labels[index],
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: selected ? Colors.white : secondaryText,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// =============================================================
// NOTIFICATION CARD
// =============================================================

class _NotificationCard extends StatelessWidget {
  final Map<String, dynamic> notification;
  final bool isRead;

  const _NotificationCard({
    required this.notification,
    required this.isRead,
  });

  IconData getNotificationIcon(String type) {
    switch (type) {
      case 'wallet':
        return Icons.account_balance_wallet_outlined;

      case 'kyc':
        return Icons.error_outline_rounded;

      case 'sale':
        return Icons.percent_rounded;

      default:
        return Icons.notifications_none_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final String type =
        notification['type']?.toString().toLowerCase() ?? '';

    final String title =
        notification['title']?.toString() ?? '';

    final String message =
        notification['message']?.toString() ?? '';

    final String time =
        notification['timeAgo']?.toString() ??
            notification['time']?.toString() ??
            notification['date']?.toString() ??
            '';

    final double cardHeight =
    (type == 'wallet' || type == 'certificate') ? 111 : 93;

    // Hide book, degree, certificate and star symbols.
    final bool hideIcon = [
      'course',
      'certificate',
      'book',
      'degree',
      'star',
    ].contains(type);

    return Container(
      width: 350,
      height: cardHeight,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isRead ? const Color(0xFFFAFAFA) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ICON TILE
          // Book / Degree / Certificate / Star symbols removed.
          // 40 x 40 background box remains unchanged.
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isRead
                  ? const Color(0xFFF4F4F5)
                  : subtleBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: hideIcon
                ? null
                : Icon(
              getNotificationIcon(type),
              size: 20,
              color: const Color(0xFF0755B0),
            ),
          ),

          const SizedBox(width: 12),

          // CONTENT
          Expanded(
            child: SizedBox(
              height: cardHeight - 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TITLE AND TIME / BLUE DOT
                  SizedBox(
                    height: 21,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                              color: isRead ? primaryText : navy,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Text(
                          time,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: secondaryText,
                          ),
                        ),

                        if (!isRead) ...[
                          const SizedBox(width: 8),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: navy,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 4),

                  // MESSAGE
                  Expanded(
                    child: Text(
                      message,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: secondaryText,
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
}
