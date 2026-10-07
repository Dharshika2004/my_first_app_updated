import 'dart:convert';
import 'package:flutter/services.dart';

Future<Map<String, dynamic>> loadUiData() async {
  try {
    final String jsonString = await rootBundle.loadString(
      'lib/data/ui_data.json',
    );

    final Map<String, dynamic> data =
    json.decode(jsonString);

    return data;
  } catch (e) {
    throw Exception(
      'Unable to load ui_data.json: $e',
    );
  }
}

Future<Map<String, dynamic>> loadPageData(
    String pageName,
    ) async {
  final Map<String, dynamic> data =
  await loadUiData();

  if (!data.containsKey(pageName)) {
    throw Exception(
      '$pageName not found in ui_data.json',
    );
  }

  final pageData = data[pageName];

  if (pageData is! Map) {
    throw Exception(
      '$pageName is not a valid object',
    );
  }

  return Map<String, dynamic>.from(pageData);
}