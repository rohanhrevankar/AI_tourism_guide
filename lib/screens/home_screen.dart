import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'detail_screen.dart';
import 'hotel_screen.dart';
import 'restaurant_screen.dart';
import 'trip_planner_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                // TOP SECTION

                Row(
                  children: [

                    const CircleAvatar(
                      radius: 25,

                      backgroundImage: NetworkImage(
                        'https://i.pravatar.cc/300',
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(
                            "Hi, Rohan",

                            style:
                                GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),

                          Text(
                            "Good Morning",

                            style:
                                GoogleFonts.poppins(
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      padding:
                          const EdgeInsets.all(10),

                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.white12,
                        ),

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.notifications_none,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                // TITLE

                RichText(
                  text: TextSpan(
                    children: [

                      TextSpan(
                        text: 'Ready For Your ',

                        style:
                            GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      TextSpan(
                        text: 'Next\nAdventure?',

                        style:
                            GoogleFonts.poppins(
                          color: Colors.limeAccent,
                          fontSize: 34,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // SEARCH BAR

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 5,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white12,

                    borderRadius:
                        BorderRadius.circular(40),
                  ),

                  child: TextField(
                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration: InputDecoration(
                      border: InputBorder.none,

                      icon: const Icon(
                        Icons.search,
                        color: Colors.white54,
                      ),

                      hintText:
                          "Search destination",

                      hintStyle:
                          GoogleFonts.poppins(
                        color: Colors.white54,
                      ),

                      suffixIcon: const Icon(
                        Icons.mic,
                        color: Colors.limeAccent,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                // AI PICKS TITLE

                Text(
                  "AI Picks for You",

                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // BALI CARD

                GestureDetector(

                  onTap: () {

                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            const DetailScreen(),
                      ),
                    );
                  },

                  child: Container(
                    height: 320,
                    width: double.infinity,

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(35),

                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://images.pexels.com/photos/2166553/pexels-photo-2166553.jpeg',
                        ),

                        fit: BoxFit.cover,
                      ),
                    ),

                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(
                                35),

                        gradient: LinearGradient(
                          begin:
                              Alignment.bottomCenter,

                          end: Alignment.topCenter,

                          colors: [
                            Colors.black
                                .withOpacity(0.8),

                            Colors.transparent,
                          ],
                        ),
                      ),

                      child: Padding(
                        padding:
                            const EdgeInsets.all(22),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          mainAxisAlignment:
                              MainAxisAlignment.end,

                          children: [

                            Text(
                              "Bali",

                              style:
                                  GoogleFonts
                                      .poppins(
                                color:
                                    Colors.white,

                                fontSize: 32,

                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            const SizedBox(
                                height: 5),

                            Text(
                              "Perfect weather this week",

                              style:
                                  GoogleFonts
                                      .poppins(
                                color:
                                    Colors.white70,

                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(
                                height: 20),

                            Align(
                              alignment:
                                  Alignment
                                      .bottomRight,

                              child: Container(
                                padding:
                                    const EdgeInsets
                                        .all(16),

                                decoration:
                                    const BoxDecoration(
                                  color:
                                      Colors
                                          .limeAccent,

                                  shape: BoxShape
                                      .circle,
                                ),

                                child: const Icon(
                                  Icons
                                      .arrow_forward,

                                  color:
                                      Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // HOTEL BUTTON

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.limeAccent,

                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 18,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                                20),
                      ),
                    ),

                    onPressed: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) =>
                              const HotelScreen(),
                        ),
                      );
                    },

                    child: Text(
                      "Find Nearby Hotels",

                      style:
                          GoogleFonts.poppins(
                        color: Colors.black,
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                // RESTAURANT BUTTON

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.white12,

                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 18,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                                20),
                      ),
                    ),

                    onPressed: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) =>
                              const RestaurantScreen(),
                        ),
                      );
                    },

                    child: Text(
                      "Find Restaurants",

                      style:
                          GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                // TRIP PLANNER BUTTON

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.deepPurpleAccent,

                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 18,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                                20),
                      ),
                    ),

                    onPressed: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) =>
                              const TripPlannerScreen(),
                        ),
                      );
                    },

                    child: Text(
                      "Plan My Trip",

                      style:
                          GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                // RECENT TRIPS

                Text(
                  "Recent Trips",

                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [

                    Expanded(
                      child: recentCard(
                        "Rome",

                        "https://images.pexels.com/photos/1797161/pexels-photo-1797161.jpeg",
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: recentCard(
                        "Cusco",

                        "https://images.pexels.com/photos/2356045/pexels-photo-2356045.jpeg",
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget recentCard(
    String title,
    String image,
  ) {

    return Container(
      height: 180,

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(25),

        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),

      child: Container(
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(25),

          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,

            colors: [
              Colors.black.withOpacity(0.8),
              Colors.transparent,
            ],
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(15),

          child: Align(
            alignment: Alignment.bottomLeft,

            child: Text(
              title,

              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight:
                    FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ),
      ),
    );
  }
}