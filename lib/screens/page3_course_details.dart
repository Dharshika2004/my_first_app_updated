
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../services/json_service.dart';

// ============================================================
// NAVIGATION FIX ONLY
// Page 3 is inside lib/screens/
// Page 6 is inside lib/ui_task/
// ============================================================
import '../ui_task/page6.dart';

class Page3CourseDetails extends StatefulWidget {
final String courseId;

const Page3CourseDetails({
super.key,
required this.courseId,
});

@override
State<Page3CourseDetails> createState() =>
_Page3CourseDetailsState();
}

class _Page3CourseDetailsState
extends State<Page3CourseDetails> {
late Future<Map<String, dynamic>> _courseFuture;

VideoPlayerController? _videoController;

bool _isVideoLoading = true;
bool _isPlaying = false;

int _selectedTab = 0;

@override
void initState() {
super.initState();
_courseFuture = JsonService.loadPage3();
}

@override
void dispose() {
_videoController?.dispose();
super.dispose();
}

Future<void> _initializeVideo(String videoUrl) async {
if (_videoController != null) return;

try {
_videoController = VideoPlayerController.networkUrl(
Uri.parse(videoUrl),
);

await _videoController!.initialize();

if (mounted) {
setState(() {
_isVideoLoading = false;
});
}
} catch (e) {
if (mounted) {
setState(() {
_isVideoLoading = false;
});
}
}
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.black,
body: FutureBuilder<Map<String, dynamic>>(
future: _courseFuture,
builder: (context, snapshot) {
if (snapshot.connectionState ==
ConnectionState.waiting) {
return const Center(
child: CircularProgressIndicator(
color: Colors.white,
),
);
}

if (snapshot.hasError || !snapshot.hasData) {
return const Center(
child: Text(
'Unable to load course',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 14,
color: Colors.white,
),
),
);
}

final Map<String, dynamic> course =
_getCourse(snapshot.data!);

final String videoUrl =
(course['videoUrl'] ??
'https://thsolutions.in/Fitness.mp4')
    .toString();

_initializeVideo(videoUrl);

return Column(
children: [
Container(
width: double.infinity,
height: 119,
color: Colors.black,
child: SafeArea(
bottom: false,
child: Padding(
padding: const EdgeInsets.only(
left: 20,
right: 20,
top: 18,
),
child: Row(
mainAxisAlignment:
MainAxisAlignment.spaceBetween,
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
GestureDetector(
onTap: () {
Navigator.pop(context);
},
child: Row(
mainAxisSize:
MainAxisSize.min,
children: [
const Icon(
Icons.arrow_back,
color: Colors.white,
size: 20,
),
const SizedBox(width: 8),
const Text(
'BACK TO BROWSE',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 14,
fontWeight:
FontWeight.w500,
color: Colors.white,
letterSpacing: -0.28,
),
),
],
),
),
GestureDetector(
onTap: () {
ScaffoldMessenger.of(
context,
).showSnackBar(
const SnackBar(
content: Text(
'No new notifications',
),
),
);
},
child: const Icon(
Icons.notifications_none,
color: Colors.white,
size: 20,
),
),
],
),
),
),
),

Expanded(
child: Align(
alignment: Alignment.topCenter,
child: Container(
width: 390,
decoration: const BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.only(
topLeft: Radius.circular(25),
topRight: Radius.circular(25),
),
),
clipBehavior: Clip.antiAlias,
child: SingleChildScrollView(
child: Padding(
padding: const EdgeInsets.only(
top: 24,
left: 20,
right: 20,
bottom: 40,
),
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
_buildVideo(),

const SizedBox(height: 18),

SizedBox(
width: 350,
height: 89,
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Text(
'Introduction to Strength and Training',
maxLines: 2,
overflow:
TextOverflow.ellipsis,
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 20,
fontWeight:
FontWeight.w600,
color: Colors.black,
height: 1.0,
letterSpacing: -0.4,
),
),
const SizedBox(height: 7),
Text(
_getDescription(course),
maxLines: 2,
overflow:
TextOverflow.ellipsis,
style: const TextStyle(
fontFamily: 'Poppins',
fontSize: 12,
fontWeight:
FontWeight.w400,
color: Colors.black,
height: 1.0,
letterSpacing: -0.24,
),
),
],
),
),

const SizedBox(height: 16),

_buildPriceAndButtons(course),

const SizedBox(height: 36),

SizedBox(
width: 350,
height: 27,
child: Row(
children: [
Expanded(
child: _buildTab(
title: 'Overview',
index: 0,
),
),
const SizedBox(width: 6),
Expanded(
child: _buildTab(
title: 'Curriculum',
index: 1,
),
),
const SizedBox(width: 6),
Expanded(
child: _buildTab(
title: 'Reviews',
index: 2,
),
),
],
),
),

const SizedBox(height: 18),

AnimatedSwitcher(
duration:
const Duration(
milliseconds: 150,
),
child:
_buildSelectedTab(course),
),
],
),
),
),
),
),
),
],
);
},
),
);
}

