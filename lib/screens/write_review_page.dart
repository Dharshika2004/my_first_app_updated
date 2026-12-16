
import 'package:flutter/material.dart';

class WriteReviewPage extends StatefulWidget {
  const WriteReviewPage({super.key});

  @override
  State<WriteReviewPage> createState() =>
      _WriteReviewPageState();
}

class _WriteReviewPageState extends State<WriteReviewPage> {
  static const Color navy = Color(0xFF004097);
  static const Color background = Color(0xFFF4F8FB);
  static const Color headingColor = Color(0xFF18181B);
  static const Color bodyColor = Color(0xFF52525B);
  static const Color mutedColor = Color(0xFF71717A);

  int selectedRating = 4;

  final TextEditingController reviewController =
  TextEditingController(
    text:
    'The lessons were easy to follow and the worksheets helped me apply each topic.',
  );

  @override
  void dispose() {
    reviewController.dispose();
    super.dispose();
  }

  void _submitReview() {
    if (reviewController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please write your review'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Review submitted successfully'),
      ),
    );

    Navigator.pop(context);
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
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    24,
                    20,
                    32,
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      _buildCourseTitle(),

                      const SizedBox(height: 16),

                      _buildRatingSection(),

                      const SizedBox(height: 16),

                      _buildReviewSection(),

                      const SizedBox(height: 262),

                      _buildSubmitButton(),
                    ],
                  ),
                ),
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
      width: double.infinity,
      height: 72,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      color: Colors.black,
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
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
                width: 105,
                child: Text(
                  'Write a Review',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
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

  // COURSE TITLE

  Widget _buildCourseTitle() {
    return const SizedBox(
      width: double.infinity,
      height: 27,
      child: Text(
        'Introduction to Strength & Training',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 18,
          height: 1.5,
          fontWeight: FontWeight.w600,
          color: headingColor,
        ),
      ),
    );
  }

  // RATING SECTION

  Widget _buildRatingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 193,
          height: 18,
          child: Text(
            'How would you rate this course?',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              height: 1.5,
              fontWeight: FontWeight.w400,
              color: bodyColor,
            ),
          ),
        ),

        const SizedBox(height: 8),

        SizedBox(
          height: 36,
          child: Row(
            children: List.generate(
              5,
                  (index) {
                final isSelected =
                    index < selectedRating;

                return Padding(
                  padding: EdgeInsets.only(
                    right: index == 4 ? 0 : 8,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedRating = index + 1;
                      });
                    },
                    child: Icon(
                      Icons.star,
                      size: 36,
                      color: isSelected
                          ? const Color(0xFFFFB800)
                          : const Color(0xFFE4E4E7),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  // YOUR REVIEW SECTION

  Widget _buildReviewSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 75,
          height: 18,
          child: Text(
            'Your Review',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              height: 1.5,
              fontWeight: FontWeight.w600,
              color: headingColor,
            ),
          ),
        ),

        const SizedBox(height: 4),

        Container(
          width: double.infinity,
          height: 160,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: navy,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: reviewController,
            maxLength: 500,
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              height: 1.5,
              fontWeight: FontWeight.w400,
              color: headingColor,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              counterText: '',
              contentPadding: EdgeInsets.zero,
              isDense: true,
            ),
            onChanged: (value) {
              setState(() {});
            },
          ),
        ),

        const SizedBox(height: 4),

        Align(
          alignment: Alignment.centerRight,
          child: Text(
            '${reviewController.text.length} / 500 characters',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              height: 1.5,
              fontWeight: FontWeight.w400,
              color: mutedColor,
            ),
          ),
        ),
      ],
    );
  }

  // SUBMIT REVIEW BUTTON

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _submitReview,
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
          'Submit Review',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            height: 1.5,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
