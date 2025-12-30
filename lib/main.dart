import 'package:flutter/material.dart';
import 'package:newsapp/presentation/Colors.dart';
import 'package:newsapp/presentation/screens/home/HomeScreen.dart';
import 'package:newsapp/presentation/screens/details/ArticleDetails.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        routes: {
          ArticleDetailsScreen.routeName: (context) =>
          const ArticleDetailsScreen(),
        },

      debugShowCheckedModeBanner: false,
      title: 'NEWS APP',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: BRAND_BLUE_10,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Explore",
                style: TextStyle(
                  fontFamily: "Inter",
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: TEXT_PRIMARY,
                ),
              ),
              Icon(Icons.search_outlined, size: 16.0, color: TEXT_PRIMARY),
            ],
          ),
        ),
        body: Homescreen(),
      ),
    );
  }
}
