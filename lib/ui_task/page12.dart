import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui_loader.dart';

class Page12 extends StatefulWidget {
  final List userAnswers;

  const Page12({
    super.key,
    this.userAnswers = const [],
  });

  @override
  State<Page12> createState() => _Page12State();
}

class _Page12State extends State<Page12> {
  final PageController _pageController =
  PageController();

  Timer? _timer;

  int currentPage = 0;

  // =========================================================
  // COLORS
  // =========================================================

  static const Color lightBg =
  Color(0xFFF3F8FC);

  static const Color alertRed =
  Color(0xFFEF4444);

  static const Color blue =
  Color(0xFF064EA8);

  // =========================================================
  // TIMER
  // =========================================================

  int remainingSeconds = 45 * 60;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  // =========================================================
  // START TIMER
  // =========================================================

  void _startTimer() {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        if (remainingSeconds > 0) {
          setState(() {
            remainingSeconds--;
          });
        } else {
          timer.cancel();
          _showTimeUpDialog();
        }
      },
    );
  }

  // =========================================================
  // TIME UP
  // =========================================================

  void _showTimeUpDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(
            "Time's Up!",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            'Your exam time has ended.',
            style: GoogleFonts.poppins(),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'OK',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // =========================================================
  // FORMAT TIMER
  // =========================================================

  String _formatTimer() {
    final int minutes =
        remainingSeconds ~/ 60;

    final int seconds =
        remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: loadUiData(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(
                color: blue,
              ),
            ),
          );
        }

        final data =
        snapshot.data!['page12'];

        final List questions =
            data['questions'] ?? [];

        return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Column(
              children: [
                // =====================================================
                // HEADER
                // =====================================================

                _header(
                  data['title'] ?? 'Quiz',
                ),

                // =====================================================
                // MAIN CONTAINER
                // =====================================================

                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration:
                    const BoxDecoration(
                      color: lightBg,
                      borderRadius:
                      BorderRadius.only(
                        topLeft:
                        Radius.circular(30),
                        topRight:
                        Radius.circular(30),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius:
                      const BorderRadius.only(
                        topLeft:
                        Radius.circular(30),
                        topRight:
                        Radius.circular(30),
                      ),
                      child: Column(
                        children: [
                          // =================================================
                          // RED WARNING
                          // =================================================

                          Container(
                            width: double.infinity,
                            color: alertRed,
                            padding:
                            const EdgeInsets
                                .symmetric(
                              vertical: 11,
                              horizontal: 16,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons
                                      .warning_amber_rounded,
                                  color:
                                  Colors.white,
                                  size: 20,
                                ),

                                const SizedBox(
                                  width: 8,
                                ),

                                Expanded(
                                  child: Text(
                                    data[
                                    'warningText'] ??
                                        'Locked Exam Mode — Do not switch apps',
                                    style:
                                    GoogleFonts
                                        .poppins(
                                      color:
                                      Colors.white,
                                      fontWeight:
                                      FontWeight
                                          .w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // =================================================
                          // PROCTOR + TIMER
                          // =================================================

                          Padding(
                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal: 20,
                              vertical: 13,
                            ),
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                              children: [
                                // PROCTOR ACTIVE
                                Container(
                                  padding:
                                  const EdgeInsets
                                      .symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration:
                                  BoxDecoration(
                                    color:
                                    const Color(
                                      0xFFFFEAEA,
                                    ),
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                      20,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration:
                                        const BoxDecoration(
                                          color:
                                          alertRed,
                                          shape:
                                          BoxShape
                                              .circle,
                                        ),
                                      ),

                                      const SizedBox(
                                        width: 6,
                                      ),

                                      Text(
                                        data[
                                        'proctorText'] ??
                                            'PROCTOR ACTIVE',
                                        style:
                                        GoogleFonts
                                            .poppins(
                                          color:
                                          alertRed,
                                          fontWeight:
                                          FontWeight
                                              .w800,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // DYNAMIC TIMER
                                Row(
                                  children: [
                                    Icon(
                                      Icons
                                          .access_time,
                                      size: 20,
                                      color:
                                      remainingSeconds <=
                                          60
                                          ? alertRed
                                          : Colors
                                          .black,
                                    ),

                                    const SizedBox(
                                      width: 6,
                                    ),

                                    Text(
                                      _formatTimer(),
                                      style:
                                      GoogleFonts
                                          .poppins(
                                        fontWeight:
                                        FontWeight
                                            .w800,
                                        fontSize: 18,
                                        color:
                                        remainingSeconds <=
                                            60
                                            ? alertRed
                                            : Colors
                                            .black,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // =================================================
                          // QUESTIONS
                          // =================================================

                          Expanded(
                            child:
                            PageView.builder(
                              controller:
                              _pageController,
                              itemCount:
                              questions.length,
                              onPageChanged:
                                  (index) {
                                setState(() {
                                  currentPage =
                                      index;
                                });
                              },
                              itemBuilder:
                                  (
                                  context,
                                  index,
                                  ) {
                                final q =
                                questions[
                                index];

                                return SingleChildScrollView(
                                  padding:
                                  const EdgeInsets
                                      .symmetric(
                                    horizontal: 20,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
                                    children: [
                                      // =================================================
                                      // QUESTION CARD
                                      // =================================================

                                      Container(
                                        width:
                                        double
                                            .infinity,
                                        padding:
                                        const EdgeInsets
                                            .all(
                                          20,
                                        ),
                                        decoration:
                                        BoxDecoration(
                                          color:
                                          Colors.white,
                                          borderRadius:
                                          BorderRadius
                                              .circular(
                                            20,
                                          ),
                                          boxShadow: const [
                                            BoxShadow(
                                              color:
                                              Color(
                                                0x0A000000,
                                              ),
                                              blurRadius:
                                              10,
                                              offset:
                                              Offset(
                                                0,
                                                4,
                                              ),
                                            ),
                                          ],
                                        ),
                                        child:
                                        Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                          children: [
                                            Text(
                                              'QUESTION ${index + 1} OF ${questions.length}',
                                              style:
                                              GoogleFonts
                                                  .poppins(
                                                fontSize:
                                                12,
                                                fontWeight:
                                                FontWeight
                                                    .w800,
                                                color:
                                                const Color(
                                                  0xFF777A80,
                                                ),
                                                letterSpacing:
                                                0.5,
                                              ),
                                            ),

                                            const SizedBox(
                                              height: 12,
                                            ),

                                            Text(
                                              q['question'] ??
                                                  '',
                                              style:
                                              GoogleFonts
                                                  .poppins(
                                                fontSize:
                                                17,
                                                fontWeight:
                                                FontWeight
                                                    .w800,
                                                height:
                                                1.35,
                                                color:
                                                Colors
                                                    .black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(
                                        height: 18,
                                      ),

                                      // =================================================
                                      // OPTIONS
                                      // =================================================

                                      ...List.generate(
                                        (q['options']
                                        as List)
                                            .length,
                                            (optIndex) {
                                          final optionText =
                                          q['options']
                                          [optIndex];

                                          final bool
                                          isCorrect =
                                              q['correctAnswer'] ==
                                                  optIndex;

                                          return Container(
                                            margin:
                                            const EdgeInsets
                                                .only(
                                              bottom:
                                              10,
                                            ),
                                            padding:
                                            const EdgeInsets
                                                .symmetric(
                                              horizontal:
                                              15,
                                              vertical:
                                              14,
                                            ),
                                            decoration:
                                            BoxDecoration(
                                              color:
                                              isCorrect
                                                  ? const Color(
                                                0xFFEAF5FD,
                                              )
                                                  : Colors
                                                  .white,
                                              borderRadius:
                                              BorderRadius
                                                  .circular(
                                                14,
                                              ),
                                              border:
                                              Border.all(
                                                color:
                                                isCorrect
                                                    ? blue
                                                    : const Color(
                                                  0xFFE2E8F0,
                                                ),
                                                width:
                                                isCorrect
                                                    ? 2
                                                    : 1,
                                              ),
                                            ),
                                            child:
                                            Row(
                                              children: [
                                                Container(
                                                  width:
                                                  20,
                                                  height:
                                                  20,
                                                  decoration:
                                                  BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius
                                                        .circular(
                                                      5,
                                                    ),
                                                    border:
                                                    Border.all(
                                                      color:
                                                      isCorrect
                                                          ? blue
                                                          : const Color(
                                                        0xFFCBD5E1,
                                                      ),
                                                      width:
                                                      2,
                                                    ),
                                                  ),
                                                  child:
                                                  isCorrect
                                                      ? const Icon(
                                                    Icons.check,
                                                    size:
                                                    14,
                                                    color:
                                                    blue,
                                                  )
                                                      : null,
                                                ),

                                                const SizedBox(
                                                  width:
                                                  13,
                                                ),

                                                Expanded(
                                                  child:
                                                  Text(
                                                    optionText,
                                                    style:
                                                    GoogleFonts
                                                        .poppins(
                                                      fontSize:
                                                      14,
                                                      fontWeight:
                                                      isCorrect
                                                          ? FontWeight.w700
                                                          : FontWeight.w500,
                                                      color:
                                                      isCorrect
                                                          ? blue
                                                          : const Color(
                                                        0xFF334155,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),

                          // =================================================
                          // ANSWER TRACKER
                          // =================================================

                          Padding(
                            padding:
                            const EdgeInsets
                                .symmetric(
                              vertical: 9,
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Answer Tracker Status',
                                  style:
                                  GoogleFonts
                                      .poppins(
                                    fontSize: 12,
                                    fontWeight:
                                    FontWeight
                                        .w700,
                                    color:
                                    const Color(
                                      0xFF64748B,
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                  height: 7,
                                ),

                                SingleChildScrollView(
                                  scrollDirection:
                                  Axis.horizontal,
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .center,
                                    children:
                                    List.generate(
                                      questions
                                          .length,
                                          (dotIndex) =>
                                          _buildDot(
                                            dotIndex,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // =================================================
                          // FOOTER
                          // =================================================

                          Padding(
                            padding:
                            const EdgeInsets
                                .fromLTRB(
                              20,
                              0,
                              20,
                              18,
                            ),
                            child: Column(
                              children: [
                                Text(
                                  data[
                                  'footerWarningText'] ??
                                      'Leaving this screen immediately forfeits your attempt.',
                                  style:
                                  GoogleFonts
                                      .poppins(
                                    color:
                                    alertRed,
                                    fontWeight:
                                    FontWeight
                                        .w700,
                                    fontSize: 12,
                                  ),
                                  textAlign:
                                  TextAlign
                                      .center,
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                SizedBox(
                                  width:
                                  double.infinity,
                                  height: 52,
                                  child:
                                  ElevatedButton(
                                    onPressed:
                                    remainingSeconds >
                                        0
                                        ? () {
                                      Navigator
                                          .pop(
                                        context,
                                      );
                                    }
                                        : null,
                                    style:
                                    ElevatedButton
                                        .styleFrom(
                                      backgroundColor:
                                      const Color(
                                        0xFF94A3B8,
                                      ),
                                      elevation: 0,
                                      shape:
                                      RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius
                                            .circular(
                                          27,
                                        ),
                                      ),
                                    ),
                                    child:
                                    Text(
                                      data[
                                      'submitBtnText'] ??
                                          'Submit Exam',
                                      style:
                                      GoogleFonts
                                          .poppins(
                                        fontSize:
                                        17,
                                        fontWeight:
                                        FontWeight
                                            .w700,
                                        color:
                                        Colors.white,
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
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // HEADER
  // =========================================================

  Widget _header(String title) {
    return SizedBox(
      height: 60,
      child: Padding(
        padding:
        const EdgeInsets.symmetric(
          horizontal: 16,
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 26,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),

            const SizedBox(
              width: 8,
            ),

            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight:
                  FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // ANSWER TRACKER DOT
  // =========================================================

  Widget _buildDot(int index) {
    final bool isCurrent =
        currentPage == index;

    return Container(
      margin:
      const EdgeInsets.symmetric(
        horizontal: 4,
      ),
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCurrent
            ? Colors.transparent
            : (index < currentPage
            ? Colors.black
            : Colors.white),
        border: Border.all(
          color: isCurrent
              ? blue
              : const Color(0xFFCBD5E1),
          width: isCurrent ? 3 : 1,
        ),
      ),
    );
  }
}