
import 'package:flutter/material.dart';

class ExploreCourses extends StatelessWidget {
  const ExploreCourses({super.key});

  static const Color navy = Color(0xFF004097);
  static const Color pageColor = Color(0xFFF4F8FB);

  final List<Map<String, String>> courses = const [
    {
      'title': 'Introduction to Strength Training',
      'subtitle': 'Learn strength and conditioning fundamentals',
      'image': 'assets/images/strength training course.png',
      'price': '₹5,999',
      'id': 'strength_training',
    },
    {
      'title': 'Master Nutrition',
      'subtitle': 'Understand nutrition and healthy lifestyle',
      'image': 'assets/images/master nutrition.png',
      'price': '₹4,999',
      'id': 'master_nutrition',
    },
    {
      'title': 'Fitness Therapy',
      'subtitle': 'Learn fitness therapy techniques',
      'image': 'assets/images/fitness_therapy.png',
      'price': '₹3,999',
      'id': 'fitness_therapy',
    },
    {
      'title': 'Strength & Conditioning',
      'subtitle': 'Improve athletic performance',
      'image': 'assets/images/strength_conditioning.png',
      'price': '₹5,499',
      'id': 'strength_conditioning',
    },
    {
      'title': 'Personal Trainer',
      'subtitle': 'Build your professional training skills',
      'image': 'assets/images/personal_trainer.png',
      'price': '₹4,499',
      'id': 'personal_trainer',
    },
  ];

  void openCourse(BuildContext context, String courseId) {
    Navigator.pushNamed(
      context,
      '/course-details',
      arguments: courseId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageColor,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Explore Courses',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text(
              'Find your next course',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF18181B),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Explore courses and improve your skills.',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                color: Color(0xFF71717A),
              ),
            ),
            const SizedBox(height: 20),
            ...courses.map((course) {
              return GestureDetector(
                onTap: () => openCourse(context, course['id']!),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: const Color(0xFFE4E7EC),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(15),
                        ),
                        child: Image.asset(
                          course['image']!,
                          height: 155,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 155,
                              width: double.infinity,
                              color: const Color(0xFFE4EDFA),
                              child: const Icon(
                                Icons.fitness_center,
                                size: 45,
                                color: navy,
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              course['title']!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF18181B),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              course['subtitle']!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10,
                                color: Color(0xFF71717A),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Text(
                                  course['price']!,
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: navy,
                                  ),
                                ),
                                const Spacer(),
                                const Text(
                                  'View Course',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: navy,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.arrow_forward,
                                  size: 15,
                                  color: navy,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
