
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui_loader.dart';
import 'page7.dart';
import 'page9.dart';
import 'page10.dart';
import 'app_header.dart';

class Page8 extends StatefulWidget {
  const Page8({super.key});

  @override
  State<Page8> createState() => _Page8State();
}

class _Page8State extends State<Page8> {
// --------------------------------------------------
// COLORS
// --------------------------------------------------

  static const Color blue = Color(0xFF0B4F9C);
  static const Color lightBlue = Color(0xFFF3F8FB);
  static const Color currentBlue = Color(0xFFF0F8FF);

  static const Color darkText = Color(0xFF17191C);
  static const Color greyText = Color(0xFF70757A);

  static const Color green = Color(0xFF36B98B);
  static const Color lockedGrey = Color(0xFFB8BDC2);

  static const Color borderGrey = Color(0xFFD9DDE0);

// 0 = nothing expanded
// 1 = Module 1 expanded
// 2 = Module 2 expanded
  int expandedModule = 2;

// --------------------------------------------------
// BUILD
// --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: loadUiData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(
                color: blue,
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }

        final Map<String, dynamic> data =
            snapshot.data ?? {};

        final dynamic rawPage8 = data['page8'];

        if (rawPage8 is! Map) {
          return _errorScreen(
            'Page 8 data not found',
          );
        }

        final Map<String, dynamic> page8 =
        Map<String, dynamic>.from(rawPage8);

        final String title =
            page8['title']?.toString() ??
                'Course Syllabus';

        final int progress =
        _getProgress(page8);

        final int completedLessons =
        _getCompletedLessons(page8);

        final int totalLessons =
        _getTotalLessons(page8);

        final List<dynamic> modules =
        page8['modules'] is List
            ? List<dynamic>.from(
          page8['modules'],
        )
            : [];

        return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Column(
              children: [
                _buildHeader(title),

                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: lightBlue,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        21,
                        16,
                        21,
                        12,
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                        children: [
                          _buildProgressCard(
                            progress: progress,
                            completedLessons:
                            completedLessons,
                            totalLessons:
                            totalLessons,
                          ),

                          const SizedBox(
                            height: 14,
                          ),

                          Expanded(
                            child: Column(
                              children: List.generate(
                                modules.length,
                                    (index) {
                                  final dynamic rawModule =
                                  modules[index];

                                  if (rawModule is! Map) {
                                    return const SizedBox();
                                  }

                                  final Map<String, dynamic>
                                  module =
                                  Map<String, dynamic>.from(
                                    rawModule,
                                  );

                                  final bool last =
                                      index ==
                                          modules.length - 1;

                                  return Padding(
                                    padding:
                                    EdgeInsets.only(
                                      bottom:
                                      last ? 0 : 8,
                                    ),
                                    child:
                                    _buildModule(module),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

// --------------------------------------------------
// ERROR
// --------------------------------------------------

  Widget _errorScreen(String message) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          message,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

// --------------------------------------------------
// HEADER
// --------------------------------------------------

  Widget _buildHeader(String title) {
    return SizedBox(
      height: 64,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: Row(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                Navigator.pop(context);
              },
              child: const SizedBox(
                width: 28,
                height: 50,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 21,
                ),
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const AppNotificationButton(
              color: Colors.white,
              iconSize: 29,
            ),
          ],
        ),
      ),
    );
  }

// --------------------------------------------------
// COURSE PROGRESS
// --------------------------------------------------

  Widget _buildProgressCard({
    required int progress,
    required int completedLessons,
    required int totalLessons,
  }) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        width: 500,
        constraints: const BoxConstraints(
          maxWidth: 500,
        ),
        padding: const EdgeInsets.fromLTRB(
          24,
          18,
          24,
          18,
        ),
        decoration: BoxDecoration(
          color: lightBlue,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Course Progress',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      height: 1.0,
                      fontWeight: FontWeight.w600,
                      color: darkText,
                    ),
                  ),
                ),
                Text(
                  '$progress% Complete',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    height: 1.0,
                    fontWeight: FontWeight.w600,
                    color: blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            ClipRRect(
              borderRadius:
              BorderRadius.circular(20),
              child: SizedBox(
                width: double.infinity,
                height: 14,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 14,
                      color: Colors.white,
                    ),

                    FractionallySizedBox(
                      widthFactor:
                      progress / 100,
                      child: Container(
                        height: 14,
                        color: blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            Text(
              '$completedLessons of '
                  '$totalLessons lessons finished',
              style: GoogleFonts.poppins(
                fontSize: 14,
                height: 1.0,
                fontWeight: FontWeight.w400,
                color: greyText,
              ),
            ),
          ],
        ),
      ),
    );
  }

// --------------------------------------------------
// MODULE
// --------------------------------------------------

  Widget _buildModule(
      Map<String, dynamic> module,
      ) {
    final int moduleId =
    _toInt(module['id'], 0);

    final String rawTitle =
        module['title']?.toString() ?? '';

    final String moduleTitle =
    _cleanModuleTitle(
      rawTitle,
      moduleId,
    );

    final int total =
    _toInt(
      module['totalLessons'],
      0,
    );

    if (moduleId == 1) {
      return _buildModuleOne(
        module: module,
        title: moduleTitle,
        total: total,
      );
    }

    if (moduleId == 2) {
      return _buildModuleTwo(
        module: module,
        title: moduleTitle,
        total: total,
      );
    }

    return _buildLockedModule(
      moduleId: moduleId,
      title: moduleTitle,
    );
  }

// --------------------------------------------------
// MODULE 1
// NO BLACK SPLASH / NO BLINK
// --------------------------------------------------

  Widget _buildModuleOne({
    required Map<String, dynamic> module,
    required String title,
    required int total,
  }) {
    final bool expanded =
        expandedModule == 1;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(0.055),
            blurRadius: 9,
            offset:
            const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius:
        BorderRadius.circular(20),
        child: Column(
          children: [
// HEADER
            GestureDetector(
              behavior:
              HitTestBehavior.opaque,
              onTap: () {
                if (!mounted) return;

                setState(() {
                  expandedModule =
                  expanded ? 0 : 1;
                });
              },
              child: SizedBox(
                height: 69,
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 25,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons
                            .check_circle_outline,
                        color: green,
                        size: 30,
                      ),

                      const SizedBox(
                        width: 14,
                      ),

                      Expanded(
                        child: Text(
                          'Module 1: $title',
                          maxLines: 1,
                          overflow:
                          TextOverflow.ellipsis,
                          style:
                          GoogleFonts.poppins(
                            color: darkText,
                            fontSize: 16,
                            fontWeight:
                            FontWeight.w600,
                          ),
                        ),
                      ),

                      Text(
                        '$total/$total lessons • Done',
                        style:
                        GoogleFonts.poppins(
                          color: green,
                          fontSize: 14,
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

// LESSONS
            AnimatedSize(
              duration:
              const Duration(
                milliseconds: 180,
              ),
              curve: Curves.easeOut,
              alignment:
              Alignment.topCenter,
              child: expanded
                  ? _buildLessons(
                module,
                1,
              )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

// --------------------------------------------------
// MODULE 2
// NO BLACK SPLASH / NO BLINK
// --------------------------------------------------

  Widget _buildModuleTwo({
    required Map<String, dynamic> module,
    required String title,
    required int total,
  }) {
    final bool expanded =
        expandedModule == 2;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color: blue,
          width: 2.5,
        ),
      ),
      child: ClipRRect(
        borderRadius:
        BorderRadius.circular(18),
        child: Column(
          children: [
// HEADER
            GestureDetector(
              behavior:
              HitTestBehavior.opaque,
              onTap: () {
                if (!mounted) return;

                setState(() {
                  expandedModule =
                  expanded ? 0 : 2;
                });
              },
              child: SizedBox(
                height: 68,
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 25,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons
                            .menu_book_outlined,
                        color: blue,
                        size: 30,
                      ),

                      const SizedBox(
                        width: 14,
                      ),

                      Expanded(
                        child: Text(
                          'Module 2: $title',
                          maxLines: 1,
                          overflow:
                          TextOverflow.ellipsis,
                          style:
                          GoogleFonts.poppins(
                            color: darkText,
                            fontSize: 16,
                            fontWeight:
                            FontWeight.w600,
                          ),
                        ),
                      ),

                      Text(
                        '2/$total lessons',
                        style:
                        GoogleFonts.poppins(
                          color: blue,
                          fontSize: 14,
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

// LESSONS
            AnimatedSize(
              duration:
              const Duration(
                milliseconds: 180,
              ),
              curve: Curves.easeOut,
              alignment:
              Alignment.topCenter,
              child: expanded
                  ? _buildLessons(
                module,
                2,
              )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

// --------------------------------------------------
// LESSON LIST
// --------------------------------------------------

  Widget _buildLessons(
      Map<String, dynamic> module,
      int moduleId,
      ) {
    final List<dynamic> lessons =
    module['lessons'] is List
        ? List<dynamic>.from(
      module['lessons'],
    )
        : [];

    final dynamic quiz =
    module['quiz'];

    return Column(
      children: [
        Container(
          height: 1,
          color:
          const Color(0xFFE8E8E8),
        ),

        ...List.generate(
          lessons.length,
              (index) {
            final dynamic rawLesson =
            lessons[index];

            if (rawLesson is! Map) {
              return const SizedBox();
            }

            final Map<String, dynamic>
            lesson =
            Map<String, dynamic>.from(
              rawLesson,
            );

            return _buildLessonRow(
              lesson,
              moduleId,
              index,
            );
          },
        ),

        if (quiz is Map)
          _buildQuizRow(
            Map<String, dynamic>.from(
              quiz,
            ),
            moduleId,
          ),
      ],
    );
  }

// --------------------------------------------------
// LESSON ROW
// --------------------------------------------------

  Widget _buildLessonRow(
      Map<String, dynamic> lesson,
      int moduleId,
      int lessonIndex,
      ) {
    final String lessonId =
        lesson['id']?.toString() ?? '';

    final String title =
        lesson['title']?.toString() ?? '';

    final String duration =
        lesson['time']?.toString() ??
            lesson['duration']?.toString() ??
            '';

    bool completed = false;
    bool current = false;

    if (moduleId == 1) {
      completed = true;
    }

    if (moduleId == 2) {
      if (lessonId == '2.1') {
        completed = true;
      }

      if (lessonId == '2.2') {
        current = true;
      }
    }

    return GestureDetector(
      behavior:
      HitTestBehavior.opaque,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Page7(
              lessonIndex:
              _getGlobalLessonIndex(
                moduleId,
                lessonIndex,
              ),
            ),
          ),
        );
      },
      child: Container(
        height: 42,
        margin:
        const EdgeInsets.symmetric(
          horizontal: 24,
        ),
        decoration: BoxDecoration(
          color: current
              ? currentBlue
              : Colors.transparent,
          borderRadius:
          BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const SizedBox(width: 3),

            _lessonIcon(
              completed: completed,
              current: current,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                '$lessonId: $title',
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                style:
                GoogleFonts.poppins(
                  color: current
                      ? blue
                      : const Color(
                    0xFF5F6063,
                  ),
                  fontSize: 13.5,
                  fontWeight:
                  FontWeight.w400,
                ),
              ),
            ),

            const SizedBox(width: 8),

            Text(
              duration,
              style:
              GoogleFonts.poppins(
                color: const Color(
                  0xFF656565,
                ),
                fontSize: 12.5,
                fontWeight:
                FontWeight.w400,
              ),
            ),

            const SizedBox(width: 3),
          ],
        ),
      ),
    );
  }

// --------------------------------------------------
// LESSON ICON
// --------------------------------------------------

  Widget _lessonIcon({
    required bool completed,
    required bool current,
  }) {
    if (completed) {
      return const Icon(
        Icons.check,
        color: green,
        size: 23,
      );
    }

    if (current) {
      return const Icon(
        Icons.play_circle_outline,
        color: blue,
        size: 26,
      );
    }

    return const Icon(
      Icons.circle_outlined,
      color: Color(0xFF8B8D90),
      size: 25,
    );
  }

// --------------------------------------------------
// QUIZ
// --------------------------------------------------

  Widget _buildQuizRow(
      Map<String, dynamic> quiz,
      int moduleId,
      ) {
    final String title =
        quiz['title']?.toString() ??
            'Module $moduleId Assessment Quiz';

    final String questions =
        quiz['questions']?.toString() ??
            '10 Qs';

    final bool locked =
        quiz['locked'] == true;

    return GestureDetector(
      behavior:
      HitTestBehavior.opaque,
      onTap: locked
          ? null
          : () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Page10(
              moduleNumber:
              moduleId,
            ),
          ),
        );
      },
      child: Container(
        height: 43,
        margin:
        const EdgeInsets.fromLTRB(
          24,
          2,
          24,
          8,
        ),
        child: Row(
          children: [
            Icon(
              Icons.help_outline,
              color: locked
                  ? lockedGrey
                  : const Color(
                0xFF65676A,
              ),
              size: 24,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                style:
                GoogleFonts.poppins(
                  color: locked
                      ? lockedGrey
                      : const Color(
                    0xFF505154,
                  ),
                  fontSize: 13.5,
                  fontWeight:
                  FontWeight.w400,
                ),
              ),
            ),

            Text(
              questions,
              style:
              GoogleFonts.poppins(
                color: locked
                    ? lockedGrey
                    : const Color(
                  0xFF707174,
                ),
                fontSize: 12.5,
                fontWeight:
                FontWeight.w400,
              ),
            ),

            const SizedBox(width: 3),
          ],
        ),
      ),
    );
  }

// --------------------------------------------------
// LOCKED MODULE
// --------------------------------------------------

  Widget _buildLockedModule({
    required int moduleId,
    required String title,
  }) {
    return GestureDetector(
      behavior:
      HitTestBehavior.opaque,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Page9(
              moduleNumber: moduleId,
            ),
          ),
        );
      },
      child: Container(
        height: 67,
        padding:
        const EdgeInsets.symmetric(
          horizontal: 25,
        ),
        decoration: BoxDecoration(
          color:
          const Color(0xFFF7F8F9),
          borderRadius:
          BorderRadius.circular(18),
          border: Border.all(
            color: borderGrey,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.lock_outline,
              color: lockedGrey,
              size: 29,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                'Module $moduleId: $title',
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                style:
                GoogleFonts.poppins(
                  color: lockedGrey,
                  fontSize: 15.5,
                  fontWeight:
                  FontWeight.w600,
                ),
              ),
            ),

            Text(
              'Locked',
              style:
              GoogleFonts.poppins(
                color: lockedGrey,
                fontSize: 14,
                fontWeight:
                FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

// --------------------------------------------------
// GLOBAL LESSON INDEX
// --------------------------------------------------

  int _getGlobalLessonIndex(
      int moduleId,
      int lessonIndex,
      ) {
    if (moduleId == 1) {
      return lessonIndex;
    }

    if (moduleId == 2) {
      return 3 + lessonIndex;
    }

    if (moduleId == 3) {
      return 7 + lessonIndex;
    }

    if (moduleId == 4) {
      return 10 + lessonIndex;
    }

    return lessonIndex;
  }

// --------------------------------------------------
// MODULE TITLE CLEAN
// --------------------------------------------------

  String _cleanModuleTitle(
      String title,
      int moduleId,
      ) {
    final String prefix =
        'Module $moduleId: ';

    if (title.startsWith(prefix)) {
      return title.substring(
        prefix.length,
      );
    }

    return title;
  }

// --------------------------------------------------
// PROGRESS
// --------------------------------------------------

  int _getProgress(
      Map<String, dynamic> page8,
      ) {
    if (page8['progressValue'] is num) {
      final double value =
      (page8['progressValue'] as num)
          .toDouble();

      return (value * 100)
          .round()
          .clamp(0, 100);
    }

    final String percent =
        page8['progressPercent']
            ?.toString() ??
            '';

    final match =
    RegExp(r'(\d+)')
        .firstMatch(percent);

    if (match != null) {
      return int.tryParse(
        match.group(1)!,
      ) ??
          65;
    }

    return 65;
  }

// --------------------------------------------------
// COMPLETED LESSONS
// --------------------------------------------------

  int _getCompletedLessons(
      Map<String, dynamic> page8,
      ) {
    final String text =
        page8['lessonsFinished']
            ?.toString() ??
            '';

    final match =
    RegExp(r'(\d+)\s+of')
        .firstMatch(text);

    if (match != null) {
      return int.tryParse(
        match.group(1)!,
      ) ??
          8;
    }

    return 8;
  }

// --------------------------------------------------
// TOTAL LESSONS
// --------------------------------------------------

  int _getTotalLessons(
      Map<String, dynamic> page8,
      ) {
    final String text =
        page8['lessonsFinished']
            ?.toString() ??
            '';

    final match =
    RegExp(r'of\s+(\d+)')
        .firstMatch(text);

    if (match != null) {
      return int.tryParse(
        match.group(1)!,
      ) ??
          12;
    }

    return 12;
  }

// --------------------------------------------------
// INTEGER
// --------------------------------------------------

  int _toInt(
      dynamic value,
      int fallback,
      ) {
    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(
      value?.toString() ?? '',
    ) ??
        fallback;
  }
}
