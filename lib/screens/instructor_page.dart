
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InstructorPage extends StatefulWidget {
  const InstructorPage({super.key});

  @override
  State<InstructorPage> createState() => _InstructorPageState();
}

class _InstructorPageState extends State<InstructorPage> {
  final Set<int> _favouriteCourses = {};

  static const Color navy = Color(0xFF004097);
  static const Color appBg = Color(0xFFF4F8FB);
  static const Color primaryText = Color(0xFF18181B);
  static const Color secondaryText = Color(0xFF71717A);
  static const Color bodyText = Color(0xFF52525B);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            // Status bar space stays black
            SizedBox(
              height: MediaQuery.of(context).padding.top,
            ),

            _buildHeader(),

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: appBg,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildProfile(),
                      const SizedBox(height: 16),
                      _buildStats(),
                      const SizedBox(height: 20),
                      _buildAbout(),
                      const SizedBox(height: 20),
                      _buildCoursesTitle(),
                      const SizedBox(height: 12),
                      _buildCourseCard(
                        index: 0,
                        title: 'Strength Training Course',
                        image: 'assets/images/strength_training.png',
                      ),
                      const SizedBox(height: 12),
                      _buildCourseCard(
                        index: 1,
                        title: 'Personal Trainer Course',
                        image: 'assets/images/personal_trainer.png',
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
  }

  // App Header
  Widget _buildHeader() {
    return Container(
      height: 72,
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Row(
              children: [
                Icon(
                  Icons.arrow_back,
                  size: 20,
                  color: Colors.white,
                ),
                SizedBox(width: 12),
                Text(
                  'Instructor',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(
                Icons.notifications_none_rounded,
                size: 25,
                color: Colors.white,
              ),
              Positioned(
                right: 1,
                top: 1,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF22C55E),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Instructor Profile
  Widget _buildProfile() {
    return SizedBox(
      width: double.infinity,
      height: 144,
      child: Column(
        children: [
          ClipOval(
            child: Image.asset(
              'assets/images/strength_conditioning.png',
              width: 88,
              height: 88,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 88,
                  height: 88,
                  color: const Color(0xFFE0E7F0),
                  child: const Icon(
                    Icons.person,
                    size: 48,
                    color: navy,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Coach Vikram',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20,
              fontWeight: FontWeight.w600,
              height: 1.5,
              color: primaryText,
            ),
          ),
          const Text(
            'Strength & Conditioning Coach',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.5,
              color: secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  // Instructor Stats
  Widget _buildStats() {
    return Row(
      children: [
        Expanded(child: _buildStatCard('4.8', 'Rating')),
        const SizedBox(width: 12),
        Expanded(child: _buildStatCard('12,400+', 'Students')),
        const SizedBox(width: 12),
        Expanded(child: _buildStatCard('6', 'Courses')),
      ],
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Container(
      height: 70,
      padding: const EdgeInsets.all(8),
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
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 18,
                fontWeight: FontWeight.w600,
                height: 1.5,
                color: navy,
              ),
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              fontWeight: FontWeight.w400,
              height: 1.5,
              color: secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  // About Section
  Widget _buildAbout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: primaryText,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Vikram coaches athletes and aspiring trainers on strength, '
              'conditioning and safe lifting technique.',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.5,
            color: bodyText,
          ),
        ),
      ],
    );
  }

  // Courses Heading
  Widget _buildCoursesTitle() {
    return const Text(
      'Courses by Coach Vikram',
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
    );
  }

  // Course Cards
  Widget _buildCourseCard({
    required int index,
    required String title,
    required String image,
  }) {
    final bool isFavourite = _favouriteCourses.contains(index);

    return Container(
      width: double.infinity,
      height: 97,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              image,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 60,
                  height: 60,
                  color: const Color(0xFFE8EFF8),
                  child: const Icon(
                    Icons.fitness_center,
                    color: navy,
                    size: 28,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: primaryText,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isFavourite) {
                            _favouriteCourses.remove(index);
                          } else {
                            _favouriteCourses.add(index);
                          }
                        });
                      },
                      child: Icon(
                        isFavourite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        size: 20,
                        color: isFavourite
                            ? Colors.red
                            : secondaryText,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    _buildCourseInfo('Cost', '₹5,999'),
                    const SizedBox(width: 16),
                    _buildCourseInfo('Duration', '6 Months'),
                  ],
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/course-details',
                      );
                    },
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Know more',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: navy,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward,
                          size: 13,
                          color: navy,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: secondaryText,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: navy,
          ),
        ),
      ],
    );
  }
}
