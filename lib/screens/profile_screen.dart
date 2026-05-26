import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              const SizedBox(height: 20),

              const CircleAvatar(
                radius: 60,

                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/300",
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Rohan",

                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "AI Explorer",

                style: GoogleFonts.poppins(
                  color: Colors.white54,
                ),
              ),

              const SizedBox(height: 40),

              profileTile(Icons.favorite, "Saved Trips"),
              profileTile(Icons.settings, "Settings"),
              profileTile(Icons.logout, "Logout"),
            ],
          ),
        ),
      ),
    );
  }

  Widget profileTile(
      IconData icon,
      String title) {

    return Container(
      margin: const EdgeInsets.only(bottom: 20),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white12,

        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            color: Colors.limeAccent,
          ),

          const SizedBox(width: 20),

          Text(
            title,

            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}