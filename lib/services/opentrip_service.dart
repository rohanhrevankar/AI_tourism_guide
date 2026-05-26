import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenTripService {
  final String apiKey =
      "5ae2e3f221c38a28845f05b6733fa0bd3b1ab702d3a408afa47a3ec9";

  Future<List<dynamic>> getHotels() async {
    final response = await http.get(
      Uri.parse(
        "https://api.opentripmap.com/0.1/en/places/radius?radius=5000&lon=77.5946&lat=12.9716&kinds=accomodations&format=json&apikey=$apiKey",
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return [];
  }

  Future<List<dynamic>> getRestaurants() async {
    final response = await http.get(
      Uri.parse(
        "https://api.opentripmap.com/0.1/en/places/radius?radius=5000&lon=77.5946&lat=12.9716&kinds=restaurants&format=json&apikey=$apiKey",
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return [];
  }
}