import 'package:flutter/material.dart';

// Import screens
import '../chat/chat_bot_screen.dart';
import '../assessments/assessment_home.dart';
import '../breathing/breathing_screen.dart';
import '../journal/journal_screen.dart';
import '../mood/mood_tracker.dart';
import '../progress/progress_screen.dart';
import '../sleep/sleep_manual.dart';
import '../screen_time/screen_time_screen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeCards(),
    MoodTracker(),
    JournalScreen(),
    ProgressScreen(moodData: [], sleepData: [], screenData: []),
    ChatBotScreen()
  ];

  void _onNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.sentiment_satisfied_alt), label: "Mood"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Journal"),
          BottomNavigationBarItem(
              icon: Icon(Icons.stacked_bar_chart), label: "Progress"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
        ],
      ),
    );
  }
}

class HomeCards extends StatelessWidget {
  Widget buildCard(
      BuildContext context, IconData icon, String title, Widget page) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
                color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
          ],
        ),
        padding: EdgeInsets.all(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.teal),
            SizedBox(height: 8),
            Text(title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hello 👋",
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal)),
            SizedBox(height: 6),
            Text("How are you feeling today?",
                style: TextStyle(color: Colors.black54)),
            SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 18,
                crossAxisSpacing: 18,
                children: [
                  buildCard(context, Icons.sentiment_satisfied_alt,
                      "Mood\nTracker", MoodTracker()),
                  buildCard(context, Icons.book, "Journal", JournalScreen()),
                  buildCard(context, Icons.favorite, "Breathing\nExercise",
                      BreathingScreen()),
                  buildCard(context, Icons.healing, "PHQ-9 / GAD-7\nAssessment",
                      AssessmentHomeScreen()),
                  buildCard(context, Icons.bedtime, "Sleep\nTracker",
                      SleepManualScreen()),
                  buildCard(
                      context,
                      Icons.stacked_bar_chart,
                      "Progress\nCharts",
                      ProgressScreen(
                          moodData: [], sleepData: [], screenData: [])),
                  buildCard(context, Icons.screen_lock_portrait,
                      "Screen Time\nMonitor", ScreenTimeScreen()),
                  buildCard(context, Icons.chat, "AI Wellness\nChatbot",
                      ChatBotScreen()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
