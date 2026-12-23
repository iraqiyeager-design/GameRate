import 'dart:convert';
import 'package:http/http.dart' as http;
class ApiService {
  static Future<List<Map<String, dynamic>>> searchGames(
      String title) async {
    final uri = Uri.https(
      'www.cheapshark.com',
      '/api/1.0/games',
      {
        'title': title,
        'limit': '10',
      },
    );
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);
      if (decodedData is List) {
        return decodedData.map((game) {
          return Map<String, dynamic>.from(game as Map);
        }).toList();
      }
      throw Exception('Invalid API response format');
    } else {
      throw Exception(
        'API Request Failed: ${response.statusCode}',
      );
    }
  }
}
