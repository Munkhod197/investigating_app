import 'package:flutter/material.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  static const _darkGreen = Color(0xFF12351B);
  static const _green = Color(0xFF1B7F34);
  static const _lightGreen = Color(0xFFEAF8EE);
  static const _bgColor = Color(0xFFF4FFF6);

  @override
  Widget build(BuildContext context) {
    final articles = [
      {
        "title": "Why 1.5°C Matters",
        "emoji": "🌍",
        "time": "5 min read",
        "desc":
            "Small temperature increases can cause major climate disasters."
      },
      {
        "title": "Plastic Pollution Crisis",
        "emoji": "🧴",
        "time": "4 min read",
        "desc":
            "Millions of tons of plastic enter oceans and harm wildlife."
      },
      {
        "title": "Amazon Deforestation",
        "emoji": "🌳",
        "time": "6 min read",
        "desc":
            "Forests absorb carbon and protect biodiversity around Earth."
      },
      {
        "title": "Renewable Energy Rise",
        "emoji": "⚡",
        "time": "3 min read",
        "desc":
            "Solar and wind energy are becoming cleaner and cheaper."
      },
    ];

    return Scaffold(
      backgroundColor: _bgColor,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF4FFF6),
              Color(0xFFE5F7EA),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ================= HEADER =================

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Learn',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Explore eco knowledge 🌱',
                          style: TextStyle(
                            fontSize: 15,
                            color: Color(0xFF5B6B5D),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF1B7F34),
                            Color(0xFF58D16B),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.2),
                            blurRadius: 18,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.menu_book_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ================= HERO CARD =================

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(26),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF1B7F34),
                        Color(0xFF4BCB6A),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.2),
                        blurRadius: 24,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Learn Sustainability Fast',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Short articles, practical examples and real-world environmental topics.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 22),

                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Learning started 🚀"),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: _green,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: const Text(
                          "Start Learning",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // ================= TITLE =================

                const Text(
                  "Popular Articles",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: _darkGreen,
                  ),
                ),

                const SizedBox(height: 18),

                // ================= ARTICLES =================

                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: articles.length,
                    itemBuilder: (_, i) {
                      final article = articles[i];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ArticleDetailScreen(
                                title: article["title"]!,
                                emoji: article["emoji"]!,
                                desc: article["desc"]!,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 18),
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 16,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 72,
                                height: 72,
                                decoration: BoxDecoration(
                                  color: _lightGreen,
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child: Center(
                                  child: Text(
                                    article["emoji"]!,
                                    style: const TextStyle(fontSize: 34),
                                  ),
                                ),
                              ),

                              const SizedBox(width: 18),

                              // TEXT
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      article["title"]!,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: _darkGreen,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      article["desc"]!,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF667266),
                                        height: 1.5,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.access_time_rounded,
                                          size: 16,
                                          color: _green,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          article["time"]!,
                                          style: const TextStyle(
                                            color: _green,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 10),

                              const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 18,
                                color: _green,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= DETAIL SCREEN =================

class ArticleDetailScreen extends StatelessWidget {
  final String title;
  final String emoji;
  final String desc;

  const ArticleDetailScreen({
    super.key,
    required this.title,
    required this.emoji,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4FFF6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B7F34),
        elevation: 0,
        title: Text(title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                emoji,
                style: const TextStyle(fontSize: 90),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              title,
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Color(0xFF12351B),
              ),
            ),

            const SizedBox(height: 18),

            Text(
              desc,
              style: const TextStyle(
                fontSize: 16,
                height: 1.8,
                color: Color(0xFF5B6B5D),
              ),
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Text(
                'Sustainability means meeting our needs without harming future generations. Every small action matters 🌱',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.7,
                  color: Color(0xFF4E5E50),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}