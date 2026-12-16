
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ui_loader.dart';
import 'page11.dart';
import 'app_header.dart';

class Page10 extends StatefulWidget {
  final int moduleNumber;
  final int attemptNumber;

  const Page10({
    super.key,
    required this.moduleNumber,
    this.attemptNumber = 0,
  });

  @override
  State<Page10> createState() => _Page10State();
}

class _Page10State extends State<Page10> {
  static const Color blue = Color(0xFF064EA8);
  static const Color lightBg = Color(0xFFF3F8FC);

  Map<String, dynamic>? pageData;
  List<dynamic> questions = [];

  bool isLoading = true;
  bool isSubmitting = false;

  int currentQuestion = 0;
  int? selectedAnswer;

  late int attemptsUsed;

  List<int?> userAnswers = [];

  int remainingSeconds = 180;
  Timer? timer;

  bool timeUp = false;
  bool timeUpDialogShown = false;

  String get _attemptKey =>
      'quiz_attempts_module_${widget.moduleNumber}';

  @override
  void initState() {
    super.initState();

    attemptsUsed = widget.attemptNumber;

    currentQuestion = 0;
    selectedAnswer = null;

    _loadQuizData();
  }

  // TIMER

  void _startTimer() {
    timer?.cancel();

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (_) {
        if (!mounted || isSubmitting) return;

        if (remainingSeconds > 0) {
          setState(() {
            remainingSeconds--;
          });

          if (remainingSeconds == 0) {
            _timeUp();
          }
        }
      },
    );
  }

  // LOAD QUIZ DATA

  Future<void> _loadQuizData() async {
    try {
      final data = await loadUiData();

      if (!mounted) return;

      final Map<String, dynamic> loadedPageData =
      Map<String, dynamic>.from(data['page10'] ?? {});

      final List<dynamic> loadedQuestions =
      List<dynamic>.from(
        loadedPageData['questions'] ?? [],
      );

      if (loadedQuestions.isEmpty) {
        setState(() {
          isLoading = false;
        });
        return;
      }

      final prefs = await SharedPreferences.getInstance();

      final int savedAttempts = prefs.getInt(_attemptKey) ?? 0;

      final int nextAttempt = widget.attemptNumber > 0
          ? widget.attemptNumber
          : savedAttempts + 1;

      // Maximum 3 attempts per module.

      if (nextAttempt > 3) {
        if (!mounted) return;

        setState(() {
          pageData = loadedPageData;
          questions = loadedQuestions;
          isLoading = false;
        });

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;

          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (dialogContext) {
              return AlertDialog(
                title: const Text('Attempts Completed'),
                content: const Text(
                  'You have used all 3 attempts for this module. '
                      'The next module remains locked.',
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      Navigator.pop(context, false);
                    },
                    child: const Text('OK'),
                  ),
                ],
              );
            },
          );
        });

        return;
      }

      await prefs.setInt(_attemptKey, nextAttempt);

      if (!mounted) return;

      setState(() {
        attemptsUsed = nextAttempt;
        pageData = loadedPageData;
        questions = loadedQuestions;

        userAnswers = List<int?>.filled(
          loadedQuestions.length,
          null,
        );

        isLoading = false;
      });

      // Start timer after loading.

      _startTimer();
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  // TIME UP

  void _timeUp() {
    if (timeUp || isSubmitting) return;

    timer?.cancel();

    setState(() {
      timeUp = true;
      selectedAnswer = null;
    });

    if (!timeUpDialogShown) {
      timeUpDialogShown = true;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Row(
                children: [
                  const Icon(
                    Icons.timer_off_outlined,
                    color: Colors.red,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Time's Up!",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              content: Text(
                "Your 3-minute quiz time has ended.\n\n"
                    "Your answers will now be submitted.",
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    _submitQuiz();
                  },
                  child: Text(
                    "OK",
                    style: GoogleFonts.poppins(
                      color: blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // TIMER TEXT

  String get timerText {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  // OPTION SELECTION

  void _handleOptionSelection(int index) {
    if (timeUp || isSubmitting) return;

    setState(() {
      selectedAnswer = index;

      if (currentQuestion < userAnswers.length) {
        userAnswers[currentQuestion] = index;
      }
    });
  }

  // NEXT QUESTION

  Future<void> _nextQuestion() async {
    if (isSubmitting || questions.isEmpty) return;

    if (!timeUp && currentQuestion < userAnswers.length) {
      userAnswers[currentQuestion] = selectedAnswer;
    }

    if (currentQuestion < questions.length - 1 && !timeUp) {
      setState(() {
        currentQuestion++;
        selectedAnswer = userAnswers[currentQuestion];
      });

      return;
    }

    await _submitQuiz();
  }

  // SUBMIT QUIZ

  Future<void> _submitQuiz() async {
    if (isSubmitting || questions.isEmpty) return;

    isSubmitting = true;
    timer?.cancel();

    final int totalQuestions = questions.length;

    int correctCount = 0;
    int answeredCount = 0;

    for (int i = 0; i < totalQuestions; i++) {
      final int? answer = userAnswers[i];

      if (answer != null) {
        answeredCount++;

        final Map<String, dynamic> question =
        Map<String, dynamic>.from(questions[i]);

        final int correctAnswer =
            int.tryParse(
              question['correctAnswer']?.toString() ?? '',
            ) ?? -1;

        if (answer == correctAnswer) {
          correctCount++;
        }
      }
    }

    final int incorrectCount = answeredCount - correctCount;

    final int skippedCount =
        totalQuestions - answeredCount;

    final int percentage = totalQuestions == 0
        ? 0
        : ((correctCount / totalQuestions) * 100).round();

    // PASS MARK: 50%

    final bool isPassed =
        correctCount >= (totalQuestions / 2).ceil();

    // OPEN RESULT PAGE

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Page11(
          moduleNumber: widget.moduleNumber,
          scorePercentage: percentage,
          correctAnswers: correctCount,
          totalQuestions: totalQuestions,
          incorrectAnswers: incorrectCount,
          skippedQuestions: skippedCount,
          isPassed: isPassed,
          attemptNumber: attemptsUsed,
          userAnswers: List<int?>.from(userAnswers),
        ),
      ),
    );

    if (!mounted) return;

    // RETAKE

    if (result == 'retake') {
      if (attemptsUsed < 3) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Page10(
              key: UniqueKey(),
              moduleNumber: widget.moduleNumber,
              attemptNumber: attemptsUsed + 1,
            ),
          ),
        );
      } else {
        Navigator.pop(context, false);
      }

      return;
    }

    // BACK TO MODULE

    if (result == 'module') {
      Navigator.pop(context, isPassed);
      return;
    }

    isSubmitting = false;
  }

  // BUILD

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: CircularProgressIndicator(
            color: Colors.white,
          ),
        ),
      );
    }

    if (pageData == null || questions.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Quiz data not found',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    isLoading = true;
                  });
                  _loadQuizData();
                },
                child: Text(
                  'Retry',
                  style: GoogleFonts.poppins(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final question = questions[currentQuestion];

    final List<dynamic> options =
        question['options'] ?? [];

    final String quizTitle =
        'Module ${widget.moduleNumber} Quiz';

    final String pageTitle =
        pageData!['title']?.toString() ?? 'Quiz';

    final String nextButton =
        pageData!['nextButton']?.toString() ??
            'Next Question';

    final bool lastQuestion =
        currentQuestion == questions.length - 1;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            _header(pageTitle),

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: lightBg,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(
                          18,
                          18,
                          18,
                          8,
                        ),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        quizTitle,
                                        maxLines: 1,
                                        overflow:
                                        TextOverflow.ellipsis,
                                        style: GoogleFonts.poppins(
                                          fontSize: 22,
                                          fontWeight:
                                          FontWeight.w800,
                                          color: Colors.black,
                                          height: 1.1,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        'Question ${currentQuestion + 1} of ${questions.length}',
                                        style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight:
                                          FontWeight.w400,
                                          color: const Color(
                                            0xFF777A80,
                                          ),
                                          height: 1.1,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                _timerBox(),
                              ],
                            ),

                            const SizedBox(height: 12),

                            ClipRRect(
                              borderRadius:
                              BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: (currentQuestion + 1) /
                                    questions.length,
                                minHeight: 6,
                                backgroundColor:
                                const Color(0xFFE1E1E4),
                                valueColor:
                                const AlwaysStoppedAnimation<
                                    Color>(blue),
                              ),
                            ),

                            const SizedBox(height: 14),

                            _questionBox(
                              question['question']?.toString() ?? '',
                            ),

                            const SizedBox(height: 12),

                            Column(
                              children: List.generate(
                                options.length,
                                    (index) {
                                  return Padding(
                                    padding:
                                    const EdgeInsets.only(
                                      bottom: 7,
                                    ),
                                    child: _option(
                                      index,
                                      options[index].toString(),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    _bottomBar(
                      lastQuestion
                          ? 'Submit Quiz'
                          : nextButton,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HEADER

  Widget _header(String title) {
    return Container(
      width: double.infinity,
      height: 72,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 24,
              minHeight: 24,
            ),
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 22,
            ),
            onPressed: () {
              timer?.cancel();
              Navigator.pop(context, false);
            },
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1,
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

  // TIMER BOX

  Widget _timerBox() {
    return Container(
      width: 88,
      height: 38,
      decoration: BoxDecoration(
        color: timeUp
            ? const Color(0xFFFFE5E5)
            : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: timeUp
              ? Colors.red
              : const Color(0xFFD5D5D8),
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.access_time_outlined,
            color: timeUp
                ? Colors.red
                : const Color(0xFF666A70),
            size: 18,
          ),
          const SizedBox(width: 5),
          Text(
            timerText,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: timeUp ? Colors.red : Colors.black,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }

  // QUESTION BOX

  Widget _questionBox(String text) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: 105,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.left,
          style: GoogleFonts.poppins(
            fontSize: 16,
            height: 1.25,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF202124),
          ),
        ),
      ),
    );
  }

  // OPTION

  Widget _option(int index, String text) {
    final bool selected = selectedAnswer == index;

    return GestureDetector(
      onTap: timeUp || isSubmitting
          ? null
          : () {
        _handleOptionSelection(index);
      },
      child: Opacity(
        opacity: timeUp ? 0.55 : 1.0,
        child: Container(
          width: double.infinity,
          height: 58,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFFEAF5FD)
                : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected
                  ? blue
                  : const Color(0xFFD5D5D8),
              width: selected ? 2 : 1.2,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 21,
                height: 21,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected
                        ? blue
                        : const Color(0xFFD5D5D8),
                    width: 2,
                  ),
                ),
                child: selected
                    ? Center(
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: blue,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
                    : null,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  text,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    height: 1.2,
                    fontWeight: selected
                        ? FontWeight.w700
                        : FontWeight.w400,
                    color: selected
                        ? blue
                        : const Color(0xFF3E4146),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // BOTTOM BAR

  Widget _bottomBar(String buttonText) {
    return Container(
      height: 72,
      padding: const EdgeInsets.fromLTRB(
        18,
        8,
        18,
        8,
      ),
      decoration: const BoxDecoration(
        color: lightBg,
        border: Border(
          top: BorderSide(
            color: Color(0xFFE0E1E3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFD5D5D8),
                width: 1.5,
              ),
            ),
            child: const Icon(
              Icons.bookmark_border,
              size: 22,
              color: Color(0xFF777A80),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed:
                (selectedAnswer == null ||
                    timeUp ||
                    isSubmitting)
                    ? null
                    : _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue,
                  disabledBackgroundColor:
                  const Color(0xFF9BB5D5),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text(
                  buttonText,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
