import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 243, 243, 243),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.shade300)),
          child: Row(
            children: <Widget>[
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.arrow_back_ios,
                      color: Color(0xff231212), size: 20),
                ),
              ),
              Expanded(
                child: TextField(
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: "Where we go?",
                    hintStyle: TextStyle(color: Colors.black54, fontSize: 16),
                    border: InputBorder.none,
                  ),
                  style: TextStyle(color: Color(0xff231212), fontSize: 16),
                  cursorColor: Color(0xff231212),
                  // onSubmitted: (query) => print("Search for: $query"),
                ),
              ),
              // const Icon(Icons.close, color: Color(0xff231212)),
              // const SizedBox(width: 8),
            ],
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.travel_explore, size: 50, color: Colors.grey),
            SizedBox(height: 10),
            Text("let's find destinations",
                style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
