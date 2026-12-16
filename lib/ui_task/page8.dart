
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ui_loader.dart';
import 'page7.dart';
import 'page9.dart';
import 'page10.dart';
import 'app_header.dart';
import 'final_exam_intro.dart';

class Page8 extends StatefulWidget {
  const Page8({super.key});

  static final Set<int> completedQuizModules = <int>{};
  static const String _quizStorageKey = 'completed_quiz_modules';

  static Future<void> loadCompletedQuizzes() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_quizStorageKey) ?? [];

    completedQuizModules
      ..clear()
      ..addAll(
        saved.map((value) => int.tryParse(value)).whereType<int>(),
      );
  }

  static Future<void> markQuizCompleted(int moduleNumber) async {
    completedQuizModules.add(moduleNumber);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _quizStorageKey,
      completedQuizModules.map((id) => id.toString()).toList(),
    );
  }

  @override
  State<Page8> createState() => _Page8State();
}

class _Page8State extends State<Page8> {
  static const Color blue = Color(0xFF0B4F9C);
  static const Color lightBlue = Color(0xFFF3F8FB);
  static const Color green = Color(0xFF36B98B);
  static const Color lockedGrey = Color(0xFFB8BDC2);
  static const Color darkText = Color(0xFF17191C);
  static const Color greyText = Color(0xFF70757A);

  int expandedModule = 1;

  List<Map<String, dynamic>> moduleData = [];
  List<Map<String, dynamic>> allLessons = [];

  Set<String> get completedLessons => Page7.completedLessonIds;

  Future<Map<String, dynamic>>? _pageLoadFuture;

  @override
  void initState() {
    super.initState();
    _pageLoadFuture = _loadPageData();
  }

  Future<Map<String, dynamic>> _loadPageData() async {
    await Page7.loadCompletedLessons();
    await Page8.loadCompletedQuizzes();
    return loadUiData();
  }

  Future<void> _refreshProgress() async {
    await Page7.loadCompletedLessons();
    await Page8.loadCompletedQuizzes();

    if (mounted) setState(() {});
  }

  int _toInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  String _cleanModuleTitle(String title, int moduleId) {
    final prefix = 'Module $moduleId: ';

    if (title.startsWith(prefix)) {
      return title.substring(prefix.length);
    }

    return title;
  }

  bool _areAllModuleLessonsCompleted(List<dynamic> lessons) {
    if (lessons.isEmpty) return false;

    return lessons.every((lesson) {
      if (lesson is! Map) return false;

      final id = lesson['id']?.toString() ?? '';

      return id.isNotEmpty && completedLessons.contains(id);
    });
  }

  bool _isModuleUnlocked(int moduleId) {
    if (moduleData.isEmpty) return false;

    for (final module in moduleData) {
      final currentId = _toInt(module['id']);

      if (currentId == moduleId) {
        return true;
      }

      final lessons = module['lessons'] is List
          ? List<dynamic>.from(module['lessons'])
          : <dynamic>[];

      final lessonsCompleted =
      _areAllModuleLessonsCompleted(lessons);

      final quizCompleted =
      Page8.completedQuizModules.contains(currentId);

      if (!lessonsCompleted || !quizCompleted) {
        return false;
      }
    }

    return false;
  }

  bool _arePreviousLessonsCompleted(
      int moduleId,
      int lessonIndex,
      ) {
    final moduleIndex = moduleData.indexWhere(
          (module) => _toInt(module['id']) == moduleId,
    );

    if (moduleIndex == -1) return false;

    final lessons = moduleData[moduleIndex]['lessons'];

    if (lessons is! List) return false;

    if (lessonIndex < 0 || lessonIndex >= lessons.length) {
      return false;
    }

    for (int i = 0; i < lessonIndex; i++) {
      final lesson = lessons[i];

      if (lesson is! Map) return false;

      final id = lesson['id']?.toString() ?? '';

      if (!completedLessons.contains(id)) {
        return false;
      }
    }

    return true;
  }