// ========================================================================
// GET COURSE
// ========================================================================

Map<String, dynamic> _getCourse(
Map<String, dynamic> data) {
final dynamic courses = data['courses'];

if (courses is List &&
courses.isNotEmpty) {
for (final item in courses) {
if (item is Map<String, dynamic>) {
final String id =
(item['id'] ?? '').toString();

if (id == widget.courseId) {
return item;
}
}
}

final first = courses.first;

if (first is Map<String, dynamic>) {
return Map<String, dynamic>.from(first);
}
}

if (data['course'] is Map<String, dynamic>) {
return Map<String, dynamic>.from(
data['course'] as Map,
);
}

return data;
}

String _getDescription(
Map<String, dynamic> course) {
final dynamic description =
course['description'];

if (description != null &&
description.toString().trim().isNotEmpty) {
return description.toString();
}

return 'Learn layout, typography, visual hierarchy, and modern interface layout rules.';
}

Widget _buildPriceAndButtons(
Map<String, dynamic> course) {
return SizedBox(
width: 350,
height: 91,
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
SizedBox(
width: 350,
height: 42,
child: Row(
crossAxisAlignment:
CrossAxisAlignment.center,
children: [
const Text(
'₹5,999',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 24,
fontWeight: FontWeight.w600,
color: Colors.black,
height: 1.0,
),
),
const SizedBox(width: 10),
const Text(
'₹10,999',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 13,
fontWeight: FontWeight.w400,
color: Colors.grey,
decoration:
TextDecoration.lineThrough,
decorationThickness: 1.2,
),
),
const Spacer(),
Container(
width: 58,
height: 21,
alignment: Alignment.center,
decoration: BoxDecoration(
color:
const Color(0xFFE5F0FF),
borderRadius:
BorderRadius.circular(20),
),
child: const Text(
'61% OFF',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 10,
fontWeight:
FontWeight.w600,
color:
Color(0xFF004097),
),
),
),
],
),
),
const SizedBox(height: 8),

// ============================================================
// OVERFLOW FIX ONLY
// Original design preserved.
// ============================================================
SizedBox(
width: 350,
child: Row(
children: [
SizedBox(
width: 168,
height: 41,
child: ElevatedButton(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => Page6(
course: course,
),
),
);
},
style:
ElevatedButton.styleFrom(
backgroundColor:
const Color(0xFF004097),
foregroundColor:
Colors.white,
elevation: 0,
shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
25,
),
),
),
child: const Text(
'Buy Now',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 13,
fontWeight:
FontWeight.w500,
),
),
),
),
const SizedBox(width: 11),
Expanded(
child: SizedBox(
height: 41,
child: OutlinedButton(
onPressed: () {},
style:
OutlinedButton.styleFrom(
foregroundColor:
const Color(0xFF004097),
side: const BorderSide(
color:
Color(0xFF004097),
width: 2,
),
shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
25,
),
),
),
child: const Text(
'Add to Cart',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 13,
fontWeight:
FontWeight.w500,
),
),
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

