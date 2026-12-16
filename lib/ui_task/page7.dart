
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ui_loader.dart';
import 'app_header.dart';

class Page7 extends StatefulWidget {
  final int lessonIndex;
  final List<dynamic> lessons;

  const Page7({
    super.key,
    required this.lessonIndex,
    required this.lessons,
  });

  static final Set<String> completedLessonIds = <String>{};
  static const String _lessonStorageKey = 'completed_lesson_ids';

  static Future<void> loadCompletedLessons() async {
    final prefs = await SharedPreferences.getInstance();
    final savedIds = prefs.getStringList(_lessonStorageKey) ?? [];

    completedLessonIds
      ..clear()
      ..addAll(savedIds);
  }

  static bool isLessonCompleted(String lessonId) {
    return completedLessonIds.contains(lessonId);
  }

  static Future<void> markLessonCompleted(String lessonId) async {
    if (lessonId.isEmpty) return;

    completedLessonIds.add(lessonId);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _lessonStorageKey,
      completedLessonIds.toList(),
    );
  }

  @override
  State<Page7> createState() => _Page7State();
}

class _Page7State extends State<Page7> {
  final Color blue = const Color(0xFF0B4F9C);
  final Color lightBlue = const Color(0xFFF3F8FB);
  final Color darkText = const Color(0xFF17191C);
  final Color greyText = const Color(0xFF70757A);
  final Color green = const Color(0xFF36B98B);

  VideoPlayerController? _videoController;
  List<dynamic> _lessons = [];

  int _selectedTab = 0;

  bool _isLoading = true;
  bool _lessonCompleted = false;
  bool _completionSaving = false;

  String _lessonId = '';
  String _lessonTitle = '';
  String _lessonDescription = '';
  String _videoUrl = '';

  @override
  void initState() {
    super.initState();
    _initializePage();
  }

  Future<void> _initializePage() async {
    await Page7.loadCompletedLessons();

    if (!mounted) return;

    if (widget.lessons.isNotEmpty) {
      _lessons = widget.lessons;
    } else {
      final data = await loadUiData();
      final pageData = data['page7'];

      if (pageData is Map && pageData['lessons'] is List) {
        _lessons = pageData['lessons'];
      }
    }

    if (_lessons.isEmpty) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    final int safeIndex =
    widget.lessonIndex.clamp(0, _lessons.length - 1);

    final lesson = _lessons[safeIndex];

    if (lesson is! Map) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    _lessonId = lesson['id']?.toString() ?? '';
    _lessonTitle = lesson['title']?.toString() ?? 'Lesson';
    _lessonDescription = lesson['description']?.toString() ?? '';
    _videoUrl = lesson['videoUrl']?.toString() ?? '';

    _lessonCompleted = Page7.isLessonCompleted(_lessonId);

    await _initializeVideo();

    if (!mounted) return;

    setState(() => _isLoading = false);
  }

  Future<void> _initializeVideo() async {
    if (_videoUrl.isEmpty) return;

    try {
      _videoController = VideoPlayerController.networkUrl(
        Uri.parse(_videoUrl),
      );

      await _videoController!.initialize();
      _videoController!.addListener(_videoListener);

      if (mounted) setState(() {});
    } catch (e) {
      debugPrint('Video initialization error: $e');
    }
  }

  void _videoListener() {
    final controller = _videoController;

    if (controller == null || !controller.value.isInitialized) {
      return;
    }

    // Complete only when actual playback reaches the end.
    if (controller.value.isCompleted && !_lessonCompleted) {
      _completeLesson();
    }

    if (mounted) setState(() {});
  }

  Future<void> _completeLesson() async {
    if (_lessonCompleted ||
        _completionSaving ||
        _lessonId.isEmpty) {
      return;
    }

    _completionSaving = true;

    try {
      await Page7.markLessonCompleted(_lessonId);

      if (!mounted) return;

      setState(() {
        _lessonCompleted = true;
      });
    } finally {
      _completionSaving = false;
    }
  }

  TextStyle _poppins({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color ?? darkText,
    );
  }

