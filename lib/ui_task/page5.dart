
import 'package:flutter/material.dart';

import 'ui_loader.dart';
import 'page6.dart';
import 'app_header.dart';

class Page5 extends StatefulWidget {
const Page5({super.key});

@override
State<Page5> createState() => _Page5State();
}

class _Page5State extends State<Page5> {
final Future<Map<String, dynamic>> page5Future = loadUiData();

final Set<int> likedCourses = {};

@override
Widget build(BuildContext context) {
return FutureBuilder<Map<String, dynamic>>(
future: page5Future,
builder: (context, snapshot) {
// ==========================================================
// LOADING
// ==========================================================

if (snapshot.connectionState == ConnectionState.waiting) {
return const Scaffold(
backgroundColor: Colors.black,
body: Center(
child: CircularProgressIndicator(),
),
);
}

// ==========================================================
// ERROR
// ==========================================================

if (snapshot.hasError) {
return Scaffold(
backgroundColor: Colors.black,
body: Center(
child: Padding(
padding: const EdgeInsets.all(20),
child: Text(
'Error: ${snapshot.error}',
textAlign: TextAlign.center,
style: const TextStyle(
color: Colors.white,
fontSize: 14,
fontWeight: FontWeight.w700,
),
),
),
),
);
}

// ==========================================================
// NO DATA
// ==========================================================

if (!snapshot.hasData) {
return const Scaffold(
backgroundColor: Colors.black,
body: Center(
child: Text(
'No data found',
style: TextStyle(
color: Colors.white,
fontSize: 14,
fontWeight: FontWeight.w700,
),
),
),
);
}

final Map<String, dynamic> data = snapshot.data!;

// ==========================================================
// PAGE 5 DATA FROM JSON
// ==========================================================

final Map<String, dynamic> page5 =
data['page5'] is Map
? Map<String, dynamic>.from(data['page5'])
    : {};

// ==========================================================
// COURSES
// ==========================================================

final List courses = page5['courses'] is List
? List<dynamic>.from(page5['courses'])
    : [];

return Scaffold(
backgroundColor: Colors.black,
body: SafeArea(
child: Column(
children: [
// ==================================================
// COMMON APP HEADER
// PROFILE ENABLED ONLY FOR PAGE 5
// ==================================================

const AppHeader(
title: 'Fitness',
showBackButton: false,
showProfileButton: true,
height: 84,
titleSize: 23,
titleColor: Colors.white,
notificationColor: Colors.white,
backgroundColor: Colors.transparent,
),

// ==================================================
// BODY
// ==================================================

Expanded(
child: Container(
width: double.infinity,
decoration: const BoxDecoration(
color: Color(0xFFF8F9FC),
borderRadius: BorderRadius.only(
topLeft: Radius.circular(30),
topRight: Radius.circular(30),
),
),
child: Padding(
padding: const EdgeInsets.fromLTRB(
18,
17,
18,
7,
),
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
// ==================================================
// TITLE
// ==================================================

Row(
children: [
Expanded(
child: Text(
page5['title']?.toString() ??
'Fitness',
style: const TextStyle(
fontSize: 21,
fontWeight: FontWeight.w900,
color: Color(0xFF111111),
),
),
),

Container(
padding:
const EdgeInsets.symmetric(
horizontal: 12,
vertical: 5,
),
decoration: BoxDecoration(
color: const Color(0xFFDCEBFF),
borderRadius:
BorderRadius.circular(20),
),
child: Text(
page5['courseCount']?.toString() ??
'${courses.length} Courses',
style: const TextStyle(
fontSize: 14,
fontWeight: FontWeight.w800,
color: Color(0xFF111111),
),
),
),
],
),

const SizedBox(height: 6),

// ==================================================
// DESCRIPTION
// ==================================================

Text(
page5['description']?.toString() ?? '',
maxLines: 2,
overflow: TextOverflow.ellipsis,
style: const TextStyle(
fontSize: 14,
height: 1.3,
fontWeight: FontWeight.w600,
color: Color(0xFF252525),
),
),

const SizedBox(height: 8),

// ==================================================
// COURSES
// ==================================================

Expanded(
child: Padding(
padding: const EdgeInsets.only(
bottom: 10,
),
child: Column(
children: List.generate(
courses.length,
(index) {
return Expanded(
child: Padding(
padding: EdgeInsets.only(
bottom:
index ==
courses.length - 1
? 0
    : 6,
),
child: _courseCard(
index: index,
course: courses[index],
costLabel: 'Cost',
durationLabel: 'Duration',
currencySymbol: '₹',
knowMoreLabel: 'Know More',
),
),
);
},
),
),
),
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
},
);
}

// ================================================================
// COURSE CARD
// ================================================================

Widget _courseCard({
required int index,
required dynamic course,
required String costLabel,
required String durationLabel,
required String currencySymbol,
required String knowMoreLabel,
}) {
final bool isLiked = likedCourses.contains(index);

final Map<String, dynamic> courseData =
course is Map
? Map<String, dynamic>.from(course)
    : {};

// ================================================================
// JSON NAME
// ================================================================

final String name =
courseData['name']?.toString() ??
courseData['title']?.toString() ??
'';

// ================================================================
// JSON COST
// ================================================================

final String cost =
courseData['cost']?.toString() ?? '';

// ================================================================
// JSON DURATION
// ================================================================

final String duration =
courseData['duration']?.toString() ?? '';

// ================================================================
// JSON IMAGE
// ================================================================

final String image =
courseData['image']?.toString() ?? '';

return _CourseClickAnimation(
onTap: () {
// EVERY KNOW MORE -> PAGE 6
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => Page6(
course: courseData,
),
),
);
},
child: Container(
width: double.infinity,
padding: const EdgeInsets.symmetric(
horizontal: 10,
vertical: 6,
),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(10),
border: Border.all(
color: const Color(0xFFD8D8D8),
width: 0.8,
),
boxShadow: const [
BoxShadow(
color: Color(0x12000000),
blurRadius: 5,
offset: Offset(0, 2),
),
],
),
child: Column(
children: [
// ========================================================
// TOP
// ========================================================

Expanded(
child: Row(
crossAxisAlignment:
CrossAxisAlignment.center,
children: [
// IMAGE
SizedBox(
width: 50,
height: 50,
child: Image.asset(
image,
fit: BoxFit.contain,
errorBuilder:
(context, error, stackTrace) {
return const Icon(
Icons.fitness_center,
size: 28,
color: Color(0xFF4055B5),
);
},
),
),

const SizedBox(width: 10),

// NAME
Expanded(
child: Text(
name,
maxLines: 2,
overflow: TextOverflow.ellipsis,
style: const TextStyle(
fontSize: 14,
height: 1.15,
fontWeight: FontWeight.w900,
color: Color(0xFF111111),
),
),
),

const SizedBox(width: 5),

// HEART
GestureDetector(
onTap: () {
setState(() {
if (isLiked) {
likedCourses.remove(index);
} else {
likedCourses.add(index);
}
});
},
child: AnimatedSwitcher(
duration:
const Duration(milliseconds: 250),
transitionBuilder:
(child, animation) {
return ScaleTransition(
scale: animation,
child: child,
);
},
child: Icon(
isLiked
? Icons.favorite
    : Icons.favorite_border,
key: ValueKey(isLiked),
size: 20,
color: isLiked
? Colors.red
    : const Color(0xFF333333),
),
),
),
],
),
),

const SizedBox(height: 2),

// ========================================================
// BOTTOM
// ========================================================

Row(
crossAxisAlignment:
CrossAxisAlignment.end,
children: [
// ====================================================
// COST
// ====================================================

Expanded(
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Text(
costLabel,
style: const TextStyle(
fontSize: 11,
fontWeight: FontWeight.w700,
color: Color(0xFF303030),
),
),

const SizedBox(height: 1),

Text(
cost.isEmpty
? '-'
    : '$currencySymbol$cost',
style: const TextStyle(
fontSize: 14,
fontWeight: FontWeight.w900,
color: Color(0xFF30469D),
),
),
],
),
),

// ====================================================
// DURATION
// ====================================================

Expanded(
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Text(
durationLabel,
style: const TextStyle(
fontSize: 11,
fontWeight: FontWeight.w700,
color: Color(0xFF303030),
),
),

const SizedBox(height: 1),

Text(
duration.isEmpty
? '-'
    : duration,
style: const TextStyle(
fontSize: 14,
fontWeight: FontWeight.w900,
color: Color(0xFF30469D),
),
),
],
),
),

// ====================================================
// KNOW MORE
// TEXT + ARROW BOTH BLUE
// ====================================================

Row(
mainAxisSize: MainAxisSize.min,
children: [
Text(
knowMoreLabel,
style: const TextStyle(
fontSize: 11,
fontWeight: FontWeight.w800,
color: Color(0xFF30469D),
),
),

const SizedBox(width: 3),

const Icon(
Icons.arrow_forward_ios,
size: 9,
color: Color(0xFF30469D),
),
],
),
],
),
],
),
),
);
}
}

// ================================================================
// CLICK ANIMATION
// ================================================================

class _CourseClickAnimation extends StatefulWidget {
final Widget child;
final VoidCallback onTap;

const _CourseClickAnimation({
required this.child,
required this.onTap,
});

@override
State<_CourseClickAnimation> createState() =>
_CourseClickAnimationState();
}

class _CourseClickAnimationState
extends State<_CourseClickAnimation> {
bool pressed = false;

@override
Widget build(BuildContext context) {
return GestureDetector(
onTapDown: (_) {
setState(() {
pressed = true;
});
},
onTapCancel: () {
setState(() {
pressed = false;
});
},
onTapUp: (_) {
setState(() {
pressed = false;
});

widget.onTap();
},
child: AnimatedScale(
scale: pressed ? 0.98 : 1.0,
duration:
const Duration(milliseconds: 100),
child: widget.child,
),
);
}
}

