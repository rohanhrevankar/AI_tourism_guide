import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/tavily_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() =>
      _ChatScreenState();
}

class _ChatScreenState
    extends State<ChatScreen> {

  final TextEditingController controller =
      TextEditingController();

  final TavilyService tavily =
      TavilyService();

  List<Map<String, dynamic>> messages = [];

  bool loading = false;

  Future<void> sendMessage() async {

    if (controller.text.trim().isEmpty) {
      return;
    }

    String userMessage =
        controller.text.trim();

    setState(() {

      messages.add({
        "text": userMessage,
        "isUser": true,
      });

      loading = true;
    });

    controller.clear();

    try {

      final aiResponse =
          await tavily.searchTravel(
              userMessage);

      setState(() {

        messages.add({
          "text": aiResponse,
          "isUser": false,
        });

        loading = false;
      });

    } catch (e) {

      setState(() {

        messages.add({
          "text": "Error: $e",
          "isUser": false,
        });

        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,

        title: Text(
          "AI Travel Assistant",

          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [

          Expanded(
            child: messages.isEmpty

                ? Center(
                    child: Text(
                      "Ask me to plan your trip ✈️",

                      style:
                          GoogleFonts.poppins(
                        color:
                            Colors.white54,

                        fontSize: 18,
                      ),
                    ),
                  )

                : ListView.builder(
                    padding:
                        const EdgeInsets
                            .all(20),

                    itemCount:
                        messages.length,

                    itemBuilder:
                        (context, index) {

                      final message =
                          messages[index];

                      bool isUser =
                          message["isUser"];

                      return Align(
                        alignment: isUser

                            ? Alignment
                                .centerRight

                            : Alignment
                                .centerLeft,

                        child: Container(
                          constraints:
                              const BoxConstraints(
                            maxWidth: 300,
                          ),

                          margin:
                              const EdgeInsets
                                  .only(
                            bottom: 15,
                          ),

                          padding:
                              const EdgeInsets
                                  .all(16),

                          decoration:
                              BoxDecoration(
                            color: isUser

                                ? Colors
                                    .limeAccent

                                : Colors
                                    .white12,

                            borderRadius:
                                BorderRadius
                                    .circular(
                                        20),
                          ),

                          child: Text(
                            message["text"],

                            style:
                                GoogleFonts
                                    .poppins(
                              color: isUser

                                  ? Colors
                                      .black

                                  : Colors
                                      .white,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),

          if (loading)

            const Padding(
              padding:
                  EdgeInsets.all(10),

              child:
                  CircularProgressIndicator(
                color:
                    Colors.limeAccent,
              ),
            ),

          Padding(
            padding:
                const EdgeInsets.all(15),

            child: Row(
              children: [

                Expanded(
                  child: TextField(
                    controller:
                        controller,

                    style:
                        const TextStyle(
                      color:
                          Colors.white,
                    ),

                    decoration:
                        InputDecoration(
                      hintText:
                          "Ask AI about your trip...",

                      hintStyle:
                          const TextStyle(
                        color:
                            Colors.white54,
                      ),

                      filled: true,

                      fillColor:
                          Colors.white12,

                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    30),

                        borderSide:
                            BorderSide
                                .none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                    width: 10),

                GestureDetector(

                  onTap: sendMessage,

                  child: Container(
                    padding:
                        const EdgeInsets
                            .all(15),

                    decoration:
                        const BoxDecoration(
                      color:
                          Colors.limeAccent,

                      shape:
                          BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.send,
                      color:
                          Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}