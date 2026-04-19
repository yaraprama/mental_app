import 'package:flutter/material.dart';

class JournalPage extends StatefulWidget {
  const JournalPage({super.key});

  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  int selectedDay = 2;
  bool isShort = true;

  final List<String> days = ["Sen", "Sel", "Rab", "Kam", "Jum", "Sab", "Min"];

  final List<Map<String, String>> journals = [
    {
      "text": "Hari ini capek banget...\nkerjaan numpuk 😔",
      "emoji": "😔"
    },
    {
      "text": "Aku seneng banget hari ini!\ntarget tercapai 🎉",
      "emoji": "😄"
    },
    {
      "text": "Lagi overthinking soal masa depan...",
      "emoji": "😕"
    },
  ];

  final List<Color> journalColors = [
    Colors.deepPurple,
    Colors.purple.shade200,
    Colors.brown.shade300,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 20),

                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Hi, vans 👋",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    CircleAvatar(
                      backgroundImage:
                          AssetImage("assets/images/profile.jpg"),
                    )
                  ],
                ),

                const SizedBox(height: 6),

                const Text(
                  "Maret, 2026",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 16),

                // LIST HARI
                SizedBox(
                  height: 70,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 7,
                    itemBuilder: (context, index) {
                      final isSelected = selectedDay == index;

                      return GestureDetector(
                        onTap: () {
                          setState(() => selectedDay = index);
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          child: Column(
                            children: [
                              Text(
                                days[index],
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.amber
                                      : Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 6,
                                    )
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    "${index + 1}",
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // MY JOURNAL
                const Text(
                  "My Journal",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 120,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.pink, Colors.redAccent],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: const Text(
                          "Tulis perasaanmu hari ini...",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      height: 120,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                          )
                        ],
                      ),
                      child: const Center(
                        child: Icon(Icons.add, size: 30, color: Colors.amber),
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 24),

                // TIPE JOURNAL
                const Text(
                  "Tipe Journal",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    _chip("Panjang", !isShort),
                    const SizedBox(width: 10),
                    _chip("Singkat", isShort),
                  ],
                ),

                const SizedBox(height: 20),

                // LIST JOURNAL
                SizedBox(
                  height: 140,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: journals.length,
                    itemBuilder: (context, index) {
                      final item = journals[index];

                      return Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: journalColors[index],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item["emoji"]!,
                              style: const TextStyle(fontSize: 20),
                            ),
                            const SizedBox(height: 10),
                            Expanded(
                              child: Text(
                                item["text"]!,
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const Text(
                              "Anonim",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),

                // 🔥 BAGIAN TAMBAHAN BIAR GA KOSONG
                const Text(
                  "Daily Insight 💡",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    "Menulis jurnal setiap hari dapat membantu mengurangi stres dan meningkatkan kesehatan mental.",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chip(String text, bool active) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isShort = text == "Singkat";
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: active ? Colors.amber : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}