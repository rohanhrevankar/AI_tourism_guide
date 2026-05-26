import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [

          // MAP IMAGE

          SizedBox(
            height: MediaQuery.of(context).size.height,

            child: Image.network(
              "https://images.unsplash.com/photo-1524661135-423995f22d0b",

              fit: BoxFit.cover,
            ),
          ),

          // DARK OVERLAY

          Container(
            color: Colors.black.withOpacity(0.45),
          ),

          // CONTENT

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  // TOP BAR

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [

                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(
                            "Travel Itinerary",

                            style:
                                GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          Text(
                            "April 4, 2025 - Auckland",

                            style:
                                GoogleFonts.poppins(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),

                      Container(
                        padding:
                            const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: Colors.white10,
                          shape: BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.notifications_none,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // DAY SELECTOR

                  SizedBox(
                    height: 70,

                    child: ListView(
                      scrollDirection: Axis.horizontal,

                      children: [

                        dayButton("1", true),
                        dayButton("2", false),
                        dayButton("3", false),
                        dayButton("4", false),
                        dayButton("5", false),
                        dayButton("6", false),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // GLASS CARD

                  Container(
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.75),

                      borderRadius:
                          BorderRadius.circular(35),
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Row(
                          children: [

                            Container(
                              padding:
                                  const EdgeInsets.all(
                                      10),

                              decoration:
                                  const BoxDecoration(
                                color:
                                    Colors.white10,
                                shape:
                                    BoxShape.circle,
                              ),

                              child: const Icon(
                                Icons.location_city,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(width: 15),

                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(
                                  "Sky Tower",

                                  style:
                                      GoogleFonts
                                          .poppins(
                                    color:
                                        Colors.white,
                                    fontSize: 24,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),

                                Text(
                                  "Landmark",

                                  style:
                                      GoogleFonts
                                          .poppins(
                                    color:
                                        Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "The tallest freestanding structure in the Southern Hemisphere offering panoramic city views.",

                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 25),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,

                          children: [

                            infoItem(
                              Icons.access_time,
                              "4 PM - 6 PM",
                            ),

                            infoItem(
                              Icons.confirmation_num,
                              "Entry \$32",
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          width: double.infinity,

                          child: ElevatedButton(
                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  Colors.limeAccent,

                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                vertical: 18,
                              ),

                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(20),
                              ),
                            ),

                            onPressed: () {},

                            child: Text(
                              "Show Details",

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
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // GENERATE BUTTON

                  Center(
                    child: Container(
                      padding:
                          const EdgeInsets.all(22),

                      decoration: BoxDecoration(
                        color: Colors.limeAccent,
                        shape: BoxShape.circle,

                        boxShadow: [
                          BoxShadow(
                            color: Colors.limeAccent
                                .withOpacity(0.5),

                            blurRadius: 25,
                            spreadRadius: 2,
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons.travel_explore,
                        size: 45,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget dayButton(String day, bool active) {

    return Container(
      margin: const EdgeInsets.only(right: 15),

      child: Column(
        children: [

          Container(
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: active
                  ? Colors.limeAccent
                  : Colors.white10,

              shape: BoxShape.circle,
            ),

            child: Text(
              day,

              style: GoogleFonts.poppins(
                color:
                    active ? Colors.black : Colors.white,

                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "Day",

            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget infoItem(IconData icon, String text) {

    return Row(
      children: [

        Icon(
          icon,
          color: Colors.limeAccent,
        ),

        const SizedBox(width: 8),

        Text(
          text,

          style: GoogleFonts.poppins(
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}