import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 3),
      () {

        Navigator.pushReplacement(
          context,

          MaterialPageRoute(
            builder: (context) =>
                const MainScreen(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [

          // BACKGROUND IMAGE

          SizedBox.expand(
            child: Image.network(
              "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",

              fit: BoxFit.cover,
            ),
          ),

          // DARK OVERLAY

          Container(
            color: Colors.black.withOpacity(0.6),
          ),

          // CONTENT

          Center(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,

              children: [

                Container(
                  padding:
                      const EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    color: Colors.white10,

                    borderRadius:
                        BorderRadius.circular(30),
                  ),

                  child: const Icon(
                    Icons.travel_explore,
                    color: Colors.limeAccent,
                    size: 80,
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  "AI Tourism Guide",

                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Explore Smartly With AI",

                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 50),

                const CircularProgressIndicator(
                  color: Colors.limeAccent,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}