Widget _buildVideo() {
return Container(
width: 350,
height: 204,
decoration: BoxDecoration(
color: Colors.black,
border: Border.all(
color: Colors.black,
width: 1,
),
borderRadius:
BorderRadius.circular(12),
),
clipBehavior: Clip.antiAlias,
child: _isVideoLoading ||
_videoController == null ||
!_videoController!
    .value
    .isInitialized
? const Center(
child:
CircularProgressIndicator(
color: Colors.white,
),
)
    : Stack(
alignment: Alignment.center,
children: [
SizedBox(
width: 350,
height: 204,
child: FittedBox(
fit: BoxFit.cover,
child: SizedBox(
width:
_videoController!
    .value
    .size
    .width,
height:
_videoController!
    .value
    .size
    .height,
child: VideoPlayer(
_videoController!,
),
),
),
),
GestureDetector(
onTap: () {
if (_videoController!
    .value
    .isPlaying) {
_videoController!.pause();

setState(() {
_isPlaying = false;
});
} else {
_videoController!.play();

setState(() {
_isPlaying = true;
});
}
},
child: Container(
width: 50,
height: 50,
decoration: BoxDecoration(
color: Colors.white
    .withOpacity(0.95),
shape: BoxShape.circle,
),
child: Icon(
_isPlaying
? Icons.pause
    : Icons.play_arrow,
color: Colors.black,
size: 28,
),
),
),
],
),
);
}

Widget _buildTab({
required String title,
required int index,
}) {
final bool selected =
_selectedTab == index;

return GestureDetector(
behavior: HitTestBehavior.opaque,
onTap: () {
setState(() {
_selectedTab = index;
});
},
child: Container(
height: 27,
alignment: Alignment.center,
decoration: BoxDecoration(
color: selected
? const Color(0xFF004097)
    : Colors.white,
borderRadius:
BorderRadius.circular(20),
border: Border.all(
color:
const Color(0xFF004097),
width: 1,
),
),
child: Text(
title,
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 11,
fontWeight: FontWeight.w500,
color: selected
? Colors.white
    : const Color(0xFF004097),
),
),
),
);
}

Widget _buildSelectedTab(
Map<String, dynamic> course) {
if (_selectedTab == 1) {
return _buildCurriculum(course);
}

if (_selectedTab == 2) {
return _buildReviews(course);
}

return _buildOverview(course);
}

// ============================================================
// OUTER CURVED FRAME REMOVED ONLY
// Overview / Curriculum / Reviews now return their content
// directly without an additional outer curved frame.
// ============================================================

Widget _buildOverview(
Map<String, dynamic> course) {
return Column(
key: const ValueKey('overview'),
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
_buildCourseIncludes(course),
const SizedBox(height: 25),
_buildWhatYouLearn(course),
const SizedBox(height: 16),
_buildAboutCourse(course),
],
);
}

Widget _buildCourseIncludes(
Map<String, dynamic> course) {
return SizedBox(
width: 349,
height: 119,
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Text(
'This Course Includes',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 14,
fontWeight: FontWeight.w600,
color: Colors.black,
height: 1.0,
letterSpacing: -0.28,
),
),
const SizedBox(height: 16),
Container(
width: 349,
height: 82,
padding:
const EdgeInsets.symmetric(
horizontal: 14,
vertical: 10,
),
decoration: BoxDecoration(
color: Colors.white,
borderRadius:
BorderRadius.circular(12),
border: Border.all(
color:
const Color(0xFFE0E0E0),
),
),
child: Column(
mainAxisAlignment:
MainAxisAlignment.spaceEvenly,
children: [
_includeItem(
icon:
Icons.play_circle_outline,
text:
'14.5 HOURS OF ON-DEMAND HIGH QUALITY',
),
_includeItem(
icon:
Icons.picture_as_pdf_outlined,
text:
'22 DOWNLOADABLE PDFS & WORKSHEETS',
),
_includeItem(
icon:
Icons.workspace_premium_outlined,
text:
'CERTIFICATE OF COMPLETION ON GRADUATION',
),
],
),
),
],
),
);
}

