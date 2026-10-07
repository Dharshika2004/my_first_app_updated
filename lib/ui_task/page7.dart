import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui_loader.dart';
import 'app_header.dart';

class Page7 extends StatefulWidget {
  final int lessonIndex;
  final List<Map<String, dynamic>> lessons;

  const Page7({
    super.key,
    required this.lessonIndex,
    this.lessons = const [],
  });

  // =========================================================
  // LESSON COMPLETION STORAGE
  // =========================================================

  static final Set<String> completedLessonIds = <String>{};

  static bool isLessonCompleted(String lessonId) {
    return completedLessonIds.contains(lessonId);
  }

  static void markLessonCompleted(String lessonId) {
    if (lessonId.isNotEmpty) {
      completedLessonIds.add(lessonId);
    }
  }

  @override
  State<Page7> createState() => _Page7State();
}

class _Page7State extends State<Page7> {
  static const Color blue = Color(0xFF0754A8);
  static const Color background = Color(0xFFF3F8FC);

  VideoPlayerController? _controller;
  Future<void>? _initializeVideoFuture;

  List<Map<String, dynamic>> _lessons = [];

  int selectedTab = 0;

  bool _lessonCompleted = false;

  // =========================================================
  // INIT
  // =========================================================

  @override
  void initState() {
    super.initState();

    if (widget.lessons.isNotEmpty) {
      _lessons = widget.lessons;
      _setCompletionStatus();
      _loadVideo();
    } else {
      _loadLessonsFromJson();
    }
  }

  // =========================================================
  // SET COMPLETION STATUS
  // =========================================================

  void _setCompletionStatus() {
    if (_lessons.isEmpty) {
      _lessonCompleted = false;
      return;
    }

    final int safeIndex = widget.lessonIndex.clamp(
      0,
      _lessons.length - 1,
    );

    final Map<String, dynamic> lesson = _lessons[safeIndex];

    final String lessonId =
        lesson['id']?.toString() ?? '';

    _lessonCompleted =
        lessonId.isNotEmpty &&
            Page7.isLessonCompleted(lessonId);
  }

  // =========================================================
  // LOAD LESSONS
  // =========================================================

  Future<void> _loadLessonsFromJson() async {
    try {
      final data = await loadUiData();

      final dynamic page7Data = data['page7'];

      if (page7Data is Map) {
        final dynamic lessonsData = page7Data['lessons'];

        if (lessonsData is List) {
          _lessons = lessonsData
              .map(
                (item) => Map<String, dynamic>.from(
              item as Map,
            ),
          )
              .toList();
        }
      }

      if (!mounted) return;

      _setCompletionStatus();

      setState(() {});

      _loadVideo();
    } catch (e) {
      debugPrint(
        'Page7 JSON loading error: $e',
      );
    }
  }

  // =========================================================
  // LOAD VIDEO
  // =========================================================

  void _loadVideo() {
    if (_lessons.isEmpty) {
      return;
    }

    final int safeIndex = widget.lessonIndex.clamp(
      0,
      _lessons.length - 1,
    );

    final Map<String, dynamic> lesson =
    _lessons[safeIndex];

    final String videoUrl =
        lesson['videoUrl']?.toString() ??
            'https://thsolutions.in/Fitness.mp4';

    _controller?.removeListener(_videoListener);
    _controller?.dispose();

    _controller = VideoPlayerController.networkUrl(
      Uri.parse(videoUrl),
    );

    _controller!.addListener(_videoListener);

    _initializeVideoFuture =
        _controller!.initialize().then((_) {
          if (mounted) {
            setState(() {});
          }
        });
  }

  // =========================================================
  // VIDEO LISTENER
  // =========================================================

