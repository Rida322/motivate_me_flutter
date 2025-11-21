import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MoodPage extends StatefulWidget {
  const MoodPage({super.key});

  @override
  State<MoodPage> createState() => _MoodPageState();
}

class _MoodPageState extends State<MoodPage> {
  String? _selectedMood;

  final List<String> _moods = [
    '😃 Happy',
    '🙂 Good',
    '😐 Neutral',
    '😞 Sad',
    '😡 Angry',
  ];

  Future<void> _saveMood() async {
    if (_selectedMood == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Please select a mood.')));
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_mood', _selectedMood!);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Mood saved: $_selectedMood')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Today's Mood")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'How do you feel today?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text('Choose a mood that describes your day.',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: _moods.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: RadioListTile<String>(
                      title: Text(_moods[index]),
                      value: _moods[index],
                      groupValue: _selectedMood,
                      onChanged: (value) => setState(() => _selectedMood = value),
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveMood,
                child: const Text('Save Mood'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
