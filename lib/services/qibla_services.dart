import 'dart:convert';
import 'package:http/http.dart' as http;

class QiblaService {

  static Future<double> getQiblaDirection({
    required double latitude,
    required double longitude,
  }) async {

    final url = Uri.parse(
      'https://api.aladhan.com/v1/qibla/$latitude/$longitude',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return data['data']['direction'].toDouble();
    }

    throw Exception('Failed to load qibla direction');
  }
}