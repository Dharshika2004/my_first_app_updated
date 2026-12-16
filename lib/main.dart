
import 'package:flutter/material.dart';

import 'screens/page1_home.dart';
import 'screens/page2_empty_wishlist.dart';
import 'screens/explore_courses.dart';
import 'screens/page3_course_details.dart';
import 'screens/page4_saved_wishlist.dart';
import 'screens/notifications_screen.dart'
    hide EmptyNotificationsScreen;
import 'screens/empty_notifications_screen.dart';
import 'screens/verify_certificate_screen.dart';
import 'screens/certificate_screen.dart';
import 'screens/account_details_screen.dart';
import 'screens/login_screen.dart';
import 'screens/create_account_screen.dart';
import 'screens/my_certificates_screen.dart';

void main() {
  runApp(const CourseLearningApp());
}

class CourseLearningApp extends StatelessWidget {
  const CourseLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        fontFamily: 'Poppins',
        useMaterial3: true,
      ),

      home: const Page1Home(),

      routes: {
        '/home': (context) => const Page1Home(),

        '/empty-wishlist': (context) =>
        const Page2EmptyWishlist(),

        '/notifications': (context) =>
        const NotificationsScreen(),

        '/empty-notifications': (context) =>
        const EmptyNotificationsScreen(),

        '/course-details': (context) {
          final arguments =
              ModalRoute.of(context)?.settings.arguments;

          final String courseId =
          arguments is String ? arguments : '';

          return Page3CourseDetails(
            courseId: courseId,
          );
        },

        '/saved-wishlist': (context) =>
        const Page4SavedWishlist(),

        '/verify-certificate': (context) =>
        const VerifyCertificateScreen(),

        '/certificate': (context) =>
        const CertificateScreen(),

        '/account-details': (context) =>
        const AccountDetailsScreen(),

        '/login': (context) =>
        const LoginScreen(),

        '/create-account': (context) =>
        const CreateAccountScreen(),

        '/my-certificates': (context) =>
        const MyCertificatesScreen(),

      },
    );
  }
}
