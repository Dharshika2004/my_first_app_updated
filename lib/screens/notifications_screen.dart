
import 'package:flutter/material.dart';

import '../services/json_service.dart';
import '../services/notification_state.dart';

class NotificationsScreen extends StatefulWidget {
const NotificationsScreen({super.key});

@override
State<NotificationsScreen> createState() =>
_NotificationsScreenState();
}

class _NotificationsScreenState
extends State<NotificationsScreen> {
int selectedTab = 0;

final List<String> tabs = [
'All',
'Courses',
'Wallet',
'System',
];

late Future<Map<String, dynamic>> _notificationsFuture;

@override
void initState() {
super.initState();

_notificationsFuture =
JsonService.loadNotifications();
}

List<dynamic> _getFilteredNotifications(
List<dynamic> notifications,
) {
switch (selectedTab) {
case 1:
return notifications.where((item) {
final notification =
Map<String, dynamic>.from(item);

return notification['type'] == 'course' ||
notification['type'] == 'certificate';
}).toList();

case 2:
return notifications.where((item) {
final notification =
Map<String, dynamic>.from(item);

return notification['type'] == 'wallet';
}).toList();

case 3:
return notifications.where((item) {
final notification =
Map<String, dynamic>.from(item);

return notification['type'] == 'kyc' ||
notification['type'] == 'sale' ||
notification['type'] == 'system';
}).toList();

default:
return notifications;
}
}

void _markNotificationAsRead(
Map<String, dynamic> notification,
) {
NotificationState.markAsRead(
notification,
);

setState(() {});
}

void _markAllAsRead(
List<dynamic> notifications,
) {
NotificationState.markAllAsRead(
notifications,
);

setState(() {});
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xFFF4F7FB),

appBar: AppBar(
backgroundColor: Colors.black,
elevation: 0,

leading: IconButton(
icon: const Icon(
Icons.arrow_back,
color: Colors.white,
),
onPressed: () {
Navigator.pop(context);
},
),

title: const Text(
'Notifications',
style: TextStyle(
color: Colors.white,
fontSize: 18,
fontWeight: FontWeight.bold,
),
),
),

body: FutureBuilder<Map<String, dynamic>>(
future: _notificationsFuture,

builder: (context, snapshot) {
if (snapshot.connectionState ==
ConnectionState.waiting) {
return const Center(
child: CircularProgressIndicator(),
);
}

if (snapshot.hasError) {
return Center(
child: Text(
'Unable to load notifications\n${snapshot.error}',
textAlign: TextAlign.center,
),
);
}

if (!snapshot.hasData) {
return const Center(
child: Text(
'Unable to load notifications',
),
);
}

final data = snapshot.data!;

final List<dynamic> notifications =
data['notifications'] ?? [];

// Initialize unread count.
NotificationState.initialize(
notifications,
);

final List<dynamic> filteredNotifications =
_getFilteredNotifications(
notifications,
);

final int unreadCount =
NotificationState.unreadCount(
filteredNotifications,
);

return Column(
children: [
// =====================================================
// TOP MESSAGE
// =====================================================

Padding(
padding: const EdgeInsets.fromLTRB(
20,
18,
20,
10,
),
child: Row(
children: [
const Expanded(
child: Text(
'Stay updated with your latest activity',
style: TextStyle(
fontSize: 13,
color: Colors.black54,
),
),
),

if (unreadCount > 0)
GestureDetector(
onTap: () {
_markAllAsRead(
notifications,
);
},
child: const Text(
'Mark all as read',
style: TextStyle(
fontSize: 12,
fontWeight: FontWeight.bold,
color: Color(0xFF0755B0),
),
),
),
],
),
),

// =====================================================
// TABS
// =====================================================

SizedBox(
height: 45,
child: ListView.builder(
scrollDirection:
Axis.horizontal,
padding:
const EdgeInsets.symmetric(
horizontal: 20,
),
itemCount: tabs.length,
itemBuilder: (
context,
index,
) {
final bool isSelected =
selectedTab == index;

return GestureDetector(
onTap: () {
setState(() {
selectedTab = index;
});
},
child: Container(
margin:
const EdgeInsets.only(
right: 10,
),
padding:
const EdgeInsets.symmetric(
horizontal: 18,
),
decoration: BoxDecoration(
color: isSelected
? Colors.black
    : Colors.white,
borderRadius:
BorderRadius.circular(
20,
),
border: Border.all(
color: isSelected
? Colors.black
    : Colors.black12,
),
),
alignment:
Alignment.center,
child: Text(
tabs[index],
style: TextStyle(
fontSize: 12,
fontWeight:
FontWeight.bold,
color: isSelected
? Colors.white
    : Colors.black87,
),
),
),
);
},
),
),

const SizedBox(height: 8),

// =====================================================
// NOTIFICATION LIST
// =====================================================

Expanded(
child:
filteredNotifications.isEmpty
? const Center(
child: Text(
'No notifications',
style: TextStyle(
fontSize: 14,
color:
Colors.black54,
),
),
)
    : ListView.builder(
padding:
const EdgeInsets
    .fromLTRB(
20,
8,
20,
20,
),
itemCount:
filteredNotifications
    .length,
itemBuilder: (
context,
index,
) {
final Map<String, dynamic>
notification =
Map<String, dynamic>.from(
filteredNotifications[
index],
);

final bool isRead =
NotificationState
    .isRead(
notification,
);

return GestureDetector(
onTap: () {
_markNotificationAsRead(
notification,
);
},
child:
_NotificationCard(
notification:
notification,
isRead: isRead,
),
);
},
),
),
],
);
},
),
);
}
}

