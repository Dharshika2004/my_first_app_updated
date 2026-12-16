
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color navy = Color(0xFF004097);
const Color appBackground = Color(0xFFF4F8FB);
const Color primaryText = Color(0xFF18181B);
const Color bodyText = Color(0xFF52525B);
const Color borderColor = Color(0xFFD4D4D8);

class EmptyNotificationsScreen extends StatefulWidget {
  const EmptyNotificationsScreen({super.key});

  @override
  State<EmptyNotificationsScreen> createState() =>
      _EmptyNotificationsScreenState();
}

class _EmptyNotificationsScreenState
    extends State<EmptyNotificationsScreen> {
  int selectedTab = 0;

  final List<String> tabs = [
    'All',
    'Courses',
    'Wallet',
    'System',
  ];

  final List<double> tabWidths = [
    47,
    84,
    73,
    79,
  ];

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

            // APP HEADER
            Container(
              width: double.infinity,
              height: 72,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              color: Colors.black,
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

                  const Icon(
                    Icons.notifications_none_rounded,
                    size: 24,
                    color: Colors.white,
                  ),
                ],
              ),
            ),

            // SHEET
            Expanded(
              child: Container(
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
                child: Column(
                  children: [
                    // FILTER CHIPS
                    SizedBox(
                      width: 350,
                      height: 32,
                      child: Row(
                        children: List.generate(
                          tabs.length,
                              (index) {
                            final bool selected =
                                selectedTab == index;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedTab = index;
                                });
                              },
                              child: Container(
                                width: tabWidths[index],
                                height: 32,
                                margin: EdgeInsets.only(
                                  right: index == tabs.length - 1
                                      ? 0
                                      : 8,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? navy
                                      : Colors.white,
                                  borderRadius:
                                  BorderRadius.circular(30),
                                  border: Border.all(
                                    color: selected
                                        ? navy
                                        : borderColor,
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  tabs[index],
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: selected
                                        ? Colors.white
                                        : bodyText,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    // SPACER
                    const SizedBox(height: 16),

                    const Spacer(),

                    // EMPTY STATE
                    SizedBox(
                      width: 350,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // EMPTY STATE ICON CIRCLE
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

                            // ADD YOUR IMAGE ASSET HERE
                            child: Center(
                              child: Image.asset(
                                'assets/images/empty icon.png',
                                width: 40,
                                height: 40,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // EMPTY STATE MESSAGE
                          SizedBox(
                            width: 350,
                            height: 68,
                            child: Column(
                              children: [
                                const SizedBox(
                                  width: 350,
                                  height: 24,
                                  child: Text(
                                    'No notifications yet',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      height: 1.5,
                                      color: primaryText,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                const SizedBox(
                                  width: 350,
                                  height: 36,
                                  child: Text(
                                    'Updates about your courses, wallet and account will appear here.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      height: 1.5,
                                      color: bodyText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          // BROWSE COURSES BUTTON
                          SizedBox(
                            width: 350,
                            height: 48,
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
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(30),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                              ),
                              child: const Text(
                                'Browse Courses',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  height: 1.5,
                                  color: navy,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
