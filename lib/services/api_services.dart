// lib/services/prayer_api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

class PrayerApiService {

  // ================= BASE URL =================
  static const String baseUrl =
      'https://api.aladhan.com/v1/timingsByCity';

  // ================= GET PRAYER TIMES =================
  static Future<Map<String, dynamic>>
      getPrayerTimes() async {
    try {

      final Uri url = Uri.parse(
        '$baseUrl?city=Jakarta&country=Indonesia&method=3',
      );

      final response = await http.get(url);

      // ================= SUCCESS =================
      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);

        return data;

      } else {

        throw Exception(
          'Failed to load prayer times',
        );
      }

    } catch (e) {

      throw Exception(
        'Error: $e',
      );
    }
  }
}