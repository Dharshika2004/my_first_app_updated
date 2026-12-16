
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/json_service.dart';
import 'explore_courses.dart';
import 'my_profile_screen.dart';

class Page1Home extends StatefulWidget {
  const Page1Home({super.key});

  @override
  State<Page1Home> createState() => _Page1HomeState();
}

class _Page1HomeState extends State<Page1Home> {
  String selectedCategory = 'All';
  int _selectedNavIndex = 0;

  Future<Map<String, dynamic>>? _homeFuture;
  bool _hasUnreadNotification = true;

  static const Color brandBlue = Color(0xFF004097);
  static const Color pageBackground = Color(0xFFF5F7FA);

  static const double sectionWidth = 350;
  static const double sectionGap = 12;

  static const double searchHeight = 134;
  static const double featuredHeight = 182;
  static const double ongoingHeight = 381;
  static const double certifiedHeight = 78;

  @override
  void initState() {
    super.initState();
    _homeFuture = JsonService.loadPage1();
  }

  void _selectRecentCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  // OPEN PROFILE SCREEN

  void _openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MyProfileScreen(),
      ),
    );
  }

  // OPEN NOTIFICATIONS

  Future<void> _openNotifications() async {
    try {
      final data = await JsonService.loadNotifications();
      final notifications = data['notifications'];

      final bool hasNotifications =
          notifications is List && notifications.isNotEmpty;

      if (!mounted) return;

      if (hasNotifications) {
        await Navigator.pushNamed(context, '/notifications');
      } else {
        await Navigator.pushNamed(context, '/empty-notifications');
      }

      if (mounted) {
        setState(() {
          _hasUnreadNotification = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading notifications: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to load notifications'),
        ),
      );
    }
  }

  void _openOngoingCourse(Map<String, dynamic> course) {
    final title = (course['title'] ?? '').toString().toLowerCase();

    String courseId = '';

    if (title.contains('strength')) {
      courseId = 'strength_training';
    } else if (title.contains('master nutrition')) {
      courseId = 'master_nutritionist';
    } else if (title.contains('young nutrition')) {
      courseId = 'young_nutritionist';
    } else if (title.contains('professional skill')) {
      courseId = 'professional_skill_development';
    }

    if (courseId.isEmpty) return;

    Navigator.pushNamed(
      context,
      '/course-details',
      arguments: courseId,
    );
  }

  void _openFeaturedCourse(Map<String, dynamic> course) {
    final title = course['title']?.toString().toLowerCase() ?? '';

    if (title.contains('fitness')) {
      Navigator.pushNamed(
        context,
        '/course-details',
        arguments: 'strength_training',
      );
    } else if (title.contains('nutrition')) {
      Navigator.pushNamed(
        context,
        '/course-details',
        arguments: 'master_nutritionist',
      );
    }
  }

  Color _chipBackground(String category, bool selected) {
    if (selected) return brandBlue;

    switch (category) {
      case 'Fitness':
        return const Color(0xFFD8E9FF);
      case 'Nutrition':
        return const Color(0xFFD5D1FF);
      case 'Skill':
        return const Color(0xFFD8FFFF);
      default:
        return Colors.white;
    }
  }

  Color _featuredColor(int index) {
    switch (index % 3) {
      case 0:
        return brandBlue;
      case 1:
        return const Color(0xFF5448CE);
      default:
        return const Color(0xFF14C8C7);
    }
  }

  // SEARCH CARD

  Widget _buildSearchAndRecent(
      Map<String, dynamic> search,
      List<dynamic> recentCategories,
      ) {
    return Container(
      width: sectionWidth,
      height: searchHeight,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            offset: Offset(0, 5),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 22,
            child: TextField(
              textAlignVertical: TextAlignVertical.center,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
              ),
              decoration: InputDecoration(
                hintText: search['hint']?.toString() ??
                    'Search for courses, skills...',
                hintStyle: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  color: Color(0xFF9A9A9A),
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  size: 18,
                  color: Color(0xFF777777),
                ),
                suffixIcon: const Icon(
                  Icons.tune_rounded,
                  size: 18,
                  color: Color(0xFF777777),
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 28,
                  minHeight: 22,
                ),
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 25,
                  minHeight: 22,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 1,
            color: const Color(0xFFE8E8E8),
          ),
          const SizedBox(height: 8),
          const Text(
            'Recent',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Color(0xFF71717A),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 32,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: recentCategories.length,
              separatorBuilder: (_, __) =>
              const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category =
                recentCategories[index].toString();
                final selected = selectedCategory == category;

                final widths = {
                  'All': 47.0,
                  'Fitness': 74.0,
                  'Nutrition': 84.0,
                  'Skill': 56.0,
                };

                return GestureDetector(
                  onTap: () => _selectRecentCategory(category),
                  child: Container(
                    width: widths[category] ?? 65,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _chipBackground(category, selected),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      category,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: selected
                            ? Colors.white
                            : const Color(0xFF262626),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // SECTION TITLE

  Widget _buildSectionTitle(
      String title, {
        bool showSeeAll = false,
      }) {
    return SizedBox(
      width: sectionWidth,
      height: 30,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20,
              fontWeight: FontWeight.w600,
              height: 1,
              letterSpacing: -0.4,
              color: Colors.black,
            ),
          ),
          if (showSeeAll)
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExploreCourses(),
                  ),
                );
              },
              child: const Text(
                'See all  ›',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: brandBlue,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // FEATURED CARD

  Widget _buildFeaturedCard(
      Map<String, dynamic> course,
      int index,
      ) {
    final title = course['title']?.toString() ?? '';
    final courseCount = course['courseCount']?.toString() ?? '';
    final isNutrition =
    title.toLowerCase().contains('nutrition');

    return GestureDetector(
      onTap: () => _openFeaturedCourse(course),
      child: Container(
        width: 150,
        height: 140,
        decoration: BoxDecoration(
          color: _featuredColor(index),
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            Positioned(
              left: 14,
              top: 16,
              right: 28,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    courseCount,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 9,
              top: 9,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isNutrition
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.white,
                  size: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ONGOING COURSE CARD

  Widget _buildOngoingCourse(Map<String, dynamic> course) {
    final title = course['title']?.toString() ?? '';
    final category = course['category']?.toString() ?? '';
    final lessons = course['lessons']?.toString() ?? '';
    final image = course['image']?.toString() ?? '';

    final num progress = course['progress'] is num
        ? course['progress'] as num
        : 0;

    return GestureDetector(
      onTap: () => _openOngoingCourse(course),
      child: Container(
        width: sectionWidth,
        height: 105,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 13,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x08000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: image.isNotEmpty
                  ? Image.asset(
                image,
                width: 73,
                height: 73,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 73,
                  height: 73,
                  color: const Color(0xFFEDEFF2),
                  child: const Icon(
                    Icons.image,
                    color: Colors.grey,
                  ),
                ),
              )
                  : Container(
                width: 73,
                height: 73,
                color: const Color(0xFFEDEFF2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.more_horiz,
                        size: 17,
                        color: Color(0xFF454545),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    category,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: brandBlue,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          lessons,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF222222),
                          ),
                        ),
                      ),
                      Text(
                        '${progress.toInt()}% Complete',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF222222),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: (progress / 100)
                          .clamp(0.0, 1.0)
                          .toDouble(),
                      minHeight: 4,
                      backgroundColor: const Color(0xFFE4E5E7),
                      valueColor:
                      const AlwaysStoppedAnimation<Color>(
                        Color(0xFF222222),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // CERTIFIED BY

  Widget _buildCertifiedBy(List<dynamic> certifiedBy) {
    return SizedBox(
      width: sectionWidth,
      height: certifiedHeight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 25,
            child: Text(
              'Certified By',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 20,
                fontWeight: FontWeight.w600,
                height: 1,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 36,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (int i = 0; i < certifiedBy.length; i++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                      ),
                      child: _buildCertifiedLogo(certifiedBy[i]),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertifiedLogo(dynamic item) {
    final data = Map<String, dynamic>.from(item);
    final image = data['image']?.toString() ?? '';
    final name = data['name']?.toString() ?? '';

    if (image.isEmpty) {
      return Text(
        name,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 8),
      );
    }

    return Image.asset(
      image,
      height: 36,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Center(
        child: Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 8,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  // BOTTOM NAVIGATION
  // Home | My Courses | Wishlist | Wallet | Profile

  Widget _buildBottomNavigation() {
    final items = [
      (Icons.home_rounded, 'Home'),
      (Icons.menu_book_outlined, 'My Courses'),
      (Icons.favorite_border, 'Wishlist'),
      (Icons.account_balance_wallet_outlined, 'Wallet'),
      (Icons.person_outline, 'Profile'),
    ];

    return Container(
      height: 72,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final selected = _selectedNavIndex == index;
          final item = items[index];

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (index == 0) {
                setState(() {
                  _selectedNavIndex = 0;
                });
              } else if (index == 1 || index == 3) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${item.$2} page route is not connected yet',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              } else if (index == 2) {
                Navigator.pushNamed(context, '/empty-wishlist');
              } else if (index == 4) {
                _openProfile();
              }
            },
            child: selected
                ? Container(
              width: 78,
              height: 36,
              padding: const EdgeInsets.symmetric(
                horizontal: 5,
              ),
              decoration: BoxDecoration(
                color: brandBlue,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.$1,
                    size: 18,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      item.$2,
                      maxLines: 1,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            )
                : SizedBox(
              width: 42,
              height: 48,
              child: Icon(
                item.$1,
                size: 21,
                color: const Color(0xFF777777),
              ),
            ),
          );
        }),
      ),
    );
  }

  // BUILD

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
        future: _homeFuture,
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
              body: Center(
                child: Text('Unable to load home'),
              ),
            );
          }

          final data = snapshot.data!;

          final greeting = data['greeting'] ?? 'Guru Siddharth';
          final role = data['role'] ?? 'Student';

          final search = data['search'] is Map
              ? Map<String, dynamic>.from(data['search'])
              : <String, dynamic>{};

          final recentCategories =
          data['recentCategories'] is List
              ? List<dynamic>.from(data['recentCategories'])
              : <dynamic>[];

          final featuredCourses =
          data['featuredCourses'] is List
              ? List<dynamic>.from(data['featuredCourses'])
              : <dynamic>[];

          final ongoingCourses =
          data['ongoingCourses'] is List
              ? List<dynamic>.from(data['ongoingCourses'])
              : <dynamic>[];

          final certifiedBy =
          data['certifiedBy'] is List
              ? List<dynamic>.from(data['certifiedBy'])
              : <dynamic>[];

          final filteredCourses = ongoingCourses.where((course) {
            if (course is! Map) return false;

            final category = course['category']?.toString() ?? '';

            if (selectedCategory == 'All') {
              return category == 'Fitness' ||
                  category == 'Nutrition';
            }

            return category == selectedCategory;
          }).toList();

          return Scaffold(
            backgroundColor: Colors.black,
            body: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // HEADER

                  Container(
                    height: 72,
                    width: double.infinity,
                    color: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: _openProfile,
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/profile.png',
                              width: 42,
                              height: 42,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 42,
                                height: 42,
                                color: Colors.grey,
                                child: const Icon(
                                  Icons.person,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                greeting.toString(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                role.toString(),
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFFD4D4D8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: _openNotifications,
                          child: SizedBox(
                            width: 34,
                            height: 34,
                            child: Stack(
                              children: [
                                const Center(
                                  child: Icon(
                                    Icons.notifications_none,
                                    color: Colors.white,
                                    size: 23,
                                  ),
                                ),
                                if (_hasUnreadNotification)
                                  Positioned(
                                    right: 5,
                                    top: 4,
                                    child: Container(
                                      width: 7,
                                      height: 7,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF22D3C5),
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
                  ),

                  // MAIN CURVED DISPLAY

                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: pageBackground,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(25),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(25),
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            const topPadding = 24.0;
                            const bottomPadding = 12.0;

                            const requiredHeight =
                                topPadding +
                                    searchHeight +
                                    sectionGap +
                                    featuredHeight +
                                    sectionGap +
                                    ongoingHeight +
                                    sectionGap +
                                    certifiedHeight +
                                    bottomPadding;

                            final horizontalPadding =
                                (constraints.maxWidth - sectionWidth) / 2;

                            return Align(
                              alignment: Alignment.topCenter,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.topCenter,
                                child: SizedBox(
                                  width: constraints.maxWidth,
                                  height: requiredHeight,
                                  child: Padding(
                                    padding: EdgeInsets.fromLTRB(
                                      horizontalPadding,
                                      topPadding,
                                      horizontalPadding,
                                      bottomPadding,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        // SEARCH CARD

                                        SizedBox(
                                          width: sectionWidth,
                                          height: searchHeight,
                                          child: _buildSearchAndRecent(
                                            search,
                                            recentCategories,
                                          ),
                                        ),

                                        const SizedBox(
                                          height: sectionGap,
                                        ),

                                        // FEATURED COURSES

                                        SizedBox(
                                          width: sectionWidth,
                                          height: featuredHeight,
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              _buildSectionTitle(
                                                'Featured Courses',
                                                showSeeAll: true,
                                              ),
                                              const SizedBox(height: 12),
                                              SizedBox(
                                                width: sectionWidth,
                                                height: 140,
                                                child: ListView.separated(
                                                  scrollDirection:
                                                  Axis.horizontal,
                                                  physics:
                                                  const BouncingScrollPhysics(),
                                                  padding: EdgeInsets.zero,
                                                  itemCount:
                                                  featuredCourses.length,
                                                  separatorBuilder:
                                                      (_, __) =>
                                                  const SizedBox(
                                                    width: 12,
                                                  ),
                                                  itemBuilder:
                                                      (context, index) {
                                                    final course =
                                                    Map<String, dynamic>.from(
                                                      featuredCourses[index],
                                                    );

                                                    return _buildFeaturedCard(
                                                      course,
                                                      index,
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        const SizedBox(
                                          height: sectionGap,
                                        ),

                                        // ONGOING COURSES

                                        SizedBox(
                                          width: sectionWidth,
                                          height: ongoingHeight,
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              _buildSectionTitle(
                                                'Ongoing Courses',
                                              ),
                                              const SizedBox(height: 12),
                                              if (filteredCourses.isEmpty)
                                                Container(
                                                  width: sectionWidth,
                                                  height: 105,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                      16,
                                                    ),
                                                  ),
                                                  child: const Text(
                                                    'No courses available',
                                                    style: TextStyle(
                                                      fontFamily: 'Poppins',
                                                      fontSize: 11,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                )
                                              else
                                                ...filteredCourses.map(
                                                      (course) {
                                                    return Padding(
                                                      padding:
                                                      const EdgeInsets.only(
                                                        bottom: 12,
                                                      ),
                                                      child:
                                                      _buildOngoingCourse(
                                                        Map<String, dynamic>
                                                            .from(course),
                                                      ),
                                                    );
                                                  },
                                                ),
                                            ],
                                          ),
                                        ),

                                        const SizedBox(
                                          height: sectionGap,
                                        ),

                                        // CERTIFIED BY

                                        SizedBox(
                                          width: sectionWidth,
                                          height: certifiedHeight,
                                          child: _buildCertifiedBy(
                                            certifiedBy,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: SafeArea(
              top: false,
              child: _buildBottomNavigation(),
            ),
          );
        },
      ),
    );
  }
}
