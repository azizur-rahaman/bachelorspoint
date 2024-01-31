import 'package:bachelorspoint/porviders/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

const PERSON_PROFILE_PIC = "https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=2864&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";

class Story extends StatelessWidget {
  final List<String> stories = [
    'assets/images/from_meta.png',

    // Add more images or videos as needed
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserProvider>(context, listen: false).user;
    return Scaffold(
      body: Column(
        children: [
          // Header with user information
          Container(
            padding: EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30.0,
                  backgroundImage: AssetImage(provider.photoUrl?? PERSON_PROFILE_PIC),
                ),
                SizedBox(width: 16.0),
                Text(
                  provider.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0,
                  ),
                ),
              ],
            ),
          ),
          // Stories
          Container(
            height: 100.0,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: stories.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    radius: 30.0,
                    backgroundImage: AssetImage(stories[index]),
                  ),
                );
              },
            ),
          ),
          // Story content
          Expanded(
            child: Container(
              child: PageView.builder(
                itemCount: stories.length,
                itemBuilder: (context, index) {
                  return Image.asset(
                    stories[index],
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
          ),
          // Interactive buttons (e.g., like, comment, send)
          Container(
            padding: EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: Icon(Icons.favorite_border),
                  onPressed: () {
                    // Handle like button press
                  },
                ),
                IconButton(
                  icon: Icon(Icons.comment),
                  onPressed: () {
                    // Handle comment button press
                  },
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    // Handle send button press
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}