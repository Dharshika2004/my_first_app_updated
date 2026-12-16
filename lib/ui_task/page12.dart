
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
  static const Color blue = Color(0xFF004097);
  static const Color background = Color(0xFFF4F8FB);
  static const Color primaryText = Color(0xFF18181B);
  static const Color secondaryText = Color(0xFF71717A);
  static const Color green = Color(0xFF10B981);
  static const Color greenBg = Color(0xFFEAFBF3);
  static const Color red = Color(0xFFEF4444);
  static const Color redBg = Color(0xFFFFEEEE);

  int currentPage = 0;

  int? getUserAnswer(int index) {
    if (index >= widget.userAnswers.length) return null;

    final answer = widget.userAnswers[index];

    if (answer == null) return null;
    if (answer is int) return answer;

    return int.tryParse(answer.toString());
  }

  int getCorrectAnswer(Map<String, dynamic> question) {
    return int.tryParse(
      question['correctAnswer']?.toString() ?? '',
    ) ??
        -1;
  }

  Widget header() {
    return Container(
      height: 72,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Review Answers',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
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

  Widget answerOption({
    required String text,
    required bool isCorrect,
    required bool isWrong,
  }) {
    Color bg = Colors.white;
    Color textColor = primaryText;
    IconData? icon;

    if (isCorrect) {
      bg = greenBg;
      textColor = const Color(0xFF047857);
      icon = Icons.check;
    } else if (isWrong) {
      bg = redBg;
      textColor = red;
      icon = Icons.close;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        // Red and Green borders removed.
      ),
      child: Row(
        children: [
          if (icon != null)
            Icon(
              icon,
              color: isCorrect
                  ? const Color(0xFF047857)
                  : red,
              size: 17,
            )
          else
            const SizedBox(width: 17),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
          ),
          if (isCorrect)
            Text(
              'Correct',
              style: GoogleFonts.poppins(
                fontSize: 9,
                color: const Color(0xFF047857),
              ),
            )
          else if (isWrong)
            Text(
              'Your answer',
              style: GoogleFonts.poppins(
                fontSize: 9,
                color: red,
              ),
            ),
        ],
      ),
    );
  }

  Widget questionCard(
      Map<String, dynamic> question,
      int index,
      int total,
      ) {
    final List options = question['options'] ?? [];
    final int correctAnswer = getCorrectAnswer(question);
    final int? userAnswer = getUserAnswer(index);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'QUESTION ${index + 1} OF $total',
            style: GoogleFonts.poppins(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: secondaryText,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            question['question']?.toString() ?? '',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: primaryText,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          ...List.generate(options.length, (optionIndex) {
            final bool isCorrect = optionIndex == correctAnswer;

            final bool isWrong =
                userAnswer == optionIndex &&
                    userAnswer != correctAnswer;

            return answerOption(
              text: options[optionIndex].toString(),
              isCorrect: isCorrect,
              isWrong: isWrong,
            );
          }),
          if (userAnswer == null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Not answered',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  color: secondaryText,
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: loadUiData(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Text('Error: ${snapshot.error}'),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final data = snapshot.data!;
        final page10 =
        Map<String, dynamic>.from(data['page10'] ?? {});

        final List questions = page10['questions'] ?? [];

        if (questions.isEmpty) {
          return const Scaffold(
            body: Center(
              child: Text('No questions available'),
            ),
          );
        }

        final int totalPages = (questions.length / 3).ceil();
        final int startIndex = currentPage * 3;
        final int endIndex =
        (startIndex + 3).clamp(0, questions.length);

        return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Column(
              children: [
                header(),
                Expanded(
                  child: Container(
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
                            padding: const EdgeInsets.fromLTRB(
                              16, 16, 16, 8,
                            ),
                            child: Column(
                              children: List.generate(
                                endIndex - startIndex,
                                    (i) {
                                  final index = startIndex + i;

                                  final question =
                                  Map<String, dynamic>.from(
                                    questions[index],
                                  );

                                  return questionCard(
                                    question,
                                    index,
                                    questions.length,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            16, 8, 16, 16,
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children: List.generate(
                                  totalPages,
                                      (index) => Container(
                                    margin:
                                    const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    width:
                                    currentPage == index ? 20 : 7,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: currentPage == index
                                          ? blue
                                          : const Color(0xFFD4D4D8),
                                      borderRadius:
                                      BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (currentPage > 0) {
                                      setState(() {
                                        currentPage--;
                                      });
                                    } else {
                                      Navigator.pop(context);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: blue,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: const StadiumBorder(),
                                  ),
                                  child: Text(
                                    currentPage == 0
                                        ? 'Back to Results'
                                        : 'Previous',
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              if (currentPage < totalPages - 1) ...[
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  height: 42,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      setState(() {
                                        currentPage++;
                                      });
                                    },
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: blue,
                                      side: const BorderSide(
                                        color: blue,
                                      ),
                                      shape: const StadiumBorder(),
                                    ),
                                    child: Text(
                                      'Next',
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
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
}
