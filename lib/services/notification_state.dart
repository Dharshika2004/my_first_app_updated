
import 'package:flutter/foundation.dart';

class NotificationState {
static final ValueNotifier<int> unreadNotifier =
ValueNotifier<int>(0);

// Notifications that the user has already read
static final Set<String> _readNotifications = {};

// Create a unique ID for every notification
static String _getId(
Map<String, dynamic> notification,
) {
return '${notification['type']}_${notification['title']}';
}

// Initialize / refresh unread count
static void initialize(
List<dynamic> notifications,
) {
int unread = 0;

for (final item in notifications) {
if (item is! Map) {
continue;
}

final Map<String, dynamic> notification =
Map<String, dynamic>.from(item);

final String id = _getId(notification);

// Notifications already marked read in JSON
if (notification['read'] == true) {
_readNotifications.add(id);
}

// Count only notifications that are NOT read
if (!_readNotifications.contains(id)) {
unread++;
}
}

// Update the green indicator
unreadNotifier.value = unread;
}

// Check whether a notification is read
static bool isRead(
Map<String, dynamic> notification,
) {
return _readNotifications.contains(
_getId(notification),
);
}

// Mark one notification as read
static void markAsRead(
Map<String, dynamic> notification,
) {
final String id = _getId(notification);

if (_readNotifications.contains(id)) {
return;
}

_readNotifications.add(id);

if (unreadNotifier.value > 0) {
unreadNotifier.value--;
}
}

// Mark all notifications as read
static void markAllAsRead(
List<dynamic> notifications,
) {
for (final item in notifications) {
if (item is! Map) {
continue;
}

final Map<String, dynamic> notification =
Map<String, dynamic>.from(item);

_readNotifications.add(
_getId(notification),
);
}

unreadNotifier.value = 0;
}

// Get current unread count
static int unreadCount(
List<dynamic> notifications,
) {
int count = 0;

for (final item in notifications) {
if (item is! Map) {
continue;
}

final Map<String, dynamic> notification =
Map<String, dynamic>.from(item);

if (!isRead(notification)) {
count++;
}
}

return count;
}
}
