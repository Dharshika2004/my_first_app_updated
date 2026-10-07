
import 'package:flutter/material.dart';

import 'screens/page1_home.dart';
import 'screens/page2_empty_wishlist.dart';
import 'screens/page3_course_details.dart';
import 'screens/page4_saved_wishlist.dart';
import 'screens/notifications_screen.dart';
import 'screens/verify_certificate_screen.dart';
import 'screens/certificate_screen.dart';
import 'screens/account_details_screen.dart';
import 'screens/login_screen.dart';
import 'screens/create_account_screen.dart';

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
// HOME
'/home': (context) =>
const Page1Home(),

// EMPTY WISHLIST
'/empty-wishlist': (context) =>
const Page2EmptyWishlist(),

// NOTIFICATIONS
'/notifications': (context) =>
const NotificationsScreen(),

// COURSE DETAILS
'/course-details': (context) {
final arguments =
ModalRoute.of(context)?.settings.arguments;

String courseId = '';

if (arguments is String) {
courseId = arguments;
}

return Page3CourseDetails(
courseId: courseId,
);
},

// SAVED WISHLIST
'/saved-wishlist': (context) =>
const Page4SavedWishlist(),

// VERIFY CERTIFICATE
'/verify-certificate': (context) =>
const VerifyCertificateScreen(),

// CERTIFICATE
'/certificate': (context) =>
const CertificateScreen(),

// ACCOUNT DETAILS
'/account-details': (context) =>
const AccountDetailsScreen(),

// LOGIN
'/login': (context) =>
const LoginScreen(),

// CREATE ACCOUNT
'/create-account': (context) =>
const CreateAccountScreen(),
},
);
}
}