  void _videoListener() {
    final VideoPlayerController? controller =
        _controller;

    if (controller == null) return;

    if (!controller.value.isInitialized) {
      return;
    }

    if (_lessonCompleted) {
      return;
    }

    final Duration position =
        controller.value.position;

    final Duration duration =
        controller.value.duration;

    if (duration <= Duration.zero) {
      return;
    }

    // =======================================================
    // LESSON COMPLETE WHEN VIDEO REACHES END
    // This works for:
    // 1. Normal playback
    // 2. Dragging progress bar to the end
    // =======================================================

    final bool reachedEnd =
        position >=
            duration -
                const Duration(
                  milliseconds: 500,
                );

    if (reachedEnd) {
      _markCurrentLessonCompleted();
    }
  }

  // =========================================================
  // MARK CURRENT LESSON COMPLETED
  // =========================================================

  void _markCurrentLessonCompleted() {
    if (_lessonCompleted) {
      return;
    }

    if (_lessons.isEmpty) {
      return;
    }

    final int safeIndex = widget.lessonIndex.clamp(
      0,
      _lessons.length - 1,
    );

    final Map<String, dynamic> lesson =
    _lessons[safeIndex];

    final String lessonId =
        lesson['id']?.toString() ?? '';

    if (lessonId.isEmpty) {
      return;
    }

    Page7.markLessonCompleted(lessonId);

    if (!mounted) {
      return;
    }

    setState(() {
      _lessonCompleted = true;
    });
  }

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void dispose() {
    _controller?.removeListener(_videoListener);
    _controller?.dispose();

    super.dispose();
  }

  // =========================================================
  // POPPINS
  // =========================================================