Widget _includeItem({
required IconData icon,
required String text,
}) {
return SizedBox(
height: 19,
child: Row(
children: [
SizedBox(
width: 22,
child: Icon(
icon,
size: 18,
color:
const Color(0xFF004097),
),
),
const SizedBox(width: 8),
Expanded(
child: Text(
text,
maxLines: 1,
overflow:
TextOverflow.ellipsis,
style: const TextStyle(
fontFamily: 'Poppins',
fontSize: 10,
fontWeight:
FontWeight.w500,
color: Colors.black,
),
),
),
],
),
);
}

Widget _buildWhatYouLearn(
Map<String, dynamic> course) {
final dynamic data =
course['whatYouLearn'];

List<String> items = [];

if (data is List) {
items = data
    .map((e) => e.toString())
    .toList();
} else if (data is String &&
data.trim().isNotEmpty) {
items = [data];
}

if (items.isEmpty) {
items = [
'Understand the fundamentals of strength and training.',
'Learn correct exercise techniques and movement patterns.',
'Build a structured training routine.',
'Improve strength, mobility and overall performance.',
];
}

return Container(
width: 350,
height: 213,
padding: const EdgeInsets.only(
top: 21,
right: 22,
bottom: 21,
left: 23,
),
decoration: BoxDecoration(
color:
const Color(0xFF004097),
borderRadius:
BorderRadius.circular(25),
),
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Text(
'What You Learn',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 16,
fontWeight:
FontWeight.w600,
color: Colors.white,
),
),
const SizedBox(height: 14),
Expanded(
child: ListView.builder(
physics:
const NeverScrollableScrollPhysics(),
padding: EdgeInsets.zero,
itemCount: items.length,
itemBuilder:
(context, index) {
return Padding(
padding:
const EdgeInsets.only(
bottom: 10,
),
child: Row(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Icon(
Icons.check_circle,
color: Colors.white,
size: 15,
),
const SizedBox(width: 9),
Expanded(
child: Text(
items[index],
maxLines: 3,
overflow:
TextOverflow.ellipsis,
style:
const TextStyle(
fontFamily:
'Poppins',
fontSize: 11,
fontWeight:
FontWeight.w400,
color:
Colors.white,
height: 1.25,
),
),
),
],
),
);
},
),
),
],
),
);
}

Widget _buildAboutCourse(
Map<String, dynamic> course) {
String about =
'This course introduces the essential principles of strength and training. '
'You will learn how to understand your body, perform fundamental exercises '
'safely, and build a structured training routine.';

final dynamic jsonAbout =
course['aboutCourse'];

if (jsonAbout is String &&
jsonAbout.trim().isNotEmpty) {
about = jsonAbout;
}

return SizedBox(
width: 349,
height: 191,
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Text(
'About The Course',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 14,
fontWeight:
FontWeight.w600,
color: Colors.black,
),
),
const SizedBox(height: 16),
Container(
width: 349,
height: 154,
padding:
const EdgeInsets.all(14),
decoration: BoxDecoration(
color: Colors.white,
borderRadius:
BorderRadius.circular(12),
border: Border.all(
color:
const Color(0xFFE0E0E0),
),
),
child: Text(
about,
style: const TextStyle(
fontFamily: 'Poppins',
fontSize: 12,
fontWeight:
FontWeight.w400,
color: Colors.black,
height: 1.35,
),
),
),
],
),
);
}

