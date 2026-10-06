import 'dart:convert';
import 'package:flutter/services.dart';

class JsonService {
  static Future<Map<String, dynamic>> loadJson(String path) async {
    final jsonString = await rootBundle.loadString(path);
    return jsonDecode(jsonString) as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> loadPage1() {
    return loadJson('assets/data/page1_home.json');
  }

  static Future<Map<String, dynamic>> loadPage2() {
    return loadJson('assets/data/page2_empty_wishlist.json');
  }

  static Future<Map<String, dynamic>> loadPage3() {
    return loadJson('assets/data/page3_course_details.json');
  }

  static Future<Map<String, dynamic>> loadPage4() {
    return loadJson('assets/data/page4_saved_wishlist.json');
  }

  static Future<Map<String, dynamic>> loadNotifications() {
    return loadJson('assets/data/notifications.json');
  }
  static Future<Map<String, dynamic>> loadVerifyCertificate() {
    return loadJson('assets/data/verify_certificate.json');
  }
  static Future<Map<String, dynamic>> loadCertificate() {
    return loadJson('assets/data/certificate.json');
  }
  static Future<Map<String, dynamic>> loadCategoryCourses() {
    return loadJson('assets/data/category_courses.json');
  }
}