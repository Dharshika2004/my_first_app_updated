
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'ui_loader.dart';

class LockedExamModeScreen extends StatefulWidget {
  const LockedExamModeScreen({super.key});

  @override
  State<LockedExamModeScreen> createState() =>
      _LockedExamModeScreenState();
}

class _LockedExamModeScreenState extends State<LockedExamModeScreen> {
  static const Color blue = Color(0xFF004097);
  static const Color bg = Color(0xFFF4F8FB);
  static const Color dark = Color(0xFF18181B);
  static const Color grey = Color(0xFF71717A);
  static const Color red = Color(0xFFEF4444);
  static const Color green = Color(0xFF10B981);

  final PageController pageController = PageController();

  List<Map<String, dynamic>> questions = [];
  Map<String, dynamic> examData = {};

  final Map<int, int> answers = {};
  final Set<int> visitedQuestions = {0};

  Timer? timer;
  int currentQuestion = 0;
  int remainingSeconds = 2700;

  bool loading = true;
  bool timeUp = false;

  @override
  void initState() {
    super.initState();
    loadExam();
  }

  @override
  void dispose() {
    timer?.cancel();
    pageController.dispose();
    super.dispose();
  }

  Future<void> loadExam() async {
    try {
      final data = await loadUiData();
      final exam = Map<String, dynamic>.from(data['lockedExam'] ?? {});
      final rawQuestions = exam['questions'] as List? ?? [];

      if (rawQuestions.isEmpty) {
        throw Exception('No exam questions found in JSON.');
      }

      if (!mounted) return;

      setState(() {
        examData = exam;
        questions = rawQuestions
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
        remainingSeconds =
            (exam['durationSeconds'] as num?)?.toInt() ?? 2700;
        loading = false;
      });

      startTimer();
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Exam loading error: $e')),
      );
    }
  }

  void startTimer() {
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted || timeUp) {
        t.cancel();
        return;
      }

      if (remainingSeconds <= 1) {
        t.cancel();
        setState(() {
          remainingSeconds = 0;
          timeUp = true;
        });
        showTimeUpDialog();
      } else {
        setState(() => remainingSeconds--);
      }
    });
  }

  String get timerText {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  int get answeredCount => answers.length;

  int get correctCount {
    int count = 0;

    for (int i = 0; i < questions.length; i++) {
      final correct =
          (questions[i]['correctAnswer'] as num?)?.toInt() ?? -1;

      if (answers[i] == correct) count++;
    }

    return count;
  }

  int get incorrectCount => answers.length - correctCount;

  int get skippedCount => questions.length - answers.length;

  bool get canSubmit => answers.length == questions.length;

  void onPageChanged(int index) {
    setState(() {
      currentQuestion = index;
      visitedQuestions.add(index);
    });
  }

  void goToQuestion(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void selectAnswer(int optionIndex) {
    if (timeUp) return;

    setState(() {
      answers[currentQuestion] = optionIndex;
    });
  }

  void showSubmitConfirmation() {
    if (!canSubmit || timeUp) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFF4F4F5),
                  ),
                  child: const Icon(
                    Icons.error_outline,
                    color: blue,
                    size: 26,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Submit your exam?',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: dark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'You answered $answeredCount of ${questions.length} questions. You can’t change your answers after submitting.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: const Color(0xFF52525B),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      submitExam();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'Submit Exam',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: blue,
                      side: const BorderSide(color: blue, width: 1.5),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'Keep Reviewing',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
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

  void submitExam() {
    timer?.cancel();

    final int passMark =
        (examData['passMark'] as num?)?.toInt() ?? 18;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ExamResultScreen(
          score: correctCount,
          total: questions.length,
          incorrect: incorrectCount,
          skipped: skippedCount,
          passed: correctCount >= passMark,
          onRetake: () {
            Navigator.pop(context);
            retryExam();
          },
          onBackToCourse: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void showTimeUpDialog() {
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.timer_off_outlined,
                  color: red,
                  size: 48,
                ),
                const SizedBox(height: 12),
                Text(
                  'Time is up!',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your exam time has ended. You can retry the exam.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: grey,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      retryExam();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                    ),
                    child: const Text('Retry Exam'),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    Navigator.pop(context);
                  },
                  child: const Text('Back to Course'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void retryExam() {
    timer?.cancel();

    setState(() {
      answers.clear();
      visitedQuestions
        ..clear()
        ..add(0);
      currentQuestion = 0;
      remainingSeconds =
          (examData['durationSeconds'] as num?)?.toInt() ?? 2700;
      timeUp = false;
    });

    pageController.jumpToPage(0);
    startTimer();
  }

  Widget header() {
    return Container(
      height: 72,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (timeUp) {
                Navigator.pop(context);
              } else {
                showExitDialog();
              }
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Exam',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.5,
              ),
            ),
          ),
          const Icon(
            Icons.notifications_none,
            size: 24,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  void showExitDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Leave Exam?'),
          content: const Text(
            'Leaving this screen will end your current attempt.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Stay'),
            ),
            TextButton(
              onPressed: () {
                timer?.cancel();
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text('Leave'),
            ),
          ],
        );
      },
    );
  }

  Widget warningBanner() {
    return Container(
      height: 42,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: red,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            color: Colors.white,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            'Locked Exam Mode — Do not switch apps',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget statusRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Row(
        children: [
          Container(
            height: 23,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF2F2),
              borderRadius: BorderRadius.circular(30),
            ),
            alignment: Alignment.center,
            child: Text(
              'Proctor Active',
              style: GoogleFonts.poppins(
                color: red,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Spacer(),
          const Icon(Icons.access_time, size: 15, color: dark),
          const SizedBox(width: 5),
          Text(
            timerText,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: dark,
            ),
          ),
        ],
      ),
    );
  }

  Widget questionCard(int index) {
    final question = questions[index];
    final List options = question['options'] ?? [];
    final int? selectedAnswer = answers[index];

    return Container(
      width: 350,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'QUESTION ${index + 1} OF ${questions.length}',
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
              color: grey,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            question['question']?.toString() ?? '',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: dark,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(options.length, (optionIndex) {
            final bool selected = selectedAnswer == optionIndex;

            return GestureDetector(
              onTap: () => selectAnswer(optionIndex),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 62),
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: selected ? blue : const Color(0xFFD4D4D8),
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selected ? blue : const Color(0xFFD4D4D8),
                          width: 1.5,
                        ),
                        color: selected ? blue : Colors.white,
                      ),
                      child: selected
                          ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 13,
                      )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        options[optionIndex].toString(),
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: dark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // CENTERED, SLIDING ANSWER TRACKER
  Widget answerTracker() {
    const int visibleDots = 5;

    final int total = questions.length;
    final double dotSize = 9;
    final double dotSpacing = 13;

    // Current question is kept near the center of the visible window.
    final int halfWindow = visibleDots ~/ 2;
    int startIndex = currentQuestion - halfWindow;

    if (startIndex < 0) startIndex = 0;

    final int maxStart = (total - visibleDots).clamp(0, total);
    if (startIndex > maxStart) startIndex = maxStart;

    final int visibleCount =
    (total - startIndex).clamp(0, visibleDots);

    return Container(
      width: 350,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Answer Tracker',
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: grey,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Fixed center window. Dots slide inside this area.
          SizedBox(
            height: 22,
            width: 145,
            child: ClipRect(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                transitionBuilder: (child, animation) {
                  final slide = Tween<Offset>(
                    begin: const Offset(0.25, 0),
                    end: Offset.zero,
                  ).animate(animation);

                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: slide,
                      child: child,
                    ),
                  );
                },
                child: Row(
                  key: ValueKey(startIndex),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(visibleCount, (i) {
                    final int index = startIndex + i;
                    final bool isCurrent = currentQuestion == index;
                    final bool isAnswered = answers.containsKey(index);

                    return GestureDetector(
                      onTap: () => goToQuestion(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: isCurrent ? 12 : dotSize,
                        height: isCurrent ? 12 : dotSize,
                        margin: EdgeInsets.symmetric(
                          horizontal: dotSpacing / 2,
                        ),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isAnswered ? blue : const Color(0xFFD4D4D8),
                          border: isCurrent
                              ? Border.all(
                            color: blue,
                            width: 2,
                          )
                              : null,
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget footer() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Column(
        children: [
          Text(
            'Leaving this screen immediately forfeits your attempt.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: red,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 350,
            height: 48,
            child: ElevatedButton(
              onPressed: canSubmit && !timeUp
                  ? showSubmitConfirmation
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                disabledBackgroundColor: const Color(0xFFA1A1AA),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white,
                elevation: 0,
                shape: const StadiumBorder(),
              ),
              child: Text(
                'Submit Exam',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: Text('No exam questions available')),
      );
    }

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            header(),
            warningBanner(),
            statusRow(),

            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: questions.length,
                onPageChanged: onPageChanged,
                itemBuilder: (context, index) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                    child: questionCard(index),
                  );
                },
              ),
            ),

            // Tracker appears only once, outside PageView.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: answerTracker(),
            ),

            footer(),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------
// EXAM RESULT SCREEN
// ------------------------------------------------------

class ExamResultScreen extends StatelessWidget {
  final int score;
  final int total;
  final int incorrect;
  final int skipped;
  final bool passed;
  final VoidCallback onRetake;
  final VoidCallback onBackToCourse;

  const ExamResultScreen({
    super.key,
    required this.score,
    required this.total,
    required this.incorrect,
    required this.skipped,
    required this.passed,
    required this.onRetake,
    required this.onBackToCourse,
  });

  static const Color blue = Color(0xFF004097);
  static const Color green = Color(0xFF10B981);
  static const Color red = Color(0xFFEF4444);

  @override
  Widget build(BuildContext context) {
    final int percentage = total == 0 ? 0 : (score * 100 / total).round();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: passed
                      ? const Color(0xFFEAFBF3)
                      : const Color(0xFFFFEEEE),
                ),
                child: Icon(
                  passed ? Icons.check : Icons.close,
                  color: passed ? green : red,
                  size: 30,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                passed ? 'Exam Passed' : 'Exam Not Passed',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: passed ? green : red,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                passed
                    ? 'Congratulations! You passed the exam.'
                    : 'You can retake the exam when you’re ready.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: const Color(0xFF71717A),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x08000000),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Your Score',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: const Color(0xFF71717A),
                          ),
                        ),
                        Text(
                          '$percentage%',
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: passed ? green : red,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$score / $total Correct',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF18181B),
                          ),
                        ),
                        Text(
                          'Required: 60% (18/30)',
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            color: const Color(0xFF71717A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'SUMMARY',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF18181B),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    summaryRow(
                      icon: Icons.check,
                      color: green,
                      label: 'Correct Answers',
                      value: score,
                    ),
                    const SizedBox(height: 12),
                    summaryRow(
                      icon: Icons.close,
                      color: red,
                      label: 'Incorrect Answers',
                      value: incorrect,
                    ),
                    const SizedBox(height: 12),
                    summaryRow(
                      icon: Icons.remove,
                      color: const Color(0xFF71717A),
                      label: 'Skipped Questions',
                      value: skipped,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: onRetake,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    'Retake Exam',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: onBackToCourse,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: blue,
                    side: const BorderSide(color: blue),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    'Back to Course',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget summaryRow({
    required IconData icon,
    required Color color,
    required String label,
    required int value,
  }) {
    return Row(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: const Color(0xFF18181B),
            ),
          ),
        ),
        Text(
          '$value',
          style: GoogleFonts.poppins(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF18181B),
          ),
        ),
      ],
    );
  }
}
