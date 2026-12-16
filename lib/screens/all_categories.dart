
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'search_results.dart';

class AllCategoriesPage extends StatelessWidget {
  const AllCategoriesPage({super.key});

  static const Color pageColor = Color(0xFFF4F8FB);
  static const Color textColor = Color(0xFF18181B);

  // Category card
  Widget _buildCategoryCard({
    required BuildContext context,
    required String title,
    required String courseCount,
    required Color backgroundColor,
    required Color titleColor,
    required Color countColor,
    required String imageUrl,
    required double imageWidth,
    required double imageHeight,
    required double imageLeft,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SearchResultsScreen(query: title),
          ),
        );
      },
      child: Container(
        width: 169,
        height: 150,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            // Category title
            Positioned(
              top: 12,
              left: 16,
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: titleColor,
                  height: 1.5,
                ),
              ),
            ),

            // Course count
            Positioned(
              top: 36,
              left: 16,
              child: Text(
                courseCount,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: countColor,
                  height: 1.5,
                ),
              ),
            ),

            // Category illustration
            Positioned(
              top: 48,
              left: imageLeft,
              child: SizedBox(
                width: imageWidth,
                height: imageHeight,
                child: Image.asset(
                  'assets/images/fitness.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.image_not_supported_outlined,
                      size: 45,
                      color: titleColor.withOpacity(0.6),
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

  // Header
  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 72,
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          // Back arrow
          GestureDetector(
            onTap: () => Navigator.pop(context),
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

          // Header title
          const SizedBox(
            width: 100,
            height: 21,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'All Categories',
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.5,
                ),
              ),
            ),
          ),

          const Spacer(),

          // Notification bell with green dot
          GestureDetector(
            onTap: () {},
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(
                  Icons.notifications_none_rounded,
                  size: 24,
                  color: Colors.white,
                ),
                Positioned(
                  top: 0,
                  right: -1,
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
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: pageColor,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          top: true,
          bottom: false,
          child: Column(
            children: [
              // App Header
              _buildHeader(context),

              // Main Sheet
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: pageColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    bottom: false,
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          top: 24,
                          left: 20,
                          right: 20,
                          bottom: 32,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Category Grid
                            GridView.count(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 169 / 150,
                              shrinkWrap: true,
                              physics:
                              const NeverScrollableScrollPhysics(),
                              children: [
                                // Fitness
                                _buildCategoryCard(
                                  context: context,
                                  title: 'Fitness',
                                  courseCount: '5 Courses',
                                  backgroundColor:
                                  const Color(0xFF004097),
                                  titleColor: Colors.white,
                                  countColor:
                                  const Color(0xFFD4D4D8),
                                  imageUrl:
                                  'https://hailot.co/images/video-plan/health.png',
                                  imageWidth: 110,
                                  imageHeight: 138,
                                  imageLeft: 26,
                                ),

                                // Nutrition
                                _buildCategoryCard(
                                  context: context,
                                  title: 'Nutrition',
                                  courseCount: '12 Courses',
                                  backgroundColor:
                                  const Color(0xFF5448CE),
                                  titleColor: Colors.white,
                                  countColor:
                                  const Color(0xFFD4D4D8),
                                  imageUrl:
                                  'https://cdn3d.iconscout.com/3d/premium/thumb/protein-3d-icon-png-download-9590373.png',
                                  imageWidth: 110,
                                  imageHeight: 138,
                                  imageLeft: 26,
                                ),

                                // Sports
                                _buildCategoryCard(
                                  context: context,
                                  title: 'Sports',
                                  courseCount: '12 Courses',
                                  backgroundColor:
                                  const Color(0xFF14C8C7),
                                  titleColor: textColor,
                                  countColor: textColor,
                                  imageUrl:
                                  'https://cdn3d.iconscout.com/3d/premium/thumb/vida-sana-6358794-5272656.png?f=webp',
                                  imageWidth: 120,
                                  imageHeight: 180,
                                  imageLeft: 21,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
