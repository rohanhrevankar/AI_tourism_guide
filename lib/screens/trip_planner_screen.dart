import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/gemini_service.dart';

class TripPlannerScreen extends StatefulWidget {
  const TripPlannerScreen({super.key});

  @override
  State<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends State<TripPlannerScreen> {
  final destinationController = TextEditingController();
  final daysController = TextEditingController();
  final budgetController = TextEditingController();

  final GeminiService gemini = GeminiService();

  bool loading = false;
  String result = "";

  Future<void> generateTrip() async {
    if (destinationController.text.isEmpty ||
        daysController.text.isEmpty ||
        budgetController.text.isEmpty) {
      return;
    }

    setState(() {
      loading = true;
      result = "";
    });

    String prompt =
        "Plan a ${daysController.text} days trip to ${destinationController.text} "
        "under budget ₹${budgetController.text}. Include day-wise places, food, hotels, travel tips and estimated cost.";

    String response = await gemini.sendMessage(prompt);

    setState(() {
      result = response;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          "AI Trip Planner",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            inputBox("Destination", destinationController),
            const SizedBox(height: 15),
            inputBox("Number of Days", daysController),
            const SizedBox(height: 15),
            inputBox("Budget in ₹", budgetController),
            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: generateTrip,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.limeAccent,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  "Generate Trip Plan",
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            if (loading)
              const CircularProgressIndicator(color: Colors.limeAccent),

            if (result.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  result,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget inputBox(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.white12,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}