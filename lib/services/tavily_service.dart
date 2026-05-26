import 'dart:convert';

import 'package:http/http.dart' as http;

class TavilyService {

  final String apiKey =
      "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";

  Future<String> searchTravel(
      String query) async {

    try {

      final response = await http.post(

        Uri.parse(
          'https://api.tavily.com/search',
        ),

        headers: {
          'Content-Type':
              'application/json',
        },

        body: jsonEncode({

          "api_key": apiKey,

          "query":
              "Travel tourism guide: $query",

          "search_depth": "basic",

          "include_answer": true,

          "max_results": 5,
        }),
      );

      if (response.statusCode == 200) {

        final data =
            jsonDecode(response.body);

        return data["answer"] ??
            "No results found";
      }

      return "Error: ${response.statusCode}";

    } catch (e) {

      return "Error: $e";
    }
  }
}