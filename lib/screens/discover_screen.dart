import 'package:flutter/material.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.0),
        child: Center(
          child: Text('Discover Destinations',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff231212))),
        ),
      ),
      body: Center(
        child: Text('Feed of new articles, photos, and guides!',
            style: TextStyle(color: Colors.grey)),
      ),
    );
  }
}