Widget _buildCurriculum(
Map<String, dynamic> course) {
final dynamic curriculum =
course['curriculum'];

if (curriculum is List &&
curriculum.isNotEmpty) {
return Column(
key:
const ValueKey('curriculum'),
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Text(
'Curriculum',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 14,
fontWeight:
FontWeight.w600,
color: Colors.black,
),
),
const SizedBox(height: 14),
...curriculum
    .asMap()
    .entries
    .map(
(entry) {
final int index =
entry.key;

final dynamic item =
entry.value;

String title =
item.toString();

String subtitle = '';

if (item
is Map<String, dynamic>) {
title =
(item['title'] ??
item['name'] ??
item['lesson'] ??
item['module'] ??
'Lesson ${index + 1}')
    .toString();

subtitle =
(item['description'] ??
item['duration'] ??
'')
    .toString();
}

return Container(
width: 350,
margin:
const EdgeInsets.only(
bottom: 10,
),
padding:
const EdgeInsets.all(14),
decoration:
BoxDecoration(
color: Colors.white,
borderRadius:
BorderRadius.circular(
12,
),
border: Border.all(
color:
const Color(
0xFFE0E0E0,
),
),
),
child: Row(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Container(
width: 30,
height: 30,
alignment:
Alignment.center,
decoration:
const BoxDecoration(
color:
Color(
0xFFE5F0FF,
),
shape:
BoxShape.circle,
),
child: Text(
'${index + 1}',
style:
const TextStyle(
fontFamily:
'Poppins',
fontSize: 11,
fontWeight:
FontWeight.w600,
color:
Color(
0xFF004097,
),
),
),
),
const SizedBox(
width: 12,
),
Expanded(
child: Column(
crossAxisAlignment:
CrossAxisAlignment
    .start,
children: [
Text(
title,
style:
const TextStyle(
fontFamily:
'Poppins',
fontSize: 12,
fontWeight:
FontWeight.w600,
color:
Colors.black,
),
),
if (subtitle
    .isNotEmpty) ...[
const SizedBox(
height: 4,
),
Text(
subtitle,
style:
const TextStyle(
fontFamily:
'Poppins',
fontSize:
10,
color:
Colors.grey,
),
),
],
],
),
),
const Icon(
Icons
    .play_circle_outline,
color:
Color(0xFF004097),
size: 20,
),
],
),
);
},
),
],
);
}

return Column(
key:
const ValueKey('curriculum'),
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Text(
'Curriculum',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 14,
fontWeight:
FontWeight.w600,
color: Colors.black,
),
),
const SizedBox(height: 14),
_curriculumItem(
1,
'Introduction to Strength and Training',
'Understanding the fundamentals',
),
_curriculumItem(
2,
'Warm-up and Movement',
'Preparing your body for training',
),
_curriculumItem(
3,
'Strength Training Basics',
'Fundamental strength exercises',
),
_curriculumItem(
4,
'Building Your Training Routine',
'Creating a structured routine',
),
],
);
}

Widget _curriculumItem(
int number,
String title,
String subtitle) {
return Container(
width: 350,
margin:
const EdgeInsets.only(bottom: 10),
padding:
const EdgeInsets.all(14),
decoration: BoxDecoration(
color: Colors.white,
borderRadius:
BorderRadius.circular(12),
border: Border.all(
color:
const Color(0xFFE0E0E0),
),
),
child: Row(
children: [
Container(
width: 30,
height: 30,
alignment: Alignment.center,
decoration:
const BoxDecoration(
color:
Color(0xFFE5F0FF),
shape:
BoxShape.circle,
),
child: Text(
'$number',
style:
const TextStyle(
fontFamily: 'Poppins',
fontSize: 11,
fontWeight:
FontWeight.w600,
color:
Color(0xFF004097),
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
title,
style:
const TextStyle(
fontFamily:
'Poppins',
fontSize: 12,
fontWeight:
FontWeight.w600,
color:
Colors.black,
),
),
const SizedBox(height: 4),
Text(
subtitle,
style:
const TextStyle(
fontFamily:
'Poppins',
fontSize: 10,
color:
Colors.grey,
),
),
],
),
),
const Icon(
Icons.play_circle_outline,
color:
Color(0xFF004097),
size: 20,
),
],
),
);
}