  int _getGlobalLessonIndex(int moduleId, int lessonIndex) {
    int globalIndex = 0;

    for (final module in moduleData) {
      final currentId = _toInt(module['id']);

      if (currentId == moduleId) {
        return globalIndex + lessonIndex;
      }

      final lessons = module['lessons'];

      if (lessons is List) {
        globalIndex += lessons.length;
      }
    }

    return globalIndex;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: _pageLoadFuture ??= _loadPageData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(color: blue),
            ),
          );
        }

        if (snapshot.hasError) {
          return _errorScreen('Error: ${snapshot.error}');
        }

        final data = snapshot.data ?? {};
        final rawPage8 = data['page8'];

        if (rawPage8 is! Map) {
          return _errorScreen('Page 8 data not found');
        }

        final page8 = Map<String, dynamic>.from(rawPage8);
        final title = page8['title']?.toString() ?? 'Course Syllabus';

        final modules = page8['modules'] is List
            ? List<dynamic>.from(page8['modules'])
            : <dynamic>[];

        moduleData = modules
            .whereType<Map>()
            .map((item) => Map<String, dynamic>.from(item))
            .toList();

        allLessons = [];

        for (final module in moduleData) {
          final lessons = module['lessons'];

          if (lessons is List) {
            for (final lesson in lessons) {
              if (lesson is Map) {
                allLessons.add(
                  Map<String, dynamic>.from(lesson),
                );
              }
            }
          }
        }

        final totalLessons = allLessons.length;

        final completedCount = allLessons.where((lesson) {
          final id = lesson['id']?.toString() ?? '';
          return completedLessons.contains(id);
        }).length;

        final progress = totalLessons == 0
            ? 0
            : ((completedCount / totalLessons) * 100).round();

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
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                    child: Column(
                      children: [
                        _buildProgressCard(
                          progress: progress,
                          completed: completedCount,
                          total: totalLessons,
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: ListView.builder(
                            itemCount: moduleData.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 10,
                                ),
                                child: _buildModule(moduleData[index]),
                              );
                            },
                          ),
                        ),
                      ],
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

  Widget _buildHeader(String title) {
    return Container(
      height: 72,
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.pop(context),
            child: const SizedBox(
              width: 28,
              height: 50,
              child: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const AppNotificationButton(
            color: Colors.white,
            iconSize: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard({
    required int progress,
    required int completed,
    required int total,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Course Progress',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: darkText,
                  ),
                ),
              ),
              Text(
                '$progress% Complete',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress / 100,
              minHeight: 12,
              backgroundColor: const Color(0xFFE9EEF2),
              valueColor:
              const AlwaysStoppedAnimation<Color>(blue),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '$completed of $total lessons finished',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: greyText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModule(Map<String, dynamic> module) {
    final moduleId = _toInt(module['id']);
    final rawTitle = module['title']?.toString() ?? '';
    final title = _cleanModuleTitle(rawTitle, moduleId);

    final lessons = module['lessons'] is List
        ? List<dynamic>.from(module['lessons'])
        : <dynamic>[];

    final expanded = expandedModule == moduleId;

    final moduleCompleted =
    _areAllModuleLessonsCompleted(lessons);

    final moduleUnlocked = _isModuleUnlocked(moduleId);

    return Container(
      decoration: BoxDecoration(
        color: moduleUnlocked
            ? Colors.white
            : const Color(0xFFF7F8F9),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: expanded ? blue : const Color(0xFFE0E4E7),
          width: expanded ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              if (!moduleUnlocked) {
                _showModuleLocked(moduleId);
                return;
              }

              setState(() {
                expandedModule = expanded ? 0 : moduleId;
              });
            },
            child: SizedBox(
              height: 68,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    Icon(
                      moduleCompleted
                          ? Icons.check_circle_outline
                          : moduleUnlocked
                          ? Icons.menu_book_outlined
                          : Icons.lock_outline,
                      color: moduleCompleted
                          ? green
                          : moduleUnlocked
                          ? blue
                          : lockedGrey,
                      size: 27,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Module $moduleId: $title',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          color: moduleUnlocked
                              ? darkText
                              : lockedGrey,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(
                      expanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: moduleUnlocked ? blue : lockedGrey,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (expanded && moduleUnlocked) ...[
            const Divider(height: 1),
            ...List.generate(lessons.length, (index) {
              final rawLesson = lessons[index];

              if (rawLesson is! Map) {
                return const SizedBox();
              }

              return _buildLessonRow(
                Map<String, dynamic>.from(rawLesson),
                moduleId,
                index,
              );
            }),
            _buildQuizRow(
              module['quiz'] is Map
                  ? Map<String, dynamic>.from(module['quiz'])
                  : {
                'title': moduleId == 4
                    ? 'Final Quiz'
                    : 'Module $moduleId Assessment Quiz',
                'questions': moduleId == 4 ? 30 : 10,
              },
              moduleId,
              moduleCompleted,
            ),
          ],
        ],
      ),
    );
  }

  void _showModuleLocked(int moduleId) {
    final currentIndex = moduleData.indexWhere(
          (module) => _toInt(module['id']) == moduleId,
    );

    if (currentIndex <= 0) return;

    final previousModule = moduleData[currentIndex - 1];

    final previousLessons = previousModule['lessons'] is List
        ? List<dynamic>.from(previousModule['lessons'])
        : <dynamic>[];

    final completed = previousLessons.where((lesson) {
      if (lesson is! Map) return false;

      final id = lesson['id']?.toString() ?? '';
      return completedLessons.contains(id);
    }).length;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return Page9(
          moduleNumber: moduleId,
          completed: completed,
          total: previousLessons.length,
        );
      },
    );
  }

  Widget _buildLessonRow(
      Map<String, dynamic> lesson,
      int moduleId,
      int lessonIndex,
      ) {
    final lessonId = lesson['id']?.toString() ?? '';
    final title = lesson['title']?.toString() ?? '';
    final time = lesson['time']?.toString() ?? '';

    final completed = completedLessons.contains(lessonId);

    final lessonUnlocked =
        _isModuleUnlocked(moduleId) &&
            _arePreviousLessonsCompleted(moduleId, lessonIndex);

    return InkWell(
      onTap: lessonUnlocked
          ? () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Page7(
              lessonIndex: _getGlobalLessonIndex(
                moduleId,
                lessonIndex,
              ),
              lessons: allLessons,
            ),
          ),
        ).then((_) async {
          await _refreshProgress();
        });
      }
          : null,
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Icon(
              completed
                  ? Icons.check_circle
                  : lessonUnlocked
                  ? Icons.play_circle_outline
                  : Icons.lock_outline,
              color: completed
                  ? green
                  : lessonUnlocked
                  ? blue
                  : lockedGrey,
              size: 23,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '$lessonId: $title',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: lessonUnlocked ? darkText : lockedGrey,
                ),
              ),
            ),
            Text(
              time,
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: greyText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizRow(
      Map<String, dynamic> quiz,
      int moduleId,
      bool moduleCompleted,
      ) {
    final title = quiz['title']?.toString() ??
        (moduleId == 4
            ? 'Final Quiz'
            : 'Module $moduleId Assessment Quiz');

    final questions =
        '${quiz['questions'] ?? (moduleId == 4 ? 30 : 10)} Qs';

    final quizCompleted =
    Page8.completedQuizModules.contains(moduleId);

    // Quiz unlocks only after every lesson in this module is complete.
    final quizUnlocked = moduleCompleted;

    return InkWell(
      onTap: quizUnlocked
          ? () async {
        if (moduleId == 4) {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const FinalExamIntroScreen(),
            ),
          );

          if (mounted) setState(() {});
          return;
        }

        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Page10(
              moduleNumber: moduleId,
            ),
          ),
        );

        if (!mounted) return;

        if (result == true) {
          await Page8.markQuizCompleted(moduleId);
        }

        if (mounted) setState(() {});
      }
          : null,
      child: Container(
        height: 48,
        margin: const EdgeInsets.fromLTRB(20, 4, 20, 10),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Row(
          children: [
            Icon(
              quizCompleted
                  ? Icons.check_circle
                  : quizUnlocked
                  ? Icons.quiz_outlined
                  : Icons.lock_outline,
              color: quizCompleted
                  ? green
                  : quizUnlocked
                  ? blue
                  : lockedGrey,
              size: 23,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  color: quizUnlocked ? darkText : lockedGrey,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              questions,
              style: GoogleFonts.poppins(
                color: quizUnlocked ? blue : lockedGrey,
                fontSize: 11.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