  Widget _buildHeader() {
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
              'Strength Masterclass',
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

  Widget _videoSection() {
    final controller = _videoController;

    return Container(
      width: double.infinity,
      height: 230,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: controller != null && controller.value.isInitialized
          ? Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: controller.value.aspectRatio,
            child: VideoPlayer(controller),
          ),
          IconButton(
            iconSize: 55,
            color: Colors.white,
            onPressed: () {
              setState(() {
                if (controller.value.isPlaying) {
                  controller.pause();
                } else {
                  controller.play();
                }
              });
            },
            icon: Icon(
              controller.value.isPlaying
                  ? Icons.pause_circle_filled
                  : Icons.play_circle_fill,
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 10,
            child: Column(
              children: [
                VideoProgressIndicator(
                  controller,
                  allowScrubbing: true,
                  colors: VideoProgressColors(
                    playedColor: blue,
                    bufferedColor: Colors.white54,
                    backgroundColor: Colors.white30,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatDuration(
                        controller.value.position,
                      ),
                      style: _poppins(
                        size: 10,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      _formatDuration(
                        controller.value.duration,
                      ),
                      style: _poppins(
                        size: 10,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      )
          : const Center(
        child: CircularProgressIndicator(
          color: Colors.white,
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int value) =>
        value.toString().padLeft(2, '0');

    final minutes = twoDigits(
      duration.inMinutes.remainder(60),
    );

    final seconds = twoDigits(
      duration.inSeconds.remainder(60),
    );

    if (duration.inHours > 0) {
      return '${twoDigits(duration.inHours)}:$minutes:$seconds';
    }

    return '$minutes:$seconds';
  }

  Widget _tab(String title, int index) {
    final selected = _selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? blue : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: _poppins(
              size: 13,
              weight: selected
                  ? FontWeight.w600
                  : FontWeight.w400,
              color: selected ? blue : greyText,
            ),
          ),
        ),
      ),
    );
  }

  Widget _overview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _lessonTitle,
          style: _poppins(
            size: 17,
            weight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          _lessonDescription.isNotEmpty
              ? _lessonDescription
              : 'Continue learning this lesson and complete the video.',
          style: _poppins(size: 13, color: greyText),
        ),
        const SizedBox(height: 15),
        if (_lessonCompleted)
          Row(
            children: [
              Icon(
                Icons.check_circle,
                color: green,
                size: 18,
              ),
              const SizedBox(width: 7),
              Text(
                'Lesson Completed',
                style: _poppins(
                  size: 12,
                  weight: FontWeight.w600,
                  color: green,
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _resources() {
    return Text(
      'Learning resources will be available here.',
      style: _poppins(size: 13, color: greyText),
    );
  }

  Widget _notes() {
    return Text(
      'Your lesson notes will appear here.',
      style: _poppins(size: 13, color: greyText),
    );
  }

  bool _isLastLessonOfModule(int index) {
    if (index < 0 || index >= _lessons.length) {
      return false;
    }

    if (index == _lessons.length - 1) {
      return true;
    }

    final current = _lessons[index];
    final next = _lessons[index + 1];

    if (current is! Map || next is! Map) return false;

    final currentId = current['id']?.toString() ?? '';
    final nextId = next['id']?.toString() ?? '';

    final currentModule = currentId.split('.').first;
    final nextModule = nextId.split('.').first;

    return currentModule != nextModule;
  }

  Widget _navigationButtons(int safeIndex) {
    final bool hasPrevious = safeIndex > 0;
    final bool lastLesson = _isLastLessonOfModule(safeIndex);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 48,
              child: OutlinedButton(
                onPressed: hasPrevious
                    ? () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Page7(
                        lessonIndex: safeIndex - 1,
                        lessons: _lessons,
                      ),
                    ),
                  );
                }
                    : null,
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  side: BorderSide(
                    color: hasPrevious
                        ? blue
                        : Colors.grey.shade400,
                    width: 1.8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text(
                  'Previous Lesson',
                  style: _poppins(
                    size: 13,
                    weight: FontWeight.w600,
                    color: hasPrevious ? blue : Colors.grey,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _lessonCompleted
                    ? () {
                  if (lastLesson) {
                    Navigator.pop(context);
                  } else {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Page7(
                          lessonIndex: safeIndex + 1,
                          lessons: _lessons,
                        ),
                      ),
                    );
                  }
                }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade400,
                  elevation: 0,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text(
                  lastLesson ? 'Complete Module' : 'Next Lesson',
                  style: _poppins(
                    size: 13,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _lessonContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _videoSection(),
          const SizedBox(height: 18),
          Row(
            children: [
              _tab('Overview', 0),
              _tab('Resources', 1),
              _tab('Notes', 2),
            ],
          ),
          const SizedBox(height: 18),
          if (_selectedTab == 0) _overview(),
          if (_selectedTab == 1) _resources(),
          if (_selectedTab == 2) _notes(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: lightBlue,
        body: Column(
          children: [
            _buildHeader(),
            const Expanded(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ],
        ),
      );
    }

    if (_lessons.isEmpty) {
      return Scaffold(
        backgroundColor: lightBlue,
        body: Column(
          children: [
            _buildHeader(),
            const Expanded(
              child: Center(
                child: Text('No lessons available'),
              ),
            ),
          ],
        ),
      );
    }

    final int safeIndex =
    widget.lessonIndex.clamp(0, _lessons.length - 1);

    return Scaffold(
      backgroundColor: lightBlue,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Container(
                color: Colors.white,
                child: _lessonContent(),
              ),
            ),
            _navigationButtons(safeIndex),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _videoController?.removeListener(_videoListener);
    _videoController?.dispose();
    super.dispose();
  }
}