// ================================================================
// NOTIFICATION CARD
// ================================================================

class _NotificationCard
extends StatelessWidget {
final Map<String, dynamic> notification;
final bool isRead;

const _NotificationCard({
required this.notification,
required this.isRead,
});

IconData _getIcon(String type) {
switch (type) {
case 'course':
return Icons.menu_book_outlined;

case 'wallet':
return Icons
    .account_balance_wallet_outlined;

case 'certificate':
return Icons.school_outlined;

case 'kyc':
return Icons.warning_amber_outlined;

case 'sale':
return Icons.local_offer_outlined;

default:
return Icons.notifications_none;
}
}

Color _getIconColor(String type) {
switch (type) {
case 'course':
return const Color(0xFF0755B0);

case 'wallet':
return const Color(0xFF16A34A);

case 'certificate':
return const Color(0xFF7C3AED);

case 'kyc':
return const Color(0xFFF59E0B);

case 'sale':
return const Color(0xFFEF4444);

default:
return Colors.black54;
}
}

@override
Widget build(BuildContext context) {
final String type =
notification['type']?.toString() ?? '';

final String title =
notification['title']?.toString() ?? '';

final String message =
notification['message']?.toString() ?? '';

final String time =
notification['time']?.toString() ?? '';

return Container(
margin: const EdgeInsets.only(
bottom: 12,
),
padding: const EdgeInsets.all(16),

decoration: BoxDecoration(
color: isRead
? Colors.white
    : const Color(0xFFF8FBFF),

borderRadius:
BorderRadius.circular(15),

border: Border.all(
color: isRead
? Colors.black12
    : const Color(0xFF0755B0)
    .withOpacity(0.15),
),

boxShadow: [
BoxShadow(
color:
Colors.black.withOpacity(0.03),
blurRadius: 8,
offset: const Offset(0, 3),
),
],
),

child: Row(
crossAxisAlignment:
CrossAxisAlignment.start,

children: [
// ICON
Container(
width: 44,
height: 44,
decoration: BoxDecoration(
color: _getIconColor(type)
    .withOpacity(0.10),
shape: BoxShape.circle,
),
child: Icon(
_getIcon(type),
color: _getIconColor(type),
size: 22,
),
),

const SizedBox(width: 12),

// CONTENT
Expanded(
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Row(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Expanded(
child: Text(
title,
style: TextStyle(
fontSize: 14,
fontWeight: isRead
? FontWeight.w600
    : FontWeight.bold,
color: Colors.black87,
),
),
),

// GREEN DOT
if (!isRead)
Container(
width: 8,
height: 8,
margin:
const EdgeInsets.only(
left: 6,
top: 5,
),
decoration:
const BoxDecoration(
color:
Color(0xFF22C55E),
shape:
BoxShape.circle,
),
),
],
),

const SizedBox(height: 6),

Text(
message,
style: const TextStyle(
fontSize: 12,
height: 1.45,
color: Colors.black54,
),
),

const SizedBox(height: 8),

Text(
time,
style: const TextStyle(
fontSize: 10,
color: Colors.black38,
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

