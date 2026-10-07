import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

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
  late Future<Map<String, dynamic>> _courseFuture;

  VideoPlayerController? _videoController;

  int selectedTab = 0;

  @override
  void initState() {
    super.initState();

    _courseFuture = JsonService.loadPage3();
  }

  Future<void> _initializeVideo(String videoUrl) async {
    if (_videoController != null) {
      await _videoController!.dispose();
    }

    final controller =
    VideoPlayerController.networkUrl(
      Uri.parse(videoUrl),
    );

    _videoController = controller;

    await controller.initialize();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  // ============================================================
  // OVERVIEW CONTENT
  // ============================================================

  Widget _buildOverview(
      Map<String, dynamic> course,
      ) {
    final List<dynamic> includes =
        course['courseIncludes'] ?? [];

    final List<dynamic> whatYouLearn =
        course['whatYouLearn'] ?? [];

    final String aboutCourse =
        course['aboutCourse'] ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // COURSE INCLUDES
        const Text(
          'This Course Includes',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        ...includes.map(
              (item) {
            return Padding(
              padding: const EdgeInsets.only(
                bottom: 10,
              ),
              child: Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle,
                    size: 18,
                    color: Color(0xFF0755B0),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),

        const SizedBox(height: 20),

        // WHAT YOU LEARN
        const Text(
          'What You Will Learn',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        ...whatYouLearn.map(
              (item) {
            return Padding(
              padding: const EdgeInsets.only(
                bottom: 10,
              ),
              child: Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 13,
                    color: Color(0xFF0755B0),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),

        const SizedBox(height: 20),

        // ABOUT COURSE
        const Text(
          'About This Course',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          aboutCourse,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black54,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // CURRICULUM CONTENT
  // ============================================================

  Widget _buildCurriculum(
      Map<String, dynamic> course,
      ) {
    final List<dynamic> curriculum =
        course['curriculum'] ?? [];

    if (curriculum.isEmpty) {
      return const Text(
        'Curriculum content will be available soon.',
        style: TextStyle(
          fontSize: 13,
          color: Colors.black54,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Course Curriculum',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        ...curriculum.asMap().entries.map(
              (entry) {
            final int index = entry.key;
            final dynamic item = entry.value;

            final Map<String, dynamic> lesson =
            Map<String, dynamic>.from(item);

            final String title =
                lesson['title'] ?? '';

            final String duration =
                lesson['duration'] ?? '';

            return Container(
              margin: const EdgeInsets.only(
                bottom: 12,
              ),

              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(10),

                border: Border.all(
                  color: Colors.black12,
                ),
              ),

              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,

                    alignment: Alignment.center,

                    decoration: const BoxDecoration(
                      color: Color(0xFFE8F1FF),
                      shape: BoxShape.circle,
                    ),

                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Color(0xFF0755B0),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),

                  if (duration.isNotEmpty)
                    Text(
                      duration,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.black45,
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

  // ============================================================
  // REVIEWS CONTENT
  // ============================================================

  Widget _buildReviews(
      Map<String, dynamic> course,
      ) {
    final List<dynamic> reviews =
        course['reviews'] ?? [];

    if (reviews.isEmpty) {
      return const Text(
        'No reviews available yet.',
        style: TextStyle(
          fontSize: 13,
          color: Colors.black54,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Student Reviews',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        ...reviews.map(
              (item) {
            final Map<String, dynamic> review =
            Map<String, dynamic>.from(item);

            final String name =
                review['name'] ?? '';

            final String comment =
                review['comment'] ?? '';

            final dynamic rating =
                review['rating'] ?? 5;

            return Container(
              width: double.infinity,

              margin: const EdgeInsets.only(
                bottom: 12,
              ),

              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(10),

                border: Border.all(
                  color: Colors.black12,
                ),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,

                        decoration:
                        const BoxDecoration(
                          color: Color(0xFFE8F1FF),
                          shape: BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.person,
                          color: Color(0xFF0755B0),
                          size: 21,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Text(
                          name,
                          style:
                          const TextStyle(
                            fontSize: 13,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),

                      Row(
                        children: List.generate(
                          rating is int
                              ? rating
                              : 5,
                              (index) {
                            return const Icon(
                              Icons.star,
                              color:
                              Color(0xFFFFB400),
                              size: 16,
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Text(
                    comment,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                      height: 1.5,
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

  // ============================================================
  // SELECTED TAB CONTENT
  // ============================================================

  Widget _buildTabContent(
      Map<String, dynamic> course,
      ) {
    if (selectedTab == 0) {
      return _buildOverview(course);
    }

    if (selectedTab == 1) {
      return _buildCurriculum(course);
    }

    return _buildReviews(course);
  }

  // ============================================================
  // MAIN UI
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          'Course Details',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: FutureBuilder<Map<String, dynamic>>(
        future: _courseFuture,

        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError ||
              !snapshot.hasData) {
            return const Center(
              child: Text(
                'Unable to load course',
              ),
            );
          }

          final data = snapshot.data!;

          final courses =
          data['courses']
          as Map<String, dynamic>;

          final course =
          courses[widget.courseId]
          as Map<String, dynamic>?;

          if (course == null) {
            return const Center(
              child: Text(
                'Course not found',
              ),
            );
          }

          final String title =
              course['title'] ?? '';

          final String description =
              course['description'] ?? '';

          final String students =
              course['students'] ?? '';

          final String videoUrl =
              course['videoUrl'] ??
                  'https://thsolutions.in/Fitness.mp4';

          final Map<String, dynamic> pricing =
              course['pricing'] ?? {};

          final Map<String, dynamic> buttons =
              course['buttons'] ?? {};

          final List<dynamic> tabs =
              course['tabs'] ??
                  [
                    'Overview',
                    'Curriculum',
                    'Reviews',
                  ];

          if (_videoController == null) {
            _initializeVideo(videoUrl);
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [
                // ==================================================
                // VIDEO
                // ==================================================

                Container(
                  width: double.infinity,
                  height: 240,
                  color: Colors.black,

                  child: _videoController != null &&
                      _videoController!
                          .value
                          .isInitialized
                      ? Stack(
                    alignment:
                    Alignment.center,

                    children: [
                      SizedBox(
                        width:
                        double.infinity,
                        height: 240,

                        child: FittedBox(
                          fit: BoxFit.cover,

                          child: SizedBox(
                            width:
                            _videoController!
                                .value
                                .size
                                .width,

                            height:
                            _videoController!
                                .value
                                .size
                                .height,

                            child: VideoPlayer(
                              _videoController!,
                            ),
                          ),
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          if (_videoController!
                              .value
                              .isPlaying) {
                            _videoController!
                                .pause();
                          } else {
                            _videoController!
                                .play();
                          }

                          setState(() {});
                        },

                        child: Container(
                          width: 58,
                          height: 58,

                          decoration:
                          const BoxDecoration(
                            color: Colors.white,
                            shape:
                            BoxShape.circle,
                          ),

                          child: Icon(
                            _videoController!
                                .value
                                .isPlaying
                                ? Icons.pause
                                : Icons.play_arrow,

                            color: Colors.black,
                            size: 32,
                          ),
                        ),
                      ),
                    ],
                  )
                      : const Center(
                    child:
                    CircularProgressIndicator(
                      color: Colors.white,
                    ),
                  ),
                ),

                // ==================================================
                // MAIN CONTENT
                // ==================================================

                Padding(
                  padding:
                  const EdgeInsets.all(18),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [
                      // TITLE
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight:
                          FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // DESCRIPTION
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // STUDENTS
                      Row(
                        children: [
                          const Icon(
                            Icons.people_outline,
                            size: 18,
                            color: Colors.black54,
                          ),

                          const SizedBox(width: 6),

                          Text(
                            students,
                            style:
                            const TextStyle(
                              fontSize: 12,
                              color:
                              Colors.black54,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // PRICE
                      Row(
                        crossAxisAlignment:
                        CrossAxisAlignment.center,

                        children: [
                          Text(
                            pricing[
                            'currentPrice'] ??
                                '',

                            style:
                            const TextStyle(
                              fontSize: 25,
                              fontWeight:
                              FontWeight.bold,
                              color:
                              Color(0xFF0755B0),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Text(
                            pricing[
                            'originalPrice'] ??
                                '',

                            style:
                            const TextStyle(
                              fontSize: 14,
                              color:
                              Colors.black38,
                              decoration:
                              TextDecoration
                                  .lineThrough,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Container(
                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),

                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                0xFFE8F1FF,
                              ),

                              borderRadius:
                              BorderRadius
                                  .circular(6),
                            ),

                            child: Text(
                              pricing[
                              'discount'] ??
                                  '',

                              style:
                              const TextStyle(
                                fontSize: 10,
                                fontWeight:
                                FontWeight.bold,
                                color:
                                Color(0xFF0755B0),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // BUTTONS
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 48,

                              child:
                              ElevatedButton(
                                onPressed: () {
                                  ScaffoldMessenger
                                      .of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Buy Now selected',
                                      ),
                                    ),
                                  );
                                },

                                style:
                                ElevatedButton
                                    .styleFrom(
                                  backgroundColor:
                                  const Color(
                                    0xFF0755B0,
                                  ),

                                  foregroundColor:
                                  Colors.white,

                                  elevation: 0,

                                  shape:
                                  RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                      10,
                                    ),
                                  ),
                                ),

                                child: Text(
                                  buttons[
                                  'buyNow'] ??
                                      'Buy Now',

                                  style:
                                  const TextStyle(
                                    fontSize: 14,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: SizedBox(
                              height: 48,

                              child:
                              OutlinedButton(
                                onPressed: () {
                                  ScaffoldMessenger
                                      .of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Added to cart',
                                      ),
                                    ),
                                  );
                                },

                                style:
                                OutlinedButton
                                    .styleFrom(
                                  foregroundColor:
                                  Colors.black,

                                  side:
                                  const BorderSide(
                                    color:
                                    Colors.black12,
                                  ),

                                  shape:
                                  RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                      10,
                                    ),
                                  ),
                                ),

                                child: Text(
                                  buttons[
                                  'addToCart'] ??
                                      'Add to Cart',

                                  style:
                                  const TextStyle(
                                    fontSize: 14,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      // ==================================================
                      // TABS
                      // ==================================================

                      SizedBox(
                        height: 42,

                        child: Row(
                          children:
                          List.generate(
                            tabs.length,
                                (index) {
                              final bool isSelected =
                                  selectedTab ==
                                      index;

                              return Expanded(
                                child:
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedTab =
                                          index;
                                    });
                                  },

                                  child: Container(
                                    margin:
                                    EdgeInsets.only(
                                      right: index <
                                          tabs.length -
                                              1
                                          ? 8
                                          : 0,
                                    ),

                                    alignment:
                                    Alignment.center,

                                    decoration:
                                    BoxDecoration(
                                      color:
                                      isSelected
                                          ? Colors
                                          .black
                                          : Colors
                                          .white,

                                      borderRadius:
                                      BorderRadius
                                          .circular(
                                        8,
                                      ),

                                      border:
                                      Border.all(
                                        color:
                                        Colors
                                            .black12,
                                      ),
                                    ),

                                    child: Text(
                                      tabs[index]
                                          .toString(),

                                      style:
                                      TextStyle(
                                        fontSize: 12,
                                        fontWeight:
                                        FontWeight
                                            .bold,

                                        color:
                                        isSelected
                                            ? Colors
                                            .white
                                            : Colors
                                            .black87,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // ==================================================
                      // SELECTED TAB CONTENT
                      // ==================================================

                      _buildTabContent(course),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}