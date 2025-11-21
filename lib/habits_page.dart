import 'package:flutter/material.dart';

class HabitsPage extends StatefulWidget {
  const HabitsPage({super.key});

  @override
  State<HabitsPage> createState() => _HabitsPageState();
}

class _HabitsPageState extends State<HabitsPage> {
  bool _water = false;
  bool _study = false;
  bool _workout = false;
  bool _sleep = false;

  String _resultMessage = '';

  void _completeDay() {
    int score = 0;
    if (_water) score++;
    if (_study) score++;
    if (_workout) score++;
    if (_sleep) score++;

    if (score == 0) {
      _resultMessage = 'Try to complete at least one habit tomorrow. You can do it!';
    } else if (score <= 2) {
      _resultMessage = 'Good job! You completed $score habits. Keep improving.';
    } else if (score == 3) {
      _resultMessage = 'Great work! You completed 3 habits today.';
    } else {
      _resultMessage = 'Amazing! You completed all 4 habits today. 🎉';
    }

    setState(() {});
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Day checked! Score: $score')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Habits')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Daily Habit Checklist',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text('Mark the habits you completed today.',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 16),

              Card(
                child: Column(
                  children: [
                    CheckboxListTile(
                      title: const Text('Drink at least 6 glasses of water'),
                      value: _water,
                      onChanged: (v) => setState(() => _water = v ?? false),
                    ),
                    const Divider(height: 0),
                    CheckboxListTile(
                      title: const Text('Study 1 hour'),
                      value: _study,
                      onChanged: (v) => setState(() => _study = v ?? false),
                    ),
                    const Divider(height: 0),
                    CheckboxListTile(
                      title: const Text('Do any workout or walking'),
                      value: _workout,
                      onChanged: (v) => setState(() => _workout = v ?? false),
                    ),
                    const Divider(height: 0),
                    CheckboxListTile(
                      title: const Text('Sleep at least 8 hours'),
                      value: _sleep,
                      onChanged: (v) => setState(() => _sleep = v ?? false),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _completeDay,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Complete My Day'),
                ),
              ),
              const SizedBox(height: 16),

              if (_resultMessage.isNotEmpty)
                Text(_resultMessage, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
