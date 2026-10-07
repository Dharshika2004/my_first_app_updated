import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/json_service.dart';
import 'page1_home.dart';
import 'notifications_screen.dart';

class Page2EmptyWishlist extends StatefulWidget {
  const Page2EmptyWishlist({super.key});

  @override
  State<Page2EmptyWishlist> createState() =>
      _Page2EmptyWishlistState();
}

class _Page2EmptyWishlistState
    extends State<Page2EmptyWishlist> {
  late Future<Map<String, dynamic>> _page2Future;
  late Future<Map<String, dynamic>> _notificationsFuture;

  @override
  void initState() {
    super.initState();

    _page2Future = JsonService.loadPage2();
    _notificationsFuture =
        JsonService.loadNotifications();
  }

  void _openNotifications() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) =>
        const NotificationsScreen(),
      ),
    );
  }

  int _getUnreadCount(
      Map<String, dynamic> data,
      ) {
    final dynamic rawNotifications =
    data['notifications'];

    if (rawNotifications is! List) {
      return 0;
    }

    int count = 0;

    for (final item in rawNotifications) {
      if (item is Map) {
        final notification =
        Map<String, dynamic>.from(item);

        if (notification['read'] != true) {
          count++;
        }
      }
    }

    return count;
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          top: true,
          bottom: false,
          child: FutureBuilder<Map<String, dynamic>>(
            future: _page2Future,
            builder: (context, snapshot) {
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF0B4EA2),
                  ),
                );
              }

              if (snapshot.hasError ||
                  !snapshot.hasData) {
                return const Center(
                  child: Text(
                    'Unable to load wishlist',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                );
              }

              final data = snapshot.data!;

              final String title =
                  data['title']?.toString() ??
                      'My Wishlist';

              final int savedCount =
              data['savedCount'] is int
                  ? data['savedCount'] as int
                  : int.tryParse(
                data['savedCount']
                    ?.toString() ??
                    '0',
              ) ??
                  0;

              final Map<String, dynamic> emptyState =
              data['emptyState'] is Map
                  ? Map<String, dynamic>.from(
                data['emptyState'] as Map,
              )
                  : {};

              final String emptyTitle =
                  emptyState['title']?.toString() ??
                      'Your wishlist is empty';

              final String description =
                  emptyState['description']?.toString() ??
                      'Browse our directory of industry-leading courses and save your favorites here.';

              final String buttonText =
                  emptyState['buttonText']?.toString() ??
                      'Explore Courses';

              return Column(
                children: [
                  // ==================================================
                  // TOP BAR
                  // ==================================================

                  Container(
                    height: 68,
                    width: double.infinity,
                    color: Colors.black,
                    padding: const EdgeInsets.only(
                      right: 16,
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
                                title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight:
                                  FontWeight.w700,
                                  height: 1.1,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                '$savedCount courses saved',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ==================================================
                        // NOTIFICATION BELL
                        // ==================================================

                        FutureBuilder<
                            Map<String, dynamic>>(
                          future: _notificationsFuture,
                          builder: (
                              context,
                              notificationSnapshot,
                              ) {
                            int unreadCount = 0;

                            if (notificationSnapshot
                                .hasData) {
                              unreadCount =
                                  _getUnreadCount(
                                    notificationSnapshot
                                        .data!,
                                  );
                            }

                            return GestureDetector(
                              behavior:
                              HitTestBehavior.opaque,
                              onTap: _openNotifications,
                              child: Padding(
                                padding:
                                const EdgeInsets.all(
                                  8,
                                ),
                                child: Stack(
                                  clipBehavior:
                                  Clip.none,
                                  children: [
                                    const Icon(
                                      Icons
                                          .notifications_none_rounded,
                                      color: Colors.white,
                                      size: 27,
                                    ),

                                    // ======================================
                                    // GREEN UNREAD INDICATOR
                                    // ======================================

                                    if (unreadCount > 0)
                                      Positioned(
                                        right: -1,
                                        top: -1,
                                        child: Container(
                                          width: 10,
                                          height: 10,
                                          decoration:
                                          const BoxDecoration(
                                            color:
                                            Color(
                                              0xFF22C55E,
                                            ),
                                            shape:
                                            BoxShape
                                                .circle,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  // ==================================================
                  // MAIN CONTENT
                  // ONLY CURVE CHANGED HERE
                  // ==================================================

                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF4F7FB),

                        // BOTH TOP CORNERS CURVED
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25),
                        ),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 72,
                          ),

                          // HEART ICON
                          Container(
                            width: 88,
                            height: 88,
                            decoration:
                            const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color:
                                  Color(0x12000000),
                                  blurRadius: 10,
                                  offset:
                                  Offset(0, 5),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Icon(
                                Icons
                                    .favorite_border_rounded,
                                color:
                                Color(0xFF3F3FC7),
                                size: 42,
                              ),
                            ),
                          ),

                          const SizedBox(
                            height: 24,
                          ),

                          Text(
                            emptyTitle,
                            textAlign:
                            TextAlign.center,
                            style: const TextStyle(
                              color:
                              Color(0xFF111111),
                              fontSize: 18,
                              fontWeight:
                              FontWeight.w700,
                            ),
                          ),

                          const SizedBox(
                            height: 10,
                          ),

                          Padding(
                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal: 18,
                            ),
                            child: Text(
                              description,
                              textAlign:
                              TextAlign.center,
                              style: const TextStyle(
                                color:
                                Color(0xFF4D4D4D),
                                fontSize: 13,
                                height: 1.45,
                              ),
                            ),
                          ),

                          const SizedBox(
                            height: 50,
                          ),

                          Padding(
                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal: 20,
                            ),
                            child: SizedBox(
                              width: double.infinity,
                              height: 40,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) =>
                                      const Page1Home(),
                                    ),
                                  );
                                },
                                style: ElevatedButton
                                    .styleFrom(
                                  backgroundColor:
                                  const Color(
                                    0xFF0B4EA2,
                                  ),
                                  foregroundColor:
                                  Colors.white,
                                  elevation: 0,
                                  padding:
                                  EdgeInsets.zero,
                                  shape:
                                  RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                      22,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  buttonText,
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.white,
                                    fontSize: 14,
                                    fontWeight:
                                    FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}