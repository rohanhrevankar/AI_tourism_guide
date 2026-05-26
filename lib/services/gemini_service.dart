import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  final model = GenerativeModel(
    model: 'models/gemini-2.5-flash',
    apiKey: 'AIzaSyBZIo_Xsuy7kUgpal7tw2-2-1QYzesRkNg',
  );

  Future<String> sendMessage(String message) async {
    try {
      final response = await model.generateContent([
        Content.text(
          "You are an AI tourism guide. Create travel plans, hotel suggestions, restaurant suggestions, budget tips and day-wise itinerary.\n\nUser: $message",
        ),
      ]);

      return response.text ?? "No response from AI";
    } catch (e) {
      return "Error: $e";
    }
  }
}