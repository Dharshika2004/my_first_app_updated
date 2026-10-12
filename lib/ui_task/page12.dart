
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ui_loader.dart';
import '../screens/certificate_screen.dart';

class Page12 extends StatefulWidget {
final List userAnswers;

const Page12({
super.key,
this.userAnswers = const [],
});

@override
State<Page12> createState() => _Page12State();
}

class _Page12State extends State<Page12> {
final PageController _pageController =
PageController();

Timer? _timer;

int currentPage = 0;

// =========================================================
// COLORS
// =========================================================

static const Color lightBg =
Color(0xFFF3F8FC);

static const Color alertRed =
Color(0xFFEF4444);

static const Color blue =
Color(0xFF064EA8);

// =========================================================
// RESULT COLORS
// =========================================================

static const Color correctGreen =
Color(0xFF16A34A);

static const Color correctGreenBg =
Color(0xFFEAF8EF);

static const Color wrongRedBg =
Color(0xFFFEECEC);

// =========================================================
// TIMER
// =========================================================

int remainingSeconds = 45 * 60;

@override
void initState() {
super.initState();
_startTimer();
}

// =========================================================
// START TIMER
// =========================================================

void _startTimer() {
_timer = Timer.periodic(
const Duration(seconds: 1),
(timer) {
if (!mounted) {
timer.cancel();
return;
}

if (remainingSeconds > 0) {
setState(() {
remainingSeconds--;
});
} else {
timer.cancel();
_showTimeUpDialog();
}
},
);
}

// =========================================================
// TIME UP
// =========================================================

void _showTimeUpDialog() {
showDialog(
context: context,
barrierDismissible: false,
builder: (context) {
return AlertDialog(
title: Text(
"Time's Up!",
style: GoogleFonts.poppins(
fontWeight: FontWeight.w700,
),
),
content: Text(
'Your exam time has ended.',
style: GoogleFonts.poppins(),
),
actions: [
TextButton(
onPressed: () {
Navigator.pop(context);
},
child: Text(
'OK',
style: GoogleFonts.poppins(
fontWeight: FontWeight.w600,
),
),
),
],
);
},
);
}

// =========================================================
// FORMAT TIMER
// =========================================================

String _formatTimer() {
final int minutes =
remainingSeconds ~/ 60;

final int seconds =
remainingSeconds % 60;

return '${minutes.toString().padLeft(2, '0')}:'
'${seconds.toString().padLeft(2, '0')}';
}

// =========================================================
// GET USER ANSWER
// =========================================================

int? _getUserAnswer(int questionIndex) {
if (questionIndex >=
widget.userAnswers.length) {
return null;
}

final answer =
widget.userAnswers[questionIndex];

if (answer == null) {
return null;
}

if (answer is int) {
return answer;
}

return int.tryParse(
answer.toString(),
);
}

// =========================================================
// COUNT CORRECT ANSWERS
// =========================================================

int _getCorrectAnswers(List questions) {
int correctCount = 0;

for (int i = 0;
i < questions.length;
i++) {
final Map<String, dynamic> question =
Map<String, dynamic>.from(
questions[i],
);

final int correctAnswer =
int.tryParse(
question['correctAnswer']
    ?.toString() ??
'',
) ??
-1;

final int? userAnswer =
_getUserAnswer(i);

if (userAnswer != null &&
userAnswer == correctAnswer) {
correctCount++;
}
}

return correctCount;
}

// =========================================================
// SUBMIT ENABLED
// 5 / 10 OR ABOVE
// =========================================================

bool _isSubmitEnabled(List questions) {
final int correctAnswers =
_getCorrectAnswers(questions);

return correctAnswers >= 5;
}

// =========================================================
// SUBMIT EXAM
// =========================================================

void _submitExam() {
_timer?.cancel();

Navigator.push(
context,
MaterialPageRoute(
builder: (context) =>
const CertificateScreen(),
),
);
}

@override
void dispose() {
_timer?.cancel();
_pageController.dispose();
super.dispose();
}

// =========================================================
// BUILD
// =========================================================

@override
Widget build(BuildContext context) {
return FutureBuilder<Map<String, dynamic>>(
future: loadUiData(),
builder: (context, snapshot) {
if (!snapshot.hasData) {
return Scaffold(
backgroundColor: Colors.black,
body: Center(
child: CircularProgressIndicator(
color: blue,
),
),
);
}

final Map<String, dynamic> data =
snapshot.data!;

// =====================================================
// PAGE 10 QUESTIONS
// =====================================================

final Map<String, dynamic> page10 =
Map<String, dynamic>.from(
data['page10'] ?? {},
);

final List questions =
page10['questions'] ?? [];

// =====================================================
// PAGE 12 DATA
// =====================================================

final Map<String, dynamic> page12 =
Map<String, dynamic>.from(
data['page12'] ?? {},
);

final int correctAnswers =
_getCorrectAnswers(questions);

final bool submitEnabled =
_isSubmitEnabled(questions);

return Scaffold(
backgroundColor: Colors.black,
body: SafeArea(
child: Column(
children: [
// =====================================================
// HEADER
// =====================================================

_header(
page12['title'] ?? 'Quiz',
),

// =====================================================
// MAIN CONTAINER
// =====================================================

Expanded(
child: Container(
width: double.infinity,
decoration:
const BoxDecoration(
color: lightBg,
borderRadius:
BorderRadius.only(
topLeft:
Radius.circular(30),
topRight:
Radius.circular(30),
),
),
child: ClipRRect(
borderRadius:
const BorderRadius.only(
topLeft:
Radius.circular(30),
topRight:
Radius.circular(30),
),
child: Column(
children: [
// =================================================
// RED WARNING
// =================================================

Container(
width: double.infinity,
color: alertRed,
padding:
const EdgeInsets
    .symmetric(
vertical: 11,
horizontal: 16,
),
child: Row(
children: [
const Icon(
Icons
    .warning_amber_rounded,
color:
Colors.white,
size: 20,
),
const SizedBox(
width: 8,
),
Expanded(
child: Text(
page12[
'warningText'] ??
'Locked Exam Mode — Do not switch apps',
style:
GoogleFonts
    .poppins(
color:
Colors.white,
fontWeight:
FontWeight
    .w700,
fontSize: 13,
),
),
),
],
),
),

// =================================================
// PROCTOR + TIMER
// =================================================

Padding(
padding:
const EdgeInsets
    .symmetric(
horizontal: 20,
vertical: 13,
),
child: Row(
mainAxisAlignment:
MainAxisAlignment
    .spaceBetween,
children: [
Container(
padding:
const EdgeInsets
    .symmetric(
horizontal: 10,
vertical: 6,
),
decoration:
BoxDecoration(
color:
const Color(
0xFFFFEAEA,
),
borderRadius:
BorderRadius
    .circular(
20,
),
),
child: Row(
children: [
Container(
width: 8,
height: 8,
decoration:
const BoxDecoration(
color:
alertRed,
shape:
BoxShape
    .circle,
),
),
const SizedBox(
width: 6,
),
Text(
page12[
'proctorText'] ??
'PROCTOR ACTIVE',
style:
GoogleFonts
    .poppins(
color:
alertRed,
fontWeight:
FontWeight
    .w800,
fontSize: 11,
),
),
],
),
),

Row(
children: [
Icon(
Icons
    .access_time,
size: 20,
color:
remainingSeconds <=
60
? alertRed
    : Colors
    .black,
),
const SizedBox(
width: 6,
),
Text(
_formatTimer(),
style:
GoogleFonts
    .poppins(
fontWeight:
FontWeight
    .w800,
fontSize: 18,
color:
remainingSeconds <=
60
? alertRed
    : Colors
    .black,
),
),
],
),
],
),
),

// =================================================
// QUESTIONS
// =================================================

Expanded(
child:
PageView.builder(
controller:
_pageController,
itemCount:
questions.length,
onPageChanged:
(index) {
setState(() {
currentPage =
index;
});
},
itemBuilder:
(
context,
index,
) {
final Map<
String,
dynamic>
q =
Map<String,
dynamic>.from(
questions[index],
);

final List options =
q['options'] ??
[];

final int
correctAnswer =
int.tryParse(
q['correctAnswer']
    ?.toString() ??
'',
) ??
-1;

final int? userAnswer =
_getUserAnswer(
index,
);

return SingleChildScrollView(
padding:
const EdgeInsets
    .symmetric(
horizontal: 20,
),
child: Column(
crossAxisAlignment:
CrossAxisAlignment
    .start,
children: [
// =================================================
// QUESTION CARD
// =================================================

Container(
width:
double
    .infinity,
padding:
const EdgeInsets
    .all(
20,
),
decoration:
BoxDecoration(
color:
Colors
    .white,
borderRadius:
BorderRadius
    .circular(
20,
),
boxShadow:
const [
BoxShadow(
color:
Color(
0x0A000000,
),
blurRadius:
10,
offset:
Offset(
0,
4,
),
),
],
),
child:
Column(
crossAxisAlignment:
CrossAxisAlignment
    .start,
children: [
Text(
'QUESTION ${index + 1} OF ${questions.length}',
style:
GoogleFonts
    .poppins(
fontSize:
10,
fontWeight:
FontWeight
    .w700,
color:
const Color(
0xFF777A80,
),
letterSpacing:
0.5,
),
),
const SizedBox(
height: 12,
),
Text(
q['question'] ??
'',
style:
GoogleFonts
    .poppins(
fontSize:
17,
fontWeight:
FontWeight
    .w800,
height:
1.35,
color:
Colors
    .black,
),
),
],
),
),

const SizedBox(
height: 18,
),

// =================================================
// OPTIONS
// =================================================

...List.generate(
options.length,
(optIndex) {
final String
optionText =
options[
optIndex]
    .toString();

final bool
isUserAnswer =
userAnswer ==
optIndex;

final bool
isCorrectAnswer =
correctAnswer ==
optIndex;

final bool
isWrongAnswer =
isUserAnswer &&
!isCorrectAnswer;

Color
optionBackground;

Color
optionBorder;

Color
optionTextColor;

IconData?
optionIcon;

List<BoxShadow>
optionShadow =
const [];

if (isCorrectAnswer) {
optionBackground =
correctGreenBg;

optionBorder =
correctGreen;

optionTextColor =
correctGreen;

optionIcon =
Icons.check;

optionShadow =
[
BoxShadow(
color:
correctGreen
    .withOpacity(
0.22,
),
blurRadius:
8,
offset:
const Offset(
0,
3,
),
),
];
} else if (isWrongAnswer) {
optionBackground =
wrongRedBg;

optionBorder =
alertRed;

optionTextColor =
alertRed;

optionIcon =
Icons.close;

optionShadow =
[
BoxShadow(
color:
alertRed
    .withOpacity(
0.22,
),
blurRadius:
8,
offset:
const Offset(
0,
3,
),
),
];
} else {
optionBackground =
Colors
    .white;

optionBorder =
const Color(
0xFFE2E8F0,
);

optionTextColor =
const Color(
0xFF334155,
);

optionIcon =
null;

optionShadow =
const [];
}

return Container(
margin:
const EdgeInsets
    .only(
bottom:
10,
),
padding:
const EdgeInsets
    .symmetric(
horizontal:
15,
vertical:
14,
),
decoration:
BoxDecoration(
color:
optionBackground,
borderRadius:
BorderRadius
    .circular(
14,
),
border:
Border.all(
color:
optionBorder,
width:
(isCorrectAnswer ||
isWrongAnswer)
? 2
    : 1,
),
boxShadow:
optionShadow,
),
child:
Row(
children: [
Container(
width:
20,
height:
20,
decoration:
BoxDecoration(
borderRadius:
BorderRadius
    .circular(
5,
),
border:
Border.all(
color: (isCorrectAnswer ||
isWrongAnswer)
? optionBorder
    : const Color(
0xFFCBD5E1,
),
width:
2,
),
),
child:
optionIcon !=
null
? Icon(
optionIcon,
size:
14,
color:
optionBorder,
)
    : null,
),
const SizedBox(
width:
13,
),
Expanded(
child:
Text(
optionText,
style:
GoogleFonts
    .poppins(
fontSize:
14,
fontWeight: (isCorrectAnswer ||
isWrongAnswer)
? FontWeight
    .w700
    : FontWeight
    .w500,
color:
optionTextColor,
),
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
},
),
),

// =================================================
// ANSWER TRACKER
// =================================================

Padding(
padding:
const EdgeInsets
    .symmetric(
vertical: 9,
),
child: Column(
children: [
Text(
'Answer Tracker Status',
style:
GoogleFonts
    .poppins(
fontSize: 12,
fontWeight:
FontWeight
    .w700,
color:
const Color(
0xFF64748B,
),
),
),
const SizedBox(
height: 7,
),
SingleChildScrollView(
scrollDirection:
Axis.horizontal,
child: Row(
mainAxisAlignment:
MainAxisAlignment
    .center,
children:
List.generate(
questions
    .length,
(dotIndex) =>
_buildDot(
dotIndex,
),
),
),
),
],
),
),

// =================================================
// FOOTER
// =================================================

Padding(
padding:
const EdgeInsets
    .fromLTRB(
20,
0,
20,
18,
),
child: Column(
children: [
Text(
page12[
'footerWarningText'] ??
'Leaving this screen immediately forfeits your attempt.',
style:
GoogleFonts
    .poppins(
color:
alertRed,
fontWeight:
FontWeight
    .w700,
fontSize: 12,
),
textAlign:
TextAlign
    .center,
),

const SizedBox(
height: 10,
),

// =================================================
// SUBMIT EXAM
// =================================================

SizedBox(
width:
double.infinity,
height: 52,
child:
ElevatedButton(
onPressed:
submitEnabled
? _submitExam
    : null,
style:
ElevatedButton
    .styleFrom(
backgroundColor:
submitEnabled
? const Color(
0xFF064EA8,
)
    : const Color(
0xFF94A3B8,
),
disabledBackgroundColor:
const Color(
0xFF94A3B8,
),
elevation: 0,
shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius
    .circular(
27,
),
),
),
child:
Text(
page12[
'submitBtnText'] ??
'Submit Exam',
style:
GoogleFonts
    .poppins(
fontSize:
17,
fontWeight:
FontWeight
    .w700,
color:
Colors
    .white,
),
),
),
),
],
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

// =========================================================
// HEADER
// =========================================================

Widget _header(String title) {
return SizedBox(
height: 60,
child: Padding(
padding:
const EdgeInsets.symmetric(
horizontal: 16,
),
child: Row(
children: [
IconButton(
icon: const Icon(
Icons.arrow_back,
color: Colors.white,
size: 26,
),
onPressed: () {
Navigator.pop(context);
},
),
const SizedBox(
width: 8,
),
Expanded(
child: Text(
title,
maxLines: 1,
overflow:
TextOverflow.ellipsis,
style:
GoogleFonts.poppins(
color: Colors.white,
fontSize: 20,
fontWeight:
FontWeight.w700,
),
),
),
],
),
),
);
}

// =========================================================
// ANSWER TRACKER DOT
// =========================================================

Widget _buildDot(int index) {
final bool isCurrent =
currentPage == index;

return Container(
margin:
const EdgeInsets.symmetric(
horizontal: 4,
),
width: 12,
height: 12,
decoration: BoxDecoration(
shape: BoxShape.circle,
color: isCurrent
? Colors.transparent
    : (index < currentPage
? Colors.black
    : Colors.white),
border: Border.all(
color: isCurrent
? blue
    : const Color(0xFFCBD5E1),
width: isCurrent ? 3 : 1,
),
),
);
}
}

