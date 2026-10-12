import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'page10.dart';
import 'page12.dart';
import 'app_header.dart';

class Page11 extends StatefulWidget {
  final int moduleNumber;
  final int scorePercentage;
  final int correctAnswers;
  final int totalQuestions;
  final int incorrectAnswers;
  final int skippedQuestions;
  final bool isPassed;

  // Current attempt number.
  final int attemptNumber;

  // All answers from Page10.
  final List<int?> userAnswers;

  const Page11({
    super.key,
    required this.moduleNumber,
    required this.scorePercentage,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.incorrectAnswers,
    required this.skippedQuestions,
    required this.isPassed,
    required this.attemptNumber,
    this.userAnswers = const [],
  });

  @override
  State<Page11> createState() => _Page11State();
}

class _Page11State extends State<Page11> {
  static const Color blue = Color(0xFF0752A4);
  static const Color lightBg = Color(0xFFF3F8FC);

  late int currentAttempt;

  @override
  void initState() {
    super.initState();

    currentAttempt = widget.attemptNumber;

    if (currentAttempt > 3) {
      currentAttempt = 3;
    }

    if (currentAttempt < 1) {
      currentAttempt = 1;
    }
  }

  // ============================================================
  // PAGE 12
  // ============================================================

  void _goToPage12(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Page12(
          userAnswers:
          List<int?>.from(widget.userAnswers),
        ),
      ),
    );
  }

  // ============================================================
  // RETAKE
  // ============================================================

  void _retryQuiz(BuildContext context) {
    if (currentAttempt >= 3) {
      return;
    }

    // Page10 will create the next fresh attempt.
    Navigator.pop(
      context,
      'retake',
    );
  }

  // ============================================================
  // POPPINS
  // ============================================================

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

  // ============================================================
  // HEADER
  // ============================================================

  Widget _header(BuildContext context) {
    return Container(
      height: 72,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
      ),
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              Navigator.pop(context);
            },
            child: const SizedBox(
              width: 25,
              height: 40,
              child: Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
                size: 21,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Text(
            'Quiz',
            style: _poppins(
              size: 22,
              weight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const Spacer(),
          const AppNotificationButton(
            color: Colors.white,
            iconSize: 29,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // RESULT ICON
  // ============================================================

  Widget _resultIcon() {
    final Color iconColor = widget.isPassed
        ? const Color(0xFF35B77A)
        : const Color(0xFFD94B4B);

    return Container(
      width: 76,
      height: 76,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: iconColor,
          width: 2.5,
        ),
      ),
      child: Center(
        child: Icon(
          widget.isPassed
              ? Icons.check
              : Icons.close,
          color: iconColor,
          size: 40,
        ),
      ),
    );
  }

  // ============================================================
  // SCORE CARD
  // ============================================================

  Widget _scoreCard() {
    return Container(
      width: double.infinity,
      height: 94,
      padding: const EdgeInsets.symmetric(
        horizontal: 23,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Your Score',
                  style: _poppins(
                    size: 15,
                    weight: FontWeight.w500,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
              Text(
                '${widget.scorePercentage}%',
                style: _poppins(
                  size: 27,
                  weight: FontWeight.w700,
                  color: widget.isPassed
                      ? const Color(0xFF35B77A)
                      : const Color(0xFFD94B4B),
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${widget.correctAnswers} / ${widget.totalQuestions} Correct',
                  style: _poppins(
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                'Required: 50% (5/${widget.totalQuestions})',
                style: _poppins(
                  size: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SUMMARY ROW
  // ============================================================

  Widget _summaryRow({
    required IconData icon,
    required Color iconColor,
    required String title,
    required int value,
    required bool divider,
  }) {
    return SizedBox(
      height: 39,
      child: Container(
        decoration: divider
            ? const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Color(0xFFE8E8E8),
              width: 1,
            ),
          ),
        )
            : null,
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: iconColor,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Text(
                title,
                style: _poppins(
                  size: 14,
                  weight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
            ),
            Text(
              '$value',
              style: _poppins(
                size: 15,
                weight: FontWeight.w600,
                color: iconColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // QUIZ SUMMARY
  // ============================================================

  Widget _quizSummary() {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          'QUIZ SUMMARY',
          style: _poppins(
            size: 15,
            weight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          height: 118,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
            BorderRadius.circular(17),
            boxShadow: [
              BoxShadow(
                color:
                Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              _summaryRow(
                icon: Icons.check,
                iconColor:
                const Color(0xFF35B77A),
                title: 'Correct Answers',
                value:
                widget.correctAnswers,
                divider: true,
              ),
              _summaryRow(
                icon: Icons.close,
                iconColor:
                const Color(0xFFD94B4B),
                title: 'Incorrect Answers',
                value:
                widget.incorrectAnswers,
                divider: true,
              ),
              _summaryRow(
                icon: Icons.remove,
                iconColor:
                Colors.grey.shade600,
                title: 'Skipped Questions',
                value:
                widget.skippedQuestions,
                divider: false,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ============================================================
  // ATTEMPTS
  // ============================================================

  Widget _attempts() {
    if (currentAttempt >= 3) {
      return const SizedBox.shrink();
    }

    final int remaining =
        3 - currentAttempt;

    return Row(
      mainAxisAlignment:
      MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.info_outline,
          size: 19,
          color: Color(0xFFC98228),
        ),
        const SizedBox(width: 7),
        Text(
          remaining == 1
              ? 'You have 1 attempt remaining'
              : 'You have $remaining attempts remaining',
          style: _poppins(
            size: 13,
            weight: FontWeight.w600,
            color: const Color(0xFFC98228),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // PRIMARY BUTTON
  // ============================================================

  Widget _primaryButton(
      BuildContext context) {
    final bool lastAttempt =
        currentAttempt >= 3;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () {
          if (widget.isPassed) {
            _goToPage12(context);
          } else if (lastAttempt) {
            Navigator.pop(
              context,
              'module',
            );
          } else {
            _retryQuiz(context);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: blue,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(27),
          ),
        ),
        child: Text(
          widget.isPassed
              ? 'Continue'
              : lastAttempt
              ? 'Back to Module'
              : 'Retake Quiz',
          style: _poppins(
            size: 16,
            weight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // REVIEW BUTTON
  // ============================================================

  Widget _reviewButton(
      BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () {
          _goToPage12(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(27),
          ),
        ),
        child: Text(
          'Review Answers',
          style: _poppins(
            size: 16,
            weight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // BACK TO MODULE
  // ============================================================

  Widget _backToModule(
      BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.pop(
          context,
          'module',
        );
      },
      child: Text(
        'Back to Module',
        style: _poppins(
          size: 14,
          weight: FontWeight.w500,
          color: Colors.grey.shade700,
        ).copyWith(
          decoration:
          TextDecoration.underline,
          decorationThickness: 1.2,
        ),
      ),
    );
  }

  // ============================================================
  // FIXED CONTENT
  // ============================================================

  Widget _fixedContent(
      BuildContext context) {
    return Container(
      width: 390,
      height: 760,
      decoration: const BoxDecoration(
        color: lightBg,
        borderRadius:
        BorderRadius.vertical(
          top: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
        30,
        36,
        30,
        22,
      ),
      child: Column(
        children: [
          _resultIcon(),

          const SizedBox(height: 17),

          Text(
            widget.isPassed
                ? 'Quiz Passed!'
                : 'Quiz Not Passed',
            textAlign: TextAlign.center,
            style: _poppins(
              size: 24,
              weight: FontWeight.w700,
              color: widget.isPassed
                  ? const Color(0xFF35B77A)
                  : const Color(0xFFD94B4B),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            widget.isPassed
                ? 'Congratulations! You have passed the quiz'
                : 'You did not meet the minimum criteria',
            textAlign: TextAlign.center,
            style: _poppins(
              size: 14,
              color: Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: 20),

          _scoreCard(),

          const SizedBox(height: 20),

          _quizSummary(),

          const Spacer(),

          _attempts(),

          const SizedBox(height: 16),

          _primaryButton(context),

          const SizedBox(height: 12),

          _reviewButton(context),

          const SizedBox(height: 14),

          _backToModule(context),
        ],
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _header(context),

            Expanded(
              child: LayoutBuilder(
                builder: (
                    context,
                    constraints,
                    ) {
                  return Center(
                    child: FittedBox(
                      fit: BoxFit.contain,
                      alignment:
                      Alignment.topCenter,
                      child:
                      _fixedContent(context),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}