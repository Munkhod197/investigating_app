import 'package:flutter/material.dart';

const darkGreen = Color(0xFF12351B);
const green = Color(0xFF1B7F34);
const lightGreen = Color(0xFFEAF8EE);
const correctColor = Color(0xFFDDF5E3);
const wrongColor = Color(0xFFFFD9D7);

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final questions = [
    {
      'question': 'What percentage of plastic waste is recycled globally?',
      'answers': ['9%', '24%', '50%', '75%'],
      'correct': 0,
    },
    {
      'question': 'Which energy source creates the most CO₂ emissions?',
      'answers': ['Solar', 'Coal', 'Wind', 'Hydro'],
      'correct': 1,
    },
    {
      'question': 'Which gas contributes most to global warming?',
      'answers': ['Oxygen', 'Hydrogen', 'Carbon Dioxide', 'Nitrogen'],
      'correct': 2,
    },
    {
      'question': 'What helps reduce plastic pollution?',
      'answers': [
        'Using reusable bags',
        'Burning plastic',
        'Throwing trash in rivers',
        'Using more packaging'
      ],
      'correct': 0,
    },
  ];

  int currentQuestion = 0;
  int score = 0;
  bool finished = false;
  int? selectedAnswer;

  void answer(int index) {
    if (selectedAnswer != null) return;

    final correctIndex = questions[currentQuestion]['correct'] as int;

    setState(() {
      selectedAnswer = index;

      if (index == correctIndex) {
        score++;
      }
    });

    Future.delayed(const Duration(milliseconds: 900), () {
      if (currentQuestion < questions.length - 1) {
        setState(() {
          currentQuestion++;
          selectedAnswer = null;
        });
      } else {
        setState(() {
          finished = true;
        });
      }
    });
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      finished = false;
      selectedAnswer = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      return buildResultScreen();
    }

    final q = questions[currentQuestion];
    final answers = q['answers'] as List<String>;
    final correctIndex = q['correct'] as int;

    return Scaffold(
      backgroundColor: const Color(0xFFF4FFF6),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF4FFF6),
              Color(0xFFE4F6E8),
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
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Eco Quiz",
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: darkGreen,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Test your sustainability knowledge 🌍",
                            style: TextStyle(
                              color: Color(0xFF647064),
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: 62,
                      height: 62,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF1B7F34),
                            Color(0xFF58D16B),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Icon(
                        Icons.quiz_rounded,
                        color: Colors.white,
                        size: 34,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ================= PROGRESS =================

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Question ${currentQuestion + 1}/${questions.length}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "Score: $score",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: green,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: (currentQuestion + 1) / questions.length,
                    minHeight: 10,
                    backgroundColor: lightGreen,
                    color: green,
                  ),
                ),

                const SizedBox(height: 30),

                // ================= QUESTION CARD =================

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(26),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.lightbulb_rounded,
                        color: green,
                        size: 42,
                      ),

                      const SizedBox(height: 18),

                      Text(
                        q['question'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: darkGreen,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // ================= ANSWERS =================

                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: answers.length,
                    itemBuilder: (_, i) {
                      final option = answers[i];

                      final isSelected = selectedAnswer == i;
                      final isCorrect = i == correctIndex;

                      Color bgColor = Colors.white;
                      Color textColor = darkGreen;
                      IconData? icon;

                      if (selectedAnswer != null) {
                        if (isSelected && isCorrect) {
                          bgColor = correctColor;
                          textColor = green;
                          icon = Icons.check_circle;
                        } else if (isSelected && !isCorrect) {
                          bgColor = wrongColor;
                          textColor = Colors.red;
                          icon = Icons.cancel;
                        } else if (isCorrect) {
                          bgColor = correctColor;
                          textColor = green;
                          icon = Icons.check_circle;
                        }
                      }

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: ElevatedButton(
                          onPressed: () => answer(i),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: bgColor,
                            foregroundColor: textColor,
                            elevation: 0,
                            padding: const EdgeInsets.all(22),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                              side: BorderSide(
                                color: selectedAnswer == null
                                    ? const Color(0xFFE3ECE5)
                                    : Colors.transparent,
                              ),
                            ),
                          ),

                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  option,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    color: textColor,
                                  ),
                                ),
                              ),

                              if (icon != null)
                                Icon(
                                  icon,
                                  color: textColor,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // ================= FOOTER =================

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: lightGreen,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.eco_rounded,
                        color: green,
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          "${questions.length - currentQuestion - 1} questions remaining",
                          style: const TextStyle(
                            color: darkGreen,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= RESULT SCREEN =================

  Widget buildResultScreen() {
    final percent = ((score / questions.length) * 100).round();

    String message = "Good effort 🌱";

    if (percent >= 80) {
      message = "Excellent job! 🌍";
    } else if (percent >= 50) {
      message = "Nice work 🌿";
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF4FFF6),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(34),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 24,
                  offset: const Offset(0, 14),
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: lightGreen,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const Icon(
                    Icons.emoji_events_rounded,
                    color: green,
                    size: 64,
                  ),
                ),

                const SizedBox(height: 28),

                const Text(
                  "Quiz Complete!",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  "$score / ${questions.length}",
                  style: const TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: green,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color(0xFF647064),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: restartQuiz,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    icon: const Icon(Icons.restart_alt_rounded),
                    label: const Text(
                      "Restart Quiz",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: restartQuiz,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: green,
                      side: const BorderSide(color: green),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    icon: const Icon(Icons.explore_rounded),
                    label: const Text(
                      "Explore More",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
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