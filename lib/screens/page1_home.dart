import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/json_service.dart';

class Page1Home extends StatefulWidget {
  const Page1Home({super.key});

  @override
  State<Page1Home> createState() => _Page1HomeState();
}

class _Page1HomeState extends State<Page1Home> {
  String selectedCategory = 'All';

  Future<Map<String, dynamic>>? _homeFuture;

  // Notification green indicator
  bool _hasUnreadNotification = true;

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

  // ============================================================
  // OPEN NOTIFICATIONS
  // ============================================================

  Future<void> _openNotifications() async {
    await Navigator.pushNamed(
      context,
      '/notifications',
    );

    if (mounted) {
      setState(() {
        _hasUnreadNotification = false;
      });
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
    final title = (course['title'] ?? '').toString().toLowerCase();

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

  void _showProfileDropdown() {
    showMenu(
      context: context,
      position: const RelativeRect.fromLTRB(
        20,
        72,
        90,
        0,
      ),
      color: Colors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      items: [
        PopupMenuItem(
          height: 48,
          onTap: () {
            Future.delayed(
              const Duration(milliseconds: 100),
                  () {
                if (mounted) {
                  Navigator.pushNamed(
                    context,
                    '/login',
                  );
                }
              },
            );
          },
          child: const Row(
            children: [
              Icon(
                Icons.login,
                size: 19,
                color: Colors.black87,
              ),
              SizedBox(width: 12),
              Text(
                'Login',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          height: 48,
          onTap: () {
            Future.delayed(
              const Duration(milliseconds: 100),
                  () {
                if (mounted) {
                  Navigator.pushNamed(
                    context,
                    '/empty-wishlist',
                  );
                }
              },
            );
          },
          child: const Row(
            children: [
              Icon(
                Icons.favorite_border,
                size: 19,
                color: Colors.black87,
              ),
              SizedBox(width: 12),
              Text(
                'My Wishlist',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          height: 48,
          onTap: () {
            Future.delayed(
              const Duration(milliseconds: 100),
                  () {
                if (mounted) {
                  Navigator.pushNamed(
                    context,
                    '/account-details',
                  );
                }
              },
            );
          },
          child: const Row(
            children: [
              Icon(
                Icons.person_outline,
                size: 19,
                color: Colors.black87,
              ),
              SizedBox(width: 12),
              Text(
                'Account Details',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          height: 48,
          onTap: () {
            Future.delayed(
              const Duration(milliseconds: 100),
                  () {
                if (mounted) {
                  Navigator.pushNamed(
                    context,
                    '/certificate',
                  );
                }
              },
            );
          },
          child: const Row(
            children: [
              Image(
                image: AssetImage(
                  'assets/images/certification_icon.png',
                ),
                width: 20,
                height: 20,
                fit: BoxFit.contain,
              ),
              SizedBox(width: 12),
              Text(
                'Certification',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          height: 48,
          onTap: () {
            Future.delayed(
              const Duration(milliseconds: 100),
                  () {
                if (mounted) {
                  Navigator.pushNamed(
                    context,
                    '/verify-certificate',
                  );
                }
              },
            );
          },
          child: const Row(
            children: [
              Image(
                image: AssetImage(
                  'assets/images/verification_qr.png',
                ),
                width: 20,
                height: 20,
                fit: BoxFit.contain,
              ),
              SizedBox(width: 12),
              Text(
                'Verify Certificate',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _chipBackground(
      String category,
      bool selected,
      ) {
    if (selected) {
      return const Color(0xFF2563EB);
    }

    switch (category) {
      case 'Fitness':
        return const Color(0xFFF2F0FF);
      case 'Nutrition':
        return const Color(0xFFF0F4FF);
      case 'Skill':
        return const Color(0xFFEAF9F6);
      default:
        return Colors.white;
    }
  }

  Color _chipBorder(
      String category,
      bool selected,
      ) {
    if (selected) {
      return const Color(0xFF2563EB);
    }

    switch (category) {
      case 'Fitness':
        return const Color(0xFFE4DFFF);
      case 'Nutrition':
        return const Color(0xFFDDE7FF);
      case 'Skill':
        return const Color(0xFFD0F1EA);
      default:
        return const Color(0xFFE6E8EC);
    }
  }

  Color _featuredColor(int index) {
    if (index % 3 == 0) {
      return const Color(0xFF0759C7);
    }

    if (index % 3 == 1) {
      return const Color(0xFF5A45D6);
    }

    return const Color(0xFF17B8B5);
  }

  // ============================================================
  // SEARCH + RECENT
  // ============================================================

  Widget _buildSearchAndRecent(
      Map<String, dynamic> search,
      List<dynamic> recentCategories,
      ) {
    return Center(
      child: SizedBox(
        width: 350,
        height: 103,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D000000),
                offset: Offset(0, 10),
                blurRadius: 10,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 21,
              right: 22,
              top: 19,
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 307,
                  height: 20,
                  child: TextField(
                    textAlignVertical:
                    TextAlignVertical.center,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 1,
                      letterSpacing: 0,
                    ),
                    decoration: InputDecoration(
                      hintText:
                      search['hint']?.toString() ??
                          'Search for courses, skills...',
                      hintStyle: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1,
                        letterSpacing: 0,
                        color: Color(0xFF9A9A9A),
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF777777),
                        size: 17,
                      ),
                      prefixIconConstraints:
                      const BoxConstraints(
                        minWidth: 20,
                        maxWidth: 20,
                        minHeight: 20,
                        maxHeight: 20,
                      ),
                      suffixIcon: const Icon(
                        Icons.tune_rounded,
                        color: Color(0xFF777777),
                        size: 16,
                      ),
                      suffixIconConstraints:
                      const BoxConstraints(
                        minWidth: 20,
                        maxWidth: 20,
                        minHeight: 20,
                        maxHeight: 20,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),

                const SizedBox(height: 26),

                SizedBox(
                  width: 307,
                  height: 25,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.zero,
                    itemCount:
                    recentCategories.length,
                    separatorBuilder: (_, __) =>
                    const SizedBox(width: 10),
                    itemBuilder:
                        (context, index) {
                      final category =
                      recentCategories[index]
                          .toString();

                      final isSelected =
                          selectedCategory ==
                              category;

                      final isAll =
                          category == 'All';

                      return GestureDetector(
                        onTap: () {
                          _selectRecentCategory(
                            category,
                          );
                        },
                        child: Container(
                          width: isAll ? 37 : null,
                          height: 25,
                          constraints: isAll
                              ? null
                              : const BoxConstraints(
                            minWidth: 43,
                          ),
                          padding: isAll
                              ? EdgeInsets.zero
                              : const EdgeInsets
                              .symmetric(
                            horizontal: 12,
                          ),
                          alignment: Alignment.center,
                          decoration:
                          BoxDecoration(
                            color:
                            _chipBackground(
                              category,
                              isSelected,
                            ),
                            borderRadius:
                            BorderRadius.circular(
                              26,
                            ),
                            border: Border.all(
                              color: _chipBorder(
                                category,
                                isSelected,
                              ),
                              width: 0.7,
                            ),
                          ),
                          child: Text(
                            category,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10,
                              fontWeight: isAll
                                  ? FontWeight.w400
                                  : FontWeight.w500,
                              height: 1,
                              letterSpacing: 0,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(
                                0xFF262626,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // FEATURED COURSE
  // IMAGE REMOVED - FRAME + TEXT + COLOR ONLY
  // ============================================================

  Widget _buildFeaturedCard(
      Map<String, dynamic> course,
      int index,
      ) {
    final title =
        course['title']?.toString() ?? '';

    final courseCount =
        course['courseCount']?.toString() ?? '';

    return GestureDetector(
      onTap: () {
        _openFeaturedCourse(course);
      },
      child: Container(
        width: 145,
        height: 139,
        decoration: BoxDecoration(
          color: _featuredColor(index),
          borderRadius:
          BorderRadius.circular(12),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            // ======================================================
            // TITLE
            // ======================================================

            Positioned(
              left: 20,
              top: 14,
              width: 109,
              height: 37,
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow:
                    TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight:
                      FontWeight.w500,
                      height: 1,
                      letterSpacing: -0.32,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    courseCount,
                    maxLines: 1,
                    overflow:
                    TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      fontWeight:
                      FontWeight.w300,
                      height: 1,
                      letterSpacing: -0.20,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // ======================================================
            // HEART
            // ======================================================

            Positioned(
              right: 8,
              top: 8,
              child: Container(
                width: 19,
                height: 19,
                decoration: BoxDecoration(
                  color:
                  Colors.white.withOpacity(
                    0.18,
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.favorite_border,
                  color: Colors.white,
                  size: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // ONGOING COURSE
  // ============================================================

  Widget _buildOngoingCourse(
      Map<String, dynamic> course,
      ) {
    final title =
        course['title']?.toString() ?? '';

    final category =
        course['category']?.toString() ?? '';

    final lessons =
        course['lessons']?.toString() ?? '';

    final image =
        course['image']?.toString() ?? '';

    final num progress =
    course['progress'] is num
        ? course['progress'] as num
        : 0;

    return GestureDetector(
      onTap: () {
        _openOngoingCourse(course);
      },
      child: Container(
        width: 350,
        height: 95,
        padding: const EdgeInsets.fromLTRB(
          20,
          15,
          24,
          17,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
          BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color:
              Colors.black.withOpacity(0.025),
              blurRadius: 7,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: SizedBox(
          width: 306,
          height: 63,
          child: Row(
            crossAxisAlignment:
            CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 59,
                height: 59,
                child: ClipOval(
                  child: image.isNotEmpty
                      ? Image.asset(
                    image,
                    width: 59,
                    height: 59,
                    fit: BoxFit.cover,
                    alignment:
                    Alignment.center,
                    filterQuality:
                    FilterQuality.high,
                    errorBuilder: (
                        context,
                        error,
                        stackTrace,
                        ) {
                      return Container(
                        width: 59,
                        height: 59,
                        color:
                        const Color(
                          0xFFEDEFF2,
                        ),
                        child:
                        const Icon(
                          Icons.person,
                          size: 24,
                          color:
                          Colors.grey,
                        ),
                      );
                    },
                  )
                      : Container(
                    width: 59,
                    height: 59,
                    color:
                    const Color(
                      0xFFEDEFF2,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 17),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow:
                            TextOverflow
                                .ellipsis,
                            style:
                            const TextStyle(
                              fontFamily:
                              'Poppins',
                              fontSize: 12,
                              fontWeight:
                              FontWeight.w500,
                              height: 1,
                              letterSpacing:
                              -0.24,
                              color:
                              Colors.black,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.more_horiz,
                          size: 17,
                          color:
                          Color(0xFF454545),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    Text(
                      category,
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10,
                        fontWeight:
                        FontWeight.w300,
                        height: 1,
                        letterSpacing: -0.20,
                        color:
                        Color(0xFF2563EB),
                      ),
                    ),

                    const SizedBox(height: 5),

                    SizedBox(
                      width: 230,
                      height: 19,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              lessons,
                              maxLines: 1,
                              overflow:
                              TextOverflow
                                  .ellipsis,
                              style:
                              const TextStyle(
                                fontFamily:
                                'Poppins',
                                fontSize: 8,
                                fontWeight:
                                FontWeight
                                    .w500,
                                height: 1,
                                letterSpacing:
                                -0.16,
                                color:
                                Color(
                                  0xFF222222,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(
                            width: 5,
                          ),

                          Text(
                            '${progress.toInt()}%',
                            style:
                            const TextStyle(
                              fontFamily:
                              'Poppins',
                              fontSize: 8,
                              fontWeight:
                              FontWeight
                                  .w500,
                              height: 1,
                              letterSpacing:
                              -0.16,
                              color:
                              Color(
                                0xFF222222,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 4),

                    SizedBox(
                      width: 230,
                      height: 3,
                      child: ClipRRect(
                        borderRadius:
                        BorderRadius.circular(
                          10,
                        ),
                        child:
                        LinearProgressIndicator(
                          value:
                          (progress / 100)
                              .clamp(
                            0.0,
                            1.0,
                          )
                              .toDouble(),
                          minHeight: 3,
                          backgroundColor:
                          const Color(
                            0xFFE4E5E7,
                          ),
                          valueColor:
                          const AlwaysStoppedAnimation<
                              Color>(
                            Color(0xFF222222),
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
      ),
    );
  }

  // ============================================================
  // CERTIFIED BY
  // ============================================================

  Widget _buildCertifiedBy(
      List<dynamic> certifiedBy,
      ) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 350,
          height: 30,
          child: Text(
            'Certified By',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              height: 1,
              letterSpacing: -0.40,
              color: Colors.black,
            ),
          ),
        ),

        const SizedBox(height: 21),

        SizedBox(
          width: 350,
          height: 36,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // NSDC
              if (certifiedBy.isNotEmpty)
                Positioned(
                  left: 1,
                  top: 0,
                  width: 62,
                  height: 36,
                  child: _buildCertifiedLogo(
                    certifiedBy[0],
                    62,
                    36,
                  ),
                ),

              // SKILL INDIA
              if (certifiedBy.length > 1)
                Positioned(
                  left: 88,
                  top: 0,
                  width: 43,
                  height: 35,
                  child: _buildCertifiedLogo(
                    certifiedBy[1],
                    43,
                    35,
                  ),
                ),

              // IAO
              if (certifiedBy.length > 2)
                Positioned(
                  left: 158,
                  top: 0,
                  width: 35,
                  height: 35,
                  child: _buildCertifiedLogo(
                    certifiedBy[2],
                    35,
                    35,
                  ),
                ),

              // MSME
              if (certifiedBy.length > 3)
                Positioned(
                  left: 219,
                  top: 5,
                  width: 60,
                  height: 27,
                  child: _buildCertifiedLogo(
                    certifiedBy[3],
                    60,
                    27,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCertifiedLogo(
      dynamic item,
      double width,
      double height,
      ) {
    final data =
    Map<String, dynamic>.from(item);

    final image =
        data['image']?.toString() ?? '';

    final name =
        data['name']?.toString() ?? '';

    if (image.isEmpty) {
      return Center(
        child: Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 7,
            color: Colors.black,
          ),
        ),
      );
    }

    return SizedBox(
      width: width,
      height: height,
      child: Image.asset(
        image,
        width: width,
        height: height,
        fit: BoxFit.contain,
        alignment: Alignment.center,
        filterQuality: FilterQuality.high,
        errorBuilder: (
            context,
            error,
            stackTrace,
            ) {
          return Center(
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 7,
                color: Colors.black,
              ),
            ),
          );
        },
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<
        SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness:
        Brightness.light,
        statusBarBrightness:
        Brightness.dark,
        systemNavigationBarColor:
        Colors.black,
        systemNavigationBarIconBrightness:
        Brightness.light,
      ),
      child: FutureBuilder<
          Map<String, dynamic>>(
        future: _homeFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Scaffold(
              backgroundColor: Colors.black,
              body: Center(
                child:
                CircularProgressIndicator(),
              ),
            );
          }

          if (snapshot.hasError ||
              !snapshot.hasData) {
            return const Scaffold(
              body: Center(
                child: Text(
                  'Unable to load home',
                ),
              ),
            );
          }

          final data = snapshot.data!;

          final greeting =
              data['greeting'] ??
                  'Guru Siddharth';

          final role =
              data['role'] ?? 'Student';

          final search = data['search'] is Map
              ? Map<String, dynamic>.from(
            data['search'] as Map,
          )
              : <String, dynamic>{};

          final recentCategories =
          data['recentCategories'] is List
              ? List<dynamic>.from(
            data['recentCategories'],
          )
              : <dynamic>[];

          final featuredCourses =
          data['featuredCourses'] is List
              ? List<dynamic>.from(
            data['featuredCourses'],
          )
              : <dynamic>[];

          final ongoingCourses =
          data['ongoingCourses'] is List
              ? List<dynamic>.from(
            data['ongoingCourses'],
          )
              : <dynamic>[];

          final certifiedBy =
          data['certifiedBy'] is List
              ? List<dynamic>.from(
            data['certifiedBy'],
          )
              : <dynamic>[];

          List<dynamic> filteredCourses;

          if (selectedCategory == 'All') {
            filteredCourses =
                ongoingCourses.where((course) {
                  if (course is! Map) {
                    return false;
                  }

                  final category =
                      course['category']
                          ?.toString() ??
                          '';

                  return category == 'Fitness' ||
                      category == 'Nutrition';
                }).toList();
          } else if (selectedCategory ==
              'Skill') {
            filteredCourses =
                ongoingCourses.where((course) {
                  if (course is! Map) {
                    return false;
                  }

                  return course['category'] ==
                      'Skill';
                }).toList();
          } else {
            filteredCourses =
                ongoingCourses.where((course) {
                  if (course is! Map) {
                    return false;
                  }

                  return course['category'] ==
                      selectedCategory;
                }).toList();
          }

          return Scaffold(
            backgroundColor: Colors.black,
            body: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // ==================================================
                  // HEADER
                  // ==================================================

                  Container(
                    color: Colors.black,
                    padding:
                    const EdgeInsets.fromLTRB(
                      16,
                      9,
                      16,
                      12,
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap:
                          _showProfileDropdown,
                          child: ClipOval(
                            child: SizedBox(
                              width: 39,
                              height: 39,
                              child: Image.asset(
                                'assets/images/profile.png',
                                fit: BoxFit.cover,
                                errorBuilder: (
                                    context,
                                    error,
                                    stackTrace,
                                    ) {
                                  return Container(
                                    color:
                                    Colors.grey,
                                    child:
                                    const Icon(
                                      Icons.person,
                                      color:
                                      Colors.white,
                                      size: 21,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 9),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            mainAxisAlignment:
                            MainAxisAlignment
                                .center,
                            children: [
                              Text(
                                greeting.toString(),
                                maxLines: 1,
                                overflow:
                                TextOverflow
                                    .ellipsis,
                                style:
                                const TextStyle(
                                  fontFamily:
                                  'Poppins',
                                  fontSize: 14,
                                  height: 1.15,
                                  fontWeight:
                                  FontWeight.w600,
                                  color:
                                  Colors.white,
                                ),
                              ),
                              const SizedBox(
                                height: 2,
                              ),
                              Text(
                                role.toString(),
                                style:
                                const TextStyle(
                                  fontFamily:
                                  'Poppins',
                                  fontSize: 8,
                                  height: 1.1,
                                  fontWeight:
                                  FontWeight.w400,
                                  color:
                                  Color(
                                    0xFFA8A8A8,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ==================================================
                        // NOTIFICATION
                        // ==================================================

                        GestureDetector(
                          onTap:
                          _openNotifications,
                          child: SizedBox(
                            width: 30,
                            height: 30,
                            child: Stack(
                              clipBehavior:
                              Clip.none,
                              children: [
                                const Center(
                                  child: SizedBox(
                                    width: 18,
                                    height: 20,
                                    child: Icon(
                                      Icons
                                          .notifications_none,
                                      color:
                                      Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),

                                // GREEN INDICATOR
                                if (_hasUnreadNotification)
                                  Positioned(
                                    right: 3,
                                    top: 4,
                                    child:
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration:
                                      BoxDecoration(
                                        color:
                                        const Color(
                                          0xFF22D3C5,
                                        ),
                                        shape:
                                        BoxShape
                                            .circle,
                                        border:
                                        Border.all(
                                          color:
                                          Colors.black,
                                          width: 1,
                                        ),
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

                  // ==================================================
                  // MAIN BODY
                  // ==================================================

                  Expanded(
                    child: Container(
                      width:
                      double.infinity,
                      decoration:
                      const BoxDecoration(
                        color:
                        Color(0xFFF5F7FA),
                        borderRadius:
                        BorderRadius.only(
                          topLeft:
                          Radius.circular(25),
                          topRight:
                          Radius.circular(25),
                        ),
                      ),
                      child:
                      SingleChildScrollView(
                        physics:
                        const BouncingScrollPhysics(),
                        child: Padding(
                          padding:
                          const EdgeInsets
                              .fromLTRB(
                            20,
                            24,
                            20,
                            24,
                          ),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              // SEARCH
                              _buildSearchAndRecent(
                                search,
                                recentCategories,
                              ),

                              const SizedBox(
                                height: 26,
                              ),

                              // ==================================================
                              // FEATURED HEADER
                              // ==================================================

                              SizedBox(
                                width: 350,
                                height: 30,
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                                  crossAxisAlignment:
                                  CrossAxisAlignment
                                      .center,
                                  children: [
                                    const Text(
                                      'Featured Courses',
                                      style:
                                      TextStyle(
                                        fontFamily:
                                        'Poppins',
                                        fontSize: 20,
                                        fontWeight:
                                        FontWeight
                                            .w500,
                                        height: 1,
                                        letterSpacing:
                                        -0.40,
                                        color:
                                        Colors.black,
                                      ),
                                    ),
                                    Padding(
                                      padding:
                                      const EdgeInsets
                                          .only(
                                        right: 2,
                                      ),
                                      child:
                                      GestureDetector(
                                        onTap: () {},
                                        child:
                                        const Text(
                                          'See all  ›',
                                          style:
                                          TextStyle(
                                            fontFamily:
                                            'Poppins',
                                            fontSize:
                                            10,
                                            fontWeight:
                                            FontWeight
                                                .w500,
                                            height: 1,
                                            letterSpacing:
                                            0,
                                            color:
                                            Color(
                                              0xFF2563EB,
                                            ),
                                            decoration:
                                            TextDecoration
                                                .underline,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(
                                height: 13,
                              ),

                              // ==================================================
                              // FEATURED CARDS
                              // ==================================================

                              SizedBox(
                                width: 350,
                                height: 139,
                                child: ListView
                                    .separated(
                                  scrollDirection:
                                  Axis.horizontal,
                                  clipBehavior:
                                  Clip.none,
                                  padding:
                                  const EdgeInsets
                                      .only(
                                    left: 4,
                                  ),
                                  itemCount:
                                  featuredCourses
                                      .length,
                                  separatorBuilder:
                                      (_, __) =>
                                  const SizedBox(
                                    width: 9,
                                  ),
                                  itemBuilder:
                                      (
                                      context,
                                      index,
                                      ) {
                                    final course =
                                    Map<String,
                                        dynamic>.from(
                                      featuredCourses[
                                      index],
                                    );

                                    return _buildFeaturedCard(
                                      course,
                                      index,
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(
                                height: 24,
                              ),

                              // ==================================================
                              // ONGOING HEADER
                              // ==================================================

                              const SizedBox(
                                width: 350,
                                height: 30,
                                child: Text(
                                  'Ongoing Courses',
                                  style: TextStyle(
                                    fontFamily:
                                    'Poppins',
                                    fontSize: 20,
                                    fontWeight:
                                    FontWeight
                                        .w500,
                                    height: 1,
                                    letterSpacing:
                                    -0.40,
                                    color:
                                    Colors.black,
                                  ),
                                ),
                              ),

                              const SizedBox(
                                height: 17,
                              ),

                              // ==================================================
                              // ONGOING COURSES
                              // ==================================================

                              if (filteredCourses
                                  .isEmpty)
                                Container(
                                  width: 350,
                                  height: 95,
                                  alignment:
                                  Alignment
                                      .center,
                                  decoration:
                                  BoxDecoration(
                                    color:
                                    Colors.white,
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                      20,
                                    ),
                                  ),
                                  child:
                                  const Text(
                                    'No courses available',
                                    style:
                                    TextStyle(
                                      fontFamily:
                                      'Poppins',
                                      fontSize: 9,
                                      color:
                                      Colors.grey,
                                    ),
                                  ),
                                )
                              else
                                ListView
                                    .separated(
                                  shrinkWrap: true,
                                  physics:
                                  const NeverScrollableScrollPhysics(),
                                  itemCount:
                                  filteredCourses
                                      .length,
                                  separatorBuilder:
                                      (_, __) =>
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  itemBuilder:
                                      (
                                      context,
                                      index,
                                      ) {
                                    final course =
                                    Map<String,
                                        dynamic>.from(
                                      filteredCourses[
                                      index],
                                    );

                                    return _buildOngoingCourse(
                                      course,
                                    );
                                  },
                                ),

                              const SizedBox(
                                height: 30,
                              ),

                              // ==================================================
                              // CERTIFIED BY
                              // ==================================================

                              _buildCertifiedBy(
                                certifiedBy,
                              ),

                              const SizedBox(
                                height: 12,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}