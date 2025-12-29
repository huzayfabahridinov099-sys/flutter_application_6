import 'package:flutter/material.dart';
import 'package:flutter_application_6/storypage.dart';
import 'package:flutter_application_6/util/story_circles.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  void _openStory() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => StoryPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(title: const Text('S T O R I Y E S')),
      body: Column(
        children: [
          SizedBox(
            height: 100,
            child: ListView.builder(
              itemCount: 6,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return StoryCircles(function: _openStory);
              },
            ),
          ),
        ],
      ),
    );
  }
}
