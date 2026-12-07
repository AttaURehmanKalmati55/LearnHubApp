import 'package:flutter/material.dart';
import '../main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List> subjects = [
    {'name': 'Java', 'icon': Icons.coffee, 'level': 'Core & OOP'},
    {'name': 'MySQL', 'icon': Icons.storage, 'level': 'Database & SQL'},
    {'name': 'Flutter', 'icon': Icons.flutter_dash, 'level': 'Mobile UI & Dart'},
    {'name': 'C++', 'icon': Icons.memory, 'level': 'Programming & STL'},
    {'name': 'HTML', 'icon': Icons.html, 'level': 'Web Structure'},
    {'name': 'CSS', 'icon': Icons.style, 'level': 'Web Styling & Layout'},
    {'name': 'JavaScript', 'icon': Icons.javascript, 'level': 'Frontend & ES6'},
    {'name': 'Python', 'icon': Icons.code, 'level': 'Scripting & Logic'},
    {'name': 'Laravel', 'icon': Icons.layers, 'level': 'PHP Backend'},
    {'name': 'Node.js', 'icon': Icons.dns, 'level': 'JS Server Runtime'},
    {'name': 'Networking', 'icon': Icons.lan, 'level': 'Protocols & OSI'},
  ];

  void _openSubjectCourse(String subject) {
    AppSession.selectedSubject = subject;
    Navigator.pushNamed(context, '/course-details').then((_) {
      setState(() {});
    });
  }

  void _openSubjectQuiz(String subject) {
    AppSession.selectedSubject = subject;
    Navigator.pushNamed(context, '/quiz').then((_) {
      setState(() {});
    });
  }

  void _onNavTap(int index) {
    if (index == 0) {
      setState(() => _selectedIndex = 0);
    } else if (index == 1) {
      Navigator.pushNamed(context, '/course-details').then((_) {
        setState(() {});
      });
    } else if (index == 2) {
      Navigator.pushNamed(context, '/quiz').then((_) {
        setState(() {});
      });
    } else if (index == 3) {
      Navigator.pushNamed(context, '/profile').then((_) {
        setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF140E3A);
    const yellow = Color(0xFFF6C828);
    const cardBg = Color(0xFFF2F3F7);

    final String userName =
        AppSession.userName.isEmpty ? 'Learner' : AppSession.userName;
    final double progressValue =
        (AppSession.completedQuizzes / subjects.length).clamp(0.0, 1.0);
    final int progressPercent = (progressValue * 100).round();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: navy,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'LearnHub',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/profile')
                        .then((_) => setState(() {})),
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, color: navy, size: 22),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: navy,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi, $userName',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Select any subject to start learning or take a 10-question quiz',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: cardBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Your Progress',
                            style: TextStyle(
                              color: navy,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Quizzes Completed: ${AppSession.completedQuizzes} of ${subjects.length}',
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: progressValue,
                              minHeight: 11,
                              backgroundColor: const Color(0xFFD5D8E2),
                              valueColor:
                                  const AlwaysStoppedAnimation<Color>(yellow),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '$progressPercent% Complete',
                            style: const TextStyle(
                              color: navy,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'All Subjects (10 Questions Each)',
                      style: TextStyle(
                        color: navy,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...subjects.map((item) {
                      final String name = item['name'] as String;
                      final IconData icon = item['icon'] as IconData;
                      final String level = item['level'] as String;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: cardBg,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(icon, color: navy, size: 26),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: InkWell(
                                onTap: () => _openSubjectCourse(name),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      name,
                                      style: const TextStyle(
                                        color: navy,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '$level • 10 Questions',
                                      style: const TextStyle(
                                        color: Colors.black54,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () => _openSubjectQuiz(name),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: yellow,
                                foregroundColor: navy,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Quiz',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        backgroundColor: navy,
        selectedItemColor: yellow,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Quiz'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