  TextStyle _poppins({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = Colors.black,
    double height = 1.0,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  // =========================================================
  // HEADER
  // Existing Page 7 header design preserved
  // =========================================================

  Widget _header(BuildContext context) {
    return SizedBox(
      height: 70,
      width: double.infinity,
      child: Row(
        children: [
          // BACK BUTTON
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              Navigator.pop(context);
            },
            child: const SizedBox(
              width: 55,
              height: 60,
              child: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 27,
              ),
            ),
          ),

          const SizedBox(width: 2),

          // TITLE
          Expanded(
            child: Text(
              'Strength Masterclass',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _poppins(
                size: 19,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),

          // DYNAMIC NOTIFICATION
          const AppNotificationButton(
            color: Colors.white,
            iconSize: 29,
          ),

          const SizedBox(width: 15),
        ],
      ),
    );
  }

  // =========================================================
  // VIDEO
  // =========================================================

  Widget _videoSection() {
    return Container(
      width: double.infinity,
      height: 230,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: FutureBuilder<void>(
        future: _initializeVideoFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Video could not be loaded',
                style: _poppins(
                  size: 13,
                  color: Colors.white,
                ),
              ),
            );
          }

          if (_controller == null ||
              !_controller!.value.isInitialized) {
            return Center(
              child: Text(
                'Video not available',
                style: _poppins(
                  size: 13,
                  color: Colors.white,
                ),
              ),
            );
          }

          return Stack(
            fit: StackFit.expand,
            children: [
              // VIDEO
              FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width:
                  _controller!.value.size.width,
                  height:
                  _controller!.value.size.height,
                  child: VideoPlayer(
                    _controller!,
                  ),
                ),
              ),

              // CENTER PLAY
              Center(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      if (_controller!.value.isPlaying) {
                        _controller!.pause();
                      } else {
                        _controller!.play();
                      }
                    });
                  },
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color:
                      Colors.white.withOpacity(0.78),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _controller!.value.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                      color: blue,
                      size: 38,
                    ),
                  ),
                ),
              ),

              // =================================================
              // PROGRESS BAR
              // DRAGGING ENABLED
              // =================================================

              Positioned(
                left: 13,
                right: 13,
                bottom: 34,
                child: VideoProgressIndicator(
                  _controller!,
                  allowScrubbing: true,
                  padding: const EdgeInsets.symmetric(
                    vertical: 3,
                  ),
                  colors: const VideoProgressColors(
                    playedColor: Color(0xFF13D4D8),
                    bufferedColor: Colors.white54,
                    backgroundColor: Colors.white24,
                  ),
                ),
              ),

              // CURRENT TIME
              Positioned(
                left: 14,
                bottom: 8,
                child:
                ValueListenableBuilder<
                    VideoPlayerValue
                >(
                  valueListenable: _controller!,
                  builder: (
                      context,
                      value,
                      child,
                      ) {
                    return Text(
                      _formatDuration(
                        value.position,
                      ),
                      style: _poppins(
                        size: 11,
                        color: Colors.white,
                      ),
                    );
                  },
                ),
              ),

              // TOTAL TIME
              Positioned(
                right: 14,
                bottom: 8,
                child:
                ValueListenableBuilder<
                    VideoPlayerValue
                >(
                  valueListenable: _controller!,
                  builder: (
                      context,
                      value,
                      child,
                      ) {
                    return Text(
                      _formatDuration(
                        value.duration,
                      ),
                      style: _poppins(
                        size: 11,
                        color: Colors.white,
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // VIDEO TIME
  // =========================================================

  String _formatDuration(Duration duration) {
    final int minutes = duration.inMinutes;
    final int seconds =
        duration.inSeconds % 60;

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  // =========================================================
  // TAB
  // =========================================================

  Widget _tab(
      String title,
      int index,
      ) {
    final bool selected =
        selectedTab == index;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        height: 43,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: selected
                  ? blue
                  : const Color(0xFFD8D8D8),
              width: selected ? 2.5 : 1,
            ),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: _poppins(
            size: 15,
            weight: selected
                ? FontWeight.w600
                : FontWeight.w400,
            color: selected
                ? Colors.black
                : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }

  // =========================================================
  // OVERVIEW
  // =========================================================

  Widget _overview(
      String description,
      ) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          'Lesson Description',
          style: _poppins(
            size: 16,
            weight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          description,
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
          style: _poppins(
            size: 14,
            weight: FontWeight.w400,
            color: Colors.grey.shade600,
            height: 1.55,
          ),
        ),
      ],
    );
  }

  // =========================================================
  // RESOURCES
  // =========================================================

  Widget _resources(
      Map<String, dynamic> lesson,
      ) {
    final dynamic resources =
    lesson['resources'];

    if (resources is List &&
        resources.isNotEmpty) {
      return Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            'Resources',
            style: _poppins(
              size: 16,
              weight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 10),

          ...resources.take(3).map(
                (resource) {
              String title;

              if (resource is Map) {
                title =
                    resource['title']
                        ?.toString() ??
                        'Resource';
              } else {
                title = resource.toString();
              }

              return Container(
                height: 42,
                margin:
                const EdgeInsets.only(
                  bottom: 8,
                ),
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.description_outlined,
                      color: blue,
                      size: 20,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: _poppins(
                          size: 13,
                          weight:
                          FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      );
    }

    return Text(
      'No resources available for this lesson.',
      style: _poppins(
        size: 14,
        color: Colors.grey.shade600,
      ),
    );
  }

  // =========================================================
  // NOTES
  // =========================================================

  Widget _notes(
      Map<String, dynamic> lesson,
      ) {
    final String notes =
        lesson['notes']?.toString() ??
            'No notes available for this lesson.';

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          'Notes',
          style: _poppins(
            size: 16,
            weight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 10),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
            BorderRadius.circular(12),
          ),
          child: Text(
            notes,
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
            style: _poppins(
              size: 14,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================
  // NAVIGATION BUTTONS
  // =========================================================

  Widget _navigationButtons(
      BuildContext context,
      int safeIndex,
      ) {
    final bool hasPrevious =
        safeIndex > 0;

    final bool hasNext =
        safeIndex < _lessons.length - 1;

    // =======================================================
    // IMPORTANT:
    // NEXT IS ALLOWED ONLY AFTER CURRENT LESSON COMPLETION
    // =======================================================

    final bool canGoNext =
        hasNext && _lessonCompleted;

    return Row(
      children: [
        // =====================================================
        // PREVIOUS LESSON
        // =====================================================

        Expanded(
          child: SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: hasPrevious
                  ? () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        Page7(
                          lessonIndex:
                          safeIndex - 1,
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
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(25),
                ),
              ),
              child: Text(
                'Previous Lesson',
                style: _poppins(
                  size: 14,
                  weight:
                  FontWeight.w600,
                  color: hasPrevious
                      ? blue
                      : Colors.grey,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        // =====================================================
        // NEXT LESSON
        // =====================================================

        Expanded(
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: canGoNext
                  ? () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        Page7(
                          lessonIndex:
                          safeIndex + 1,
                          lessons: _lessons,
                        ),
                  ),
                );
              }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                disabledBackgroundColor:
                Colors.grey.shade400,
                elevation: 0,
                padding: EdgeInsets.zero,
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(25),
                ),
              ),
              child: Text(
                'Next Lesson',
                style: _poppins(
                  size: 14,
                  weight:
                  FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================
  // MAIN FIXED CONTENT
  // =========================================================

  Widget _fixedContent(
      BuildContext context,
      int safeIndex,
      Map<String, dynamic> lesson,
      ) {
    final String lessonTitle =
        lesson['title']?.toString() ??
            'Lesson';

    final String description =
        lesson['description']?.toString() ??
            '';

    final int lessonNumber =
        safeIndex + 1;

    return Container(
      width: 390,
      height: 760,
      decoration: const BoxDecoration(
        color: background,
        borderRadius:
        BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
        17,
        26,
        17,
        18,
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          // VIDEO
          _videoSection(),

          const SizedBox(height: 18),

          // LESSON NUMBER
          Text(
            'LESSON $lessonNumber OF ${_lessons.length}',
            style: _poppins(
              size: 12,
              weight: FontWeight.w600,
              color: Colors.grey.shade600,
              height: 1,
            ),
          ),

          const SizedBox(height: 8),

          // TITLE
          Text(
            lessonTitle,
            maxLines: 1,
            overflow:
            TextOverflow.ellipsis,
            style: _poppins(
              size: 23,
              weight: FontWeight.w700,
              color: blue,
              height: 1.15,
            ),
          ),

          const SizedBox(height: 19),

          // TABS
          Row(
            children: [
              Expanded(
                child: _tab(
                  'Overview',
                  0,
                ),
              ),
              Expanded(
                child: _tab(
                  'Resources',
                  1,
                ),
              ),
              Expanded(
                child: _tab(
                  'Notes',
                  2,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // TAB CONTENT
          Expanded(
            child: ClipRect(
              child: selectedTab == 0
                  ? _overview(
                description,
              )
                  : selectedTab == 1
                  ? _resources(
                lesson,
              )
                  : _notes(
                lesson,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // BUTTONS
          _navigationButtons(
            context,
            safeIndex,
          ),
        ],
      ),
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    if (_lessons.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Center(
            child: Text(
              'No lessons found',
              style: _poppins(
                size: 17,
                color: Colors.white,
              ),
            ),
          ),
        ),
      );
    }

    final int safeIndex =
    widget.lessonIndex.clamp(
      0,
      _lessons.length - 1,
    );

    final Map<String, dynamic> lesson =
    _lessons[safeIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // =================================================
            // EXISTING PAGE 7 HEADER
            // =================================================

            _header(context),

            // =================================================
            // NO SCROLL
            // =================================================

            Expanded(
              child: Center(
                child: FittedBox(
                  fit: BoxFit.contain,
                  alignment:
                  Alignment.topCenter,
                  child: _fixedContent(
                    context,
                    safeIndex,
                    lesson,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}