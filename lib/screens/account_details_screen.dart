import 'package:flutter/material.dart';

class AccountDetailsScreen extends StatefulWidget {
const AccountDetailsScreen({super.key});

@override
State<AccountDetailsScreen> createState() =>
_AccountDetailsScreenState();
}

class _AccountDetailsScreenState
extends State<AccountDetailsScreen> {
String name = 'Guru Siddharth';
String email = 'guru@example.com';
String phone = '+91 XXXXX XXXXX';

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xFFF4F7FB),

appBar: AppBar(
backgroundColor: Colors.black,
foregroundColor: Colors.white,
elevation: 0,

title: const Text(
'Account Details',
style: TextStyle(
fontSize: 20,
fontWeight: FontWeight.w700,
),
),

leading: IconButton(
onPressed: () {
Navigator.pop(context);
},
icon: const Icon(
Icons.arrow_back,
color: Colors.white,
),
),
),

body: SingleChildScrollView(
padding: const EdgeInsets.all(18),

child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [

// PROFILE CARD
Container(
width: double.infinity,
padding: const EdgeInsets.all(18),

decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(18),
),

child: Column(
children: [

// PROFILE IMAGE
Container(
width: 85,
height: 85,

decoration: const BoxDecoration(
shape: BoxShape.circle,
color: Color(0xFFEDEDED),
),

clipBehavior: Clip.antiAlias,

child: Image.asset(
'assets/images/profile.png',
fit: BoxFit.cover,

errorBuilder: (
context,
error,
stackTrace,
) {
return const Icon(
Icons.person,
size: 50,
color: Colors.grey,
);
},
),
),

const SizedBox(height: 12),

Text(
name,
style: const TextStyle(
fontSize: 22,
fontWeight: FontWeight.w700,
),
),

const SizedBox(height: 4),

const Text(
'Student',
style: TextStyle(
fontSize: 14,
color: Color(0xFF777777),
),
),
],
),
),

const SizedBox(height: 20),

const Text(
'Personal Information',
style: TextStyle(
fontSize: 20,
fontWeight: FontWeight.w700,
),
),

const SizedBox(height: 12),

// NAME
_infoCard(
icon: Icons.person_outline,
title: 'Full Name',
value: name,
),

const SizedBox(height: 10),

// EMAIL
_infoCard(
icon: Icons.email_outlined,
title: 'Email',
value: email,
),

const SizedBox(height: 10),

// PHONE
_infoCard(
icon: Icons.phone_outlined,
title: 'Phone Number',
value: phone,
),

const SizedBox(height: 10),

// ROLE
_infoCard(
icon: Icons.school_outlined,
title: 'Account Type',
value: 'Student',
),

const SizedBox(height: 24),

// EDIT BUTTON
SizedBox(
width: double.infinity,
height: 52,

child: ElevatedButton(
onPressed: _openEditProfile,

style: ElevatedButton.styleFrom(
backgroundColor: Colors.black,
foregroundColor: Colors.white,

shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),

child: const Text(
'Edit Profile',
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.w700,
),
),
),
),

const SizedBox(height: 15),

// LOGOUT BUTTON
SizedBox(
width: double.infinity,
height: 52,

child: OutlinedButton(
onPressed: _showLogoutDialog,

style: OutlinedButton.styleFrom(
foregroundColor: Colors.black,

side: const BorderSide(
color: Colors.black,
),

shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),

child: const Text(
'Logout',
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.w700,
),
),
),
),

const SizedBox(height: 25),
],
),
),
);
}

// ============================================================
// EDIT PROFILE
// ============================================================

void _openEditProfile() {
final nameController =
TextEditingController(text: name);

final emailController =
TextEditingController(text: email);

final phoneController =
TextEditingController(text: phone);

showDialog(
context: context,
builder: (context) {
return AlertDialog(
backgroundColor: Colors.white,

shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(18),
),

title: const Text(
'Edit Profile',
style: TextStyle(
fontSize: 20,
fontWeight: FontWeight.w700,
),
),

content: SingleChildScrollView(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [

// NAME
TextField(
controller: nameController,
decoration: InputDecoration(
labelText: 'Full Name',
prefixIcon:
const Icon(Icons.person_outline),
border: OutlineInputBorder(
borderRadius:
BorderRadius.circular(12),
),
),
),

const SizedBox(height: 14),

// EMAIL
TextField(
controller: emailController,
keyboardType:
TextInputType.emailAddress,
decoration: InputDecoration(
labelText: 'Email',
prefixIcon:
const Icon(Icons.email_outlined),
border: OutlineInputBorder(
borderRadius:
BorderRadius.circular(12),
),
),
),

const SizedBox(height: 14),

// PHONE
TextField(
controller: phoneController,
keyboardType:
TextInputType.phone,
decoration: InputDecoration(
labelText: 'Phone Number',
prefixIcon:
const Icon(Icons.phone_outlined),
border: OutlineInputBorder(
borderRadius:
BorderRadius.circular(12),
),
),
),
],
),
),

actions: [

TextButton(
onPressed: () {
Navigator.pop(context);
},
child: const Text(
'Cancel',
style: TextStyle(
color: Colors.black,
),
),
),

ElevatedButton(
onPressed: () {
setState(() {
name = nameController.text.trim();
email = emailController.text.trim();
phone = phoneController.text.trim();
});

Navigator.pop(context);

ScaffoldMessenger.of(context)
    .showSnackBar(
const SnackBar(
content: Text(
'Profile updated successfully',
),
),
);
},

style: ElevatedButton.styleFrom(
backgroundColor: Colors.black,
foregroundColor: Colors.white,
),

child: const Text(
'Save',
),
),
],
);
},
);
}

// ============================================================
// LOGOUT
// ============================================================

void _showLogoutDialog() {
showDialog(
context: context,
builder: (context) {
return AlertDialog(
backgroundColor: Colors.white,

shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(18),
),

title: const Text(
'Logout',
style: TextStyle(
fontSize: 20,
fontWeight: FontWeight.w700,
),
),

content: const Text(
'Are you sure you want to logout?',
style: TextStyle(
fontSize: 15,
),
),

actions: [

TextButton(
onPressed: () {
Navigator.pop(context);
},

child: const Text(
'Cancel',
style: TextStyle(
color: Colors.black,
),
),
),

ElevatedButton(
onPressed: () {
// Close logout dialog
Navigator.pop(context);

// Go back to previous screen
Navigator.pop(context);

ScaffoldMessenger.of(context)
    .showSnackBar(
const SnackBar(
content: Text(
'Logged out successfully',
),
),
);
},

style: ElevatedButton.styleFrom(
backgroundColor: Colors.black,
foregroundColor: Colors.white,
),

child: const Text(
'Logout',
),
),
],
);
},
);
}

// ============================================================
// INFORMATION CARD
// ============================================================

static Widget _infoCard({
required IconData icon,
required String title,
required String value,
}) {
return Container(
width: double.infinity,
padding: const EdgeInsets.symmetric(
horizontal: 15,
vertical: 14,
),

decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(14),
),

child: Row(
children: [

Container(
width: 42,
height: 42,

decoration: BoxDecoration(
color: const Color(0xFFF1F1F1),
borderRadius: BorderRadius.circular(10),
),

child: Icon(
icon,
color: Colors.black,
size: 22,
),
),

const SizedBox(width: 13),

Expanded(
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,

children: [

Text(
title,
style: const TextStyle(
fontSize: 12,
color: Color(0xFF777777),
),
),

const SizedBox(height: 3),

Text(
value,
style: const TextStyle(
fontSize: 16,
fontWeight: FontWeight.w600,
),
),
],
),
),
],
),
);
}
}

