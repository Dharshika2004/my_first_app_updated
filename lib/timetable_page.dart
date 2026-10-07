import 'package:flutter/material.dart';

class TimetablePage extends StatelessWidget {
  const TimetablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Timetable'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Weekly Timetable',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Your weekly class schedule',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 20),

          dayCard(
            'Monday',
            [
              ['09:00 AM', 'Flutter & Dart', 'Room 204'],
              ['11:00 AM', 'Java Programming', 'Room 105'],
              ['02:00 PM', 'Software Testing', 'Lab 2'],
            ],
          ),

          const SizedBox(height: 15),

          dayCard(
            'Tuesday',
            [
              ['09:00 AM', 'Database Management', 'Room 301'],
              ['11:00 AM', 'Java Programming', 'Room 105'],
              ['02:00 PM', 'Flutter & Dart', 'Lab 1'],
            ],
          ),

          const SizedBox(height: 15),

          dayCard(
            'Wednesday',
            [
              ['09:00 AM', 'Software Testing', 'Room 202'],
              ['11:00 AM', 'Database Management', 'Room 301'],
              ['02:00 PM', 'Flutter & Dart', 'Lab 1'],
            ],
          ),

          const SizedBox(height: 15),

          dayCard(
            'Thursday',
            [
              ['09:00 AM', 'Java Programming', 'Room 105'],
              ['11:00 AM', 'Flutter & Dart', 'Room 204'],
              ['02:00 PM', 'Project Work', 'Lab 3'],
            ],
          ),

          const SizedBox(height: 15),

          dayCard(
            'Friday',
            [
              ['09:00 AM', 'Database Management', 'Room 301'],
              ['11:00 AM', 'Software Testing', 'Room 202'],
              ['02:00 PM', 'Placement Training', 'Seminar Hall'],
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  static Widget dayCard(
      String day,
      List<List<String>> classes,
      ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            day,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),

          const SizedBox(height: 15),

          ...classes.map(
                (item) {
              return Padding(
                padding: const EdgeInsets.only(
                  bottom: 12,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 75,
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8EAF6),
                        borderRadius:
                        BorderRadius.circular(10),
                      ),
                      child: Text(
                        item[0],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            item[1],
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            item[2],
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),
                        ],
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
  }
}