Widget _buildReviews(
Map<String, dynamic> course) {
final dynamic reviews =
course['reviews'];

if (reviews is List &&
reviews.isNotEmpty) {
return Column(
key:
const ValueKey('reviews'),
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Text(
'Reviews',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 14,
fontWeight:
FontWeight.w600,
color: Colors.black,
),
),
const SizedBox(height: 14),
...reviews.map<Widget>(
(item) {
String name = 'Student';
String review = '';

if (item
is Map<String, dynamic>) {
name =
(item['name'] ??
item['student'] ??
'Student')
    .toString();

review =
(item['review'] ??
item['comment'] ??
item['text'] ??
'')
    .toString();
} else {
review =
item.toString();
}

return Container(
width: 350,
margin:
const EdgeInsets.only(
bottom: 10,
),
padding:
const EdgeInsets.all(14),
decoration:
BoxDecoration(
color: Colors.white,
borderRadius:
BorderRadius.circular(
12,
),
border: Border.all(
color:
const Color(
0xFFE0E0E0,
),
),
),
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Row(
children: [
const CircleAvatar(
radius: 15,
backgroundColor:
Color(
0xFFE5F0FF,
),
child: Icon(
Icons.person,
size: 18,
color:
Color(
0xFF004097,
),
),
),
const SizedBox(
width: 10,
),
Expanded(
child: Text(
name,
style:
const TextStyle(
fontFamily:
'Poppins',
fontSize: 12,
fontWeight:
FontWeight.w600,
),
),
),
...List.generate(
5,
(index) =>
const Icon(
Icons.star,
size: 16,
color:
Color(
0xFFFFB400,
),
),
),
],
),
const SizedBox(
height: 10,
),
Text(
review,
style:
const TextStyle(
fontFamily:
'Poppins',
fontSize: 11,
fontWeight:
FontWeight.w400,
color:
Colors.black,
height: 1.35,
),
),
],
),
);
},
),
],
);
}

return Column(
key:
const ValueKey('reviews'),
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Text(
'Reviews',
style: TextStyle(
fontFamily: 'Poppins',
fontSize: 14,
fontWeight:
FontWeight.w600,
color: Colors.black,
),
),
const SizedBox(height: 14),
_reviewItem(
'Student',
'Excellent course. The explanations are clear and easy to follow.',
),
_reviewItem(
'Learner',
'Very useful training content and well structured lessons.',
),
_reviewItem(
'Student',
'The course helped me understand the fundamentals of strength training.',
),
],
);
}

Widget _reviewItem(
String name,
String review) {
return Container(
width: 350,
margin:
const EdgeInsets.only(bottom: 10),
padding:
const EdgeInsets.all(14),
decoration: BoxDecoration(
color: Colors.white,
borderRadius:
BorderRadius.circular(12),
border: Border.all(
color:
const Color(0xFFE0E0E0),
),
),
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Row(
children: [
const CircleAvatar(
radius: 15,
backgroundColor:
Color(0xFFE5F0FF),
child: Icon(
Icons.person,
size: 18,
color:
Color(0xFF004097),
),
),
const SizedBox(width: 10),
Expanded(
child: Text(
name,
style:
const TextStyle(
fontFamily:
'Poppins',
fontSize: 12,
fontWeight:
FontWeight.w600,
),
),
),
...List.generate(
5,
(index) =>
const Icon(
Icons.star,
size: 16,
color:
Color(0xFFFFB400),
),
),
],
),
const SizedBox(height: 10),
Text(
review,
style:
const TextStyle(
fontFamily: 'Poppins',
fontSize: 11,
fontWeight:
FontWeight.w400,
color: Colors.black,
height: 1.35,
),
),
],
),
);
}
}

