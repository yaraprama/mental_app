import 'package:flutter/material.dart';
import 'mood_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> moods = const [
    {
      "image": "assets/images/happy.png",
      "title": "Bahagia",
    },
    {
      "image": "assets/images/excited.png",
      "title": "Semangat",
    },
    {
      "image": "assets/images/boring.png",
      "title": "Bosan",
    },
    {
      "image": "assets/images/proud.png",
      "title": "Bangga",
    },
    {
      "image": "assets/images/sad.png",
      "title": "Sedih",
    },
    {
      "image": "assets/images/broken heart.png",
      "title": "Terluka Perasaan",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),

     

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Hi, Vans 👋",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage:
                        AssetImage("assets/images/profile.jpg"),
                  )
                ],
              ),

              const SizedBox(height: 100),

              const Center(
                child: Text(
                  "BAGAIMANA MOOD\nANDA HARI INI?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 100),

              // Grid Mood
              Expanded(
                child: GridView.builder(
                  itemCount: moods.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    final mood = moods[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MoodDetailPage(
                              image: mood["image"]!,
                              title: mood["title"]!,
                            ),
                          ),
                        );
                      },
                      child: Image.asset(mood["image"]!),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}