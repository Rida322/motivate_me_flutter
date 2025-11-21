import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'mood_page.dart';
import 'habits_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _quotes = const [
    'Small steps every day lead to big results.',
    'You are stronger than you think.',
    'Focus on progress, not perfection.',
    'Today is a good day to start.',
    'Discipline is the bridge between goals and success.',
    'Your future is created by what you do today, not tomorrow.',
  ];

  String _todayQuote = '';
  String _lastMood = 'No mood saved yet.';

  @override
  void initState() {
    super.initState();
    _pickRandomQuote();
    _loadLastMood();
  }

  void _pickRandomQuote() {
    final random = Random();
    setState(() {
      _todayQuote = _quotes[random.nextInt(_quotes.length)];
    });
  }

  Future<void> _loadLastMood() async {
    final prefs = await SharedPreferences.getInstance();
    final mood = prefs.getString('last_mood');
    setState(() {
      _lastMood = mood ?? 'No mood saved yet.';
    });
  }

  Future<void> _openMoodPage() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MoodPage()),
    );
    _loadLastMood();
  }

  Future<void> _openHabitsPage() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HabitsPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MotivateMe', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Daily Motivation & Productivity Tracker',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 16),

              // Quote Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Today's Motivation",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('"$_todayQuote"', style: const TextStyle(fontSize: 16, height: 1.4)),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: _pickRandomQuote,
                          child: const Text('New Quote'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Last Mood Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Last Saved Mood',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(_lastMood, style: const TextStyle(fontSize: 15)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _openMoodPage,
                  icon: const Icon(Icons.emoji_emotions_outlined),
                  label: const Text("Track Today's Mood"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _openHabitsPage,
                  icon: const Icon(Icons.checklist_outlined),
                  label: const Text("Open Habit Checklist"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
