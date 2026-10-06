import 'package:flutter/material.dart';

class AssignmentsPage extends StatelessWidget {
  const AssignmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text('Assignments'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [

          const Text(
            'My Assignments',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Track your assignments and submission status',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 20),

          assignmentCard(
            context,
            'Flutter Mini Project',
            'Due: 20 September',
            'Pending',
            Icons.phone_android,
            Colors.blue,
          ),

          const SizedBox(height: 15),

          assignmentCard(
            context,
            'Java OOP Assignment',
            'Due: 22 September',
            'Pending',
            Icons.code,
            Colors.orange,
          ),

          const SizedBox(height: 15),

          assignmentCard(
            context,
            'DBMS Record',
            'Submitted: 15 September',
            'Completed',
            Icons.storage,
            Colors.green,
          ),

          const SizedBox(height: 15),

          assignmentCard(
            context,
            'Software Testing Report',
            'Due: 25 September',
            'Pending',
            Icons.bug_report,
            Colors.purple,
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }

  static Widget assignmentCard(
      BuildContext context,
      String title,
      String date,
      String status,
      IconData icon,
      Color color,
      ) {
    final bool completed = status == 'Completed';

    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text(title),

              content: Text(
                '$date\n\n'
                    'Status: $status\n\n'
                    'You can update the assignment status here.',
              ),

              actions: [

                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Close'),
                ),

                if (!completed)
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Assignment marked as completed',
                          ),
                        ),
                      );
                    },
                    child: const Text('Mark Completed'),
                  ),
              ],
            );
          },
        );
      },

      child: Container(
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

        child: Row(
          children: [

            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(0.12),

              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    date,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),

                    decoration: BoxDecoration(
                      color: completed
                          ? Colors.green.withOpacity(0.12)
                          : Colors.orange.withOpacity(0.12),

                      borderRadius:
                      BorderRadius.circular(20),
                    ),

                    child: Text(
                      status,
                      style: TextStyle(
                        color: completed
                            ? Colors.green
                            : Colors.orange,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 17,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}