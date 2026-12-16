
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'write_review_page.dart';

import '../services/json_service.dart';

class Page3CourseDetails extends StatefulWidget {
  final String courseId;

  const Page3CourseDetails({
    super.key,
    required this.courseId,
  });

  @override
  State<Page3CourseDetails> createState() =>
      _Page3CourseDetailsState();
}

class _Page3CourseDetailsState
    extends State<Page3CourseDetails> {
  static const Color navy = Color(0xFF004097);
  static const Color background = Color(0xFFF4F8FB);
  static const Color headingColor = Color(0xFF18181B);
  static const Color bodyColor = Color(0xFF52525B);
  static const Color mutedColor = Color(0xFF71717A);
  static const Color borderColor = Color(0xFFD4D4D8);
  static const Color starColor = Color(0xFFFFB800);

  static const String fallbackVideoUrl =
      'https://thsolutions.in/Fitness.mp4';

  late Future<dynamic> _courseFuture;

  VideoPlayerController? _videoController;

  String? _loadedVideoUrl;
  String? _videoError;

  bool _isVideoLoading = false;
  bool _isModuleOneExpanded = true;

  int selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _courseFuture = JsonService.loadPage3();
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  Map<String, dynamic> _getCourse(dynamic data) {
    if (data is! Map) return {};

    final Map<String, dynamic> json =
    Map<String, dynamic>.from(data);

    final dynamic courses = json['courses'];

    if (courses is List) {
      for (final item in courses) {
        if (item is Map) {
          final course = Map<String, dynamic>.from(item);

          if (course['id'].toString() == widget.courseId) {
            return course;
          }
        }
      }

      if (courses.isNotEmpty && courses.first is Map) {
        return Map<String, dynamic>.from(courses.first);
      }
    }

    final dynamic course = json['course'];

    if (course is Map) {
      return Map<String, dynamic>.from(course);
    }

    return json;
  }

  String _getDescription(Map<String, dynamic> course) {
    return course['description']?.toString() ??
        'Learn the science of strength: anatomy, energy systems and safe, effective training methods.';
  }

  String _getVideoUrl(Map<String, dynamic> course) {
    final value = course['videoUrl']?.toString().trim();

    if (value != null &&
        value.isNotEmpty &&
        value != 'null') {
      return value;
    }

    return fallbackVideoUrl;
  }

  Future<void> _initializeVideo(String url) async {
    if (url.isEmpty || url == _loadedVideoUrl) return;

    _loadedVideoUrl = url;

    final oldController = _videoController;
    _videoController = null;

    await oldController?.dispose();

    if (!mounted) return;

    setState(() {
      _isVideoLoading = true;
      _videoError = null;
    });

    try {
      final controller = VideoPlayerController.networkUrl(
        Uri.parse(url),
      );

      _videoController = controller;

      await controller.initialize();

      if (!mounted || _videoController != controller) {
        return;
      }

      await controller.setLooping(false);

      if (!mounted || _videoController != controller) {
        return;
      }

      setState(() {
        _isVideoLoading = false;
        _videoError = null;
      });
    } catch (error) {
      debugPrint('VIDEO INITIALIZATION ERROR: $error');

      if (!mounted) return;

      setState(() {
        _isVideoLoading = false;
        _videoError = error.toString();
      });
    }
  }

  Future<void> _toggleVideo() async {
    final controller = _videoController;

    if (controller == null ||
        !controller.value.isInitialized) {
      return;
    }

    try {
      if (controller.value.isPlaying) {
        await controller.pause();
      } else {
        await controller.play();
      }

      if (mounted) {
        setState(() {});
      }
    } catch (error) {
      debugPrint('VIDEO PLAY ERROR: $error');

      if (mounted) {
        setState(() {
          _videoError = error.toString();
        });
      }
    }
  }

  void _retryVideo() {
    final url = _loadedVideoUrl ?? fallbackVideoUrl;
    _loadedVideoUrl = null;
    _initializeVideo(url);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        top: true,
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: FutureBuilder<dynamic>(
                future: _courseFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: navy,
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Unable to load course details.\n${snapshot.error}',
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  if (!snapshot.hasData) {
                    return const Center(
                      child: Text(
                        'No course details available',
                      ),
                    );
                  }

                  final course = _getCourse(snapshot.data);

                  if (course.isEmpty) {
                    return const Center(
                      child: Text('Course not found'),
                    );
                  }

                  final videoUrl = _getVideoUrl(course);

                  if (_loadedVideoUrl != videoUrl) {
                    _initializeVideo(videoUrl);
                  }

                  return _buildCourseContent(course);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // APP HEADER

  Widget _buildHeader() {
    return Container(
      height: 72,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const SizedBox(
                width: 108,
                child: Text(
                  'Back to Browse',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const Icon(
            Icons.notifications_none,
            color: Colors.white,
            size: 24,
          ),
        ],
      ),
    );
  }

  // COURSE CONTENT

  Widget _buildCourseContent(Map<String, dynamic> course) {
    if (selectedTab == 1) {
      return _buildCurriculumScreen();
    }

    if (selectedTab == 2) {
      return _buildReviewsScreen();
    }

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildVideoPreview(),
            const SizedBox(height: 20),
            _buildCourseInfo(course),
            const SizedBox(height: 18),
            _buildPriceRow(course),
            const SizedBox(height: 16),
            _buildActionButtons(),
            const SizedBox(height: 24),
            _buildTabs(),
            const SizedBox(height: 20),
            _buildOverview(course),
          ],
        ),
      ),
    );
  }

  // VIDEO PREVIEW

  Widget _buildVideoPreview() {
    final controller = _videoController;

    return Container(
      width: double.infinity,
      height: 200,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
      ),
      child: _isVideoLoading
          ? const Center(
        child: CircularProgressIndicator(
          color: Colors.white,
        ),
      )
          : _videoError != null
          ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.white,
              size: 36,
            ),
            const SizedBox(height: 8),
            const Text(
              'Video could not be loaded',
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Poppins',
                fontSize: 12,
              ),
            ),
            TextButton(
              onPressed: _retryVideo,
              child: const Text(
                'Retry',
                style: TextStyle(
                  color: Color(0xFF67E9E9),
                ),
              ),
            ),
          ],
        ),
      )
          : controller != null &&
          controller.value.isInitialized
          ? GestureDetector(
        onTap: _toggleVideo,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: controller.value.size.width,
                  height: controller.value.size.height,
                  child: VideoPlayer(controller),
                ),
              ),
            ),
            if (!controller.value.isPlaying)
              Container(
                height: 52,
                width: 52,
                decoration: const BoxDecoration(
                  color: navy,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 34,
                ),
              ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 8,
              child: VideoProgressIndicator(
                controller,
                allowScrubbing: true,
                colors: const VideoProgressColors(
                  playedColor: Color(0xFF67E9E9),
                  bufferedColor: Colors.white54,
                  backgroundColor: Colors.white24,
                ),
              ),
            ),
          ],
        ),
      )
          : const Center(
        child: Icon(
          Icons.play_circle_fill,
          color: Colors.white,
          size: 52,
        ),
      ),
    );
  }

  // COURSE INFORMATION

  Widget _buildCourseInfo(Map<String, dynamic> course) {
    final title = course['title']?.toString() ??
        course['courseName']?.toString() ??
        'Introduction to Strength & Training';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            height: 1.5,
            fontWeight: FontWeight.w600,
            color: headingColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _getDescription(course),
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            height: 1.5,
            color: bodyColor,
          ),
        ),
        const SizedBox(height: 8),
        const Row(
          children: [
            Icon(
              Icons.people_outline,
              size: 14,
              color: mutedColor,
            ),
            SizedBox(width: 6),
            Text(
              '12,400+ students',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10,
                color: mutedColor,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // PRICE ROW

  Widget _buildPriceRow(Map<String, dynamic> course) {
    final price = course['price']?.toString() ?? '5,999';
    final oldPrice =
        course['originalPrice']?.toString() ?? '10,999';

    return Row(
      children: [
        Text(
          '₹$price',
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: navy,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '₹$oldPrice',
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            color: mutedColor,
            decoration: TextDecoration.lineThrough,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFD8E9FF),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Text(
            '45% Off',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: navy,
            ),
          ),
        ),
      ],
    );
  }

  // ACTION BUTTONS

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                _showMessage('Buy Now selected');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: navy,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: const StadiumBorder(),
              ),
              child: const Text(
                'Buy Now',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 48,
            child: OutlinedButton(
              onPressed: () {
                _showMessage('Added to cart');
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: navy,
                side: const BorderSide(
                  color: navy,
                  width: 1.5,
                ),
                shape: const StadiumBorder(),
              ),
              child: const Text(
                'Add to Cart',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // TABS

  Widget _buildTabs() {
    final tabs = ['Overview', 'Curriculum', 'Reviews'];

    return Row(
      children: List.generate(
        tabs.length,
            (index) {
          final isSelected = selectedTab == index;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTab = index;
                });
              },
              child: Container(
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected ? navy : borderColor,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                ),
                child: Text(
                  tabs[index],
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.w400,
                    color: isSelected ? headingColor : mutedColor,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // CURRICULUM SCREEN

  Widget _buildCurriculumScreen() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Introduction to Strength',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      height: 1.5,
                      fontWeight: FontWeight.w600,
                      color: headingColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTabs(),
                  const SizedBox(height: 16),
                  const Text(
                    '12 lessons • 14.5 hours • 4 modules',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      height: 1.5,
                      color: mutedColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildOpenModule(),
                  const SizedBox(height: 12),
                  _buildLockedModule('Module 2: Biomechanics'),
                  const SizedBox(height: 12),
                  _buildLockedModule('Module 3: Energy Systems'),
                  const SizedBox(height: 12),
                  _buildLockedModule('Module 4: Program Design'),
                ],
              ),
            ),
          ),
          _buildCurriculumPurchaseBar(),
        ],
      ),
    );
  }

  // MODULE 1 EXPANDED CARD

  Widget _buildOpenModule() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: navy,
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isModuleOneExpanded =
                !_isModuleOneExpanded;
              });
            },
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Module 1: Functional Anatomy',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      height: 1.5,
                      fontWeight: FontWeight.w600,
                      color: headingColor,
                    ),
                  ),
                ),
                Icon(
                  _isModuleOneExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 20,
                  color: headingColor,
                ),
              ],
            ),
          ),
          if (_isModuleOneExpanded) ...[
            const SizedBox(height: 8),
            _buildLessonRow(
              title: '1.1: Course Welcome',
              meta: 'Preview',
              isActive: true,
              isPreview: true,
            ),
            const SizedBox(height: 8),
            _buildLessonRow(
              title: '1.2: Muscles & Movement',
              meta: '15 mins',
              isActive: false,
            ),
            const SizedBox(height: 8),
            _buildLessonRow(
              title: '1.3: Joints & Levers',
              meta: '12 mins',
              isActive: false,
            ),
          ],
        ],
      ),
    );
  }

  // LESSON ROW

  Widget _buildLessonRow({
    required String title,
    required String meta,
    required bool isActive,
    bool isPreview = false,
  }) {
    return Container(
      width: double.infinity,
      height: 34,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFFD8E9FF)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(
            isActive
                ? Icons.play_circle_outline
                : Icons.circle_outlined,
            size: 16,
            color: isActive ? navy : mutedColor,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                height: 1.5,
                fontWeight: isActive
                    ? FontWeight.w600
                    : FontWeight.w400,
                color: isActive ? navy : headingColor,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            meta,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              height: 1.5,
              color: isActive ? navy : mutedColor,
            ),
          ),
        ],
      ),
    );
  }

  // LOCKED MODULE CARD

  Widget _buildLockedModule(String title) {
    return Container(
      width: double.infinity,
      height: 55,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: borderColor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.lock_outline,
            size: 18,
            color: mutedColor,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                height: 1.5,
                fontWeight: FontWeight.w600,
                color: mutedColor,
              ),
            ),
          ),
          const Text(
            'Locked',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: mutedColor,
            ),
          ),
        ],
      ),
    );
  }

  // CURRICULUM PURCHASE BAR

  Widget _buildCurriculumPurchaseBar() {
    return Container(
      width: double.infinity,
      height: 88,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 61,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '₹5,999',
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: navy,
                  ),
                ),
                const Text(
                  '₹10,999',
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    height: 1.5,
                    color: mutedColor,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  _showMessage('Buy Now selected');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: navy,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  'Buy Now',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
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

  // OVERVIEW

  Widget _buildOverview(Map<String, dynamic> course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'This Course Includes',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: headingColor,
          ),
        ),
        const SizedBox(height: 14),
        _includeItem(
          Icons.videocam_outlined,
          '14.5 hours of on-demand high quality video',
        ),
        const SizedBox(height: 12),
        _includeItem(
          Icons.description_outlined,
          '22 downloadable PDFs & worksheets',
        ),
        const SizedBox(height: 12),
        _includeItem(
          Icons.workspace_premium_outlined,
          'Certificate of Completion on graduation',
        ),
        const SizedBox(height: 24),
        _buildWhatYouLearn(course),
        const SizedBox(height: 24),
        _buildAboutCourse(course),
      ],
    );
  }

  Widget _includeItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: mutedColor,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              color: mutedColor,
            ),
          ),
        ),
      ],
    );
  }

  // WHAT YOU WILL LEARN

  Widget _buildWhatYouLearn(Map<String, dynamic> course) {
    final dynamic learnData = course['whatYouLearn'];

    final List<String> learnItems = learnData is List
        ? learnData.map((e) => e.toString()).toList()
        : [
      'Functional Anatomy & Physiology',
      'Energy Systems',
      'Biomechanics of Resistance Training',
      'Performance Enhancement of an Athlete',
      'Fitness Test Selection & Administration',
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'What You’ll Learn',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF67E9E9),
            ),
          ),
          const SizedBox(height: 14),
          ...learnItems.map(
                (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.play_circle_outline,
                    size: 16,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        height: 1.5,
                        color: Colors.white,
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

  // ABOUT COURSE

  Widget _buildAboutCourse(Map<String, dynamic> course) {
    final about = course['aboutCourse']?.toString() ??
        'The course is designed to produce Strength & Conditioning professionals capable of working as a lead fitness coach or as part of a team in a sports, health or fitness environment.\n\nThis course is developed & regarded as the industry standard for specialist Strength and Conditioning coaches.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About the Course',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: headingColor,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          about,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            height: 1.5,
            color: bodyColor,
          ),
        ),
      ],
    );
  }

  // REVIEWS SCREEN

  Widget _buildReviewsScreen() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Introduction to Strength',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 18,
                height: 1.5,
                fontWeight: FontWeight.w600,
                color: headingColor,
              ),
            ),
            const SizedBox(height: 16),
            _buildTabs(),
            const SizedBox(height: 16),
            _buildRatingSummary(),
            const SizedBox(height: 16),
            _buildWriteReviewButton(),
            const SizedBox(height: 16),

            _buildReviewCard(
              initials: 'AK',
              name: 'Arjun Kumar',
              date: '2 weeks ago',
              rating: 5,
              review:
              'Clear lessons and practical programs. I now coach with far more confidence.',
            ),

            const SizedBox(height: 12),

            _buildReviewCard(
              initials: 'PS',
              name: 'Priya Sharma',
              date: '1 month ago',
              rating: 5,
              review:
              'The biomechanics module changed how I teach lifting technique to my clients.',
            ),

            const SizedBox(height: 12),

            _buildReviewCard(
              initials: 'RM',
              name: 'Rahul Mehta',
              date: '2 months ago',
              rating: 5,
              review:
              'Well structured, with useful quizzes and worksheets after every module.',
            ),
          ],
        ),
      ),
    );
  }

  // RATING SUMMARY CARD

  Widget _buildRatingSummary() {
    return Container(
      width: double.infinity,
      height: 123,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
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
        children: [
          SizedBox(
            width: 64,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '4.8',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 28,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: headingColor,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    5,
                        (index) => const Icon(
                      Icons.star,
                      color: starColor,
                      size: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  '1,248 reviews',
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    height: 1.5,
                    color: mutedColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildRatingBar(5, 174),
                const SizedBox(height: 4),
                _buildRatingBar(4, 33),
                const SizedBox(height: 4),
                _buildRatingBar(3, 10),
                const SizedBox(height: 4),
                _buildRatingBar(2, 4),
                const SizedBox(height: 4),
                _buildRatingBar(1, 2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // RATING PROGRESS BAR

  Widget _buildRatingBar(int rating, double fillWidth) {
    return SizedBox(
      height: 15,
      child: Row(
        children: [
          SizedBox(
            width: 7,
            child: Text(
              '$rating',
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10,
                height: 1.5,
                color: mutedColor,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final actualWidth = fillWidth.clamp(
                  0.0,
                  constraints.maxWidth,
                );

                return Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE4E4E7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: actualWidth,
                    height: 6,
                    decoration: BoxDecoration(
                      color: navy,
                      borderRadius: BorderRadius.circular(20),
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

  // WRITE A REVIEW BUTTON

  Widget _buildWriteReviewButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const WriteReviewPage(),
            ),
          );
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: navy,
          side: const BorderSide(
            color: navy,
            width: 1.5,
          ),
          shape: const StadiumBorder(),
        ),
        child: const Text(
          'Write a Review',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            height: 1.5,
            fontWeight: FontWeight.w600,
            color: navy,
          ),
        ),
      ),
    );
  }

  // INDIVIDUAL REVIEW CARD

  Widget _buildReviewCard({
    required String initials,
    required String name,
    required String date,
    required int rating,
    required String review,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFD8E9FF),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  initials,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: navy,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        height: 1.5,
                        fontWeight: FontWeight.w600,
                        color: headingColor,
                      ),
                    ),
                    Text(
                      date,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10,
                        height: 1.5,
                        color: mutedColor,
                      ),
                    ),
                  ],
                ),
              ),

              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  5,
                      (index) => Icon(
                    Icons.star,
                    size: 14,
                    color: index < rating
                        ? starColor
                        : const Color(0xFFE4E4E7),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            review,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              height: 1.5,
              fontWeight: FontWeight.w400,
              color: bodyColor,
            ),
          ),
        ],
      ),
    );
  }

  // OLD REVIEW DATA HELPER

  Widget _buildReviews(Map<String, dynamic> course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Student Reviews',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: headingColor,
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Select the Reviews tab to view all student reviews.',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            color: mutedColor,
          ),
        ),
      ],
    );
  }
}
