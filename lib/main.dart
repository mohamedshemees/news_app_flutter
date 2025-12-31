import 'package:flutter/material.dart';
import 'package:newsapp/presentation/Colors.dart';
import 'package:newsapp/presentation/screens/home/HomeScreen.dart';
import 'package:newsapp/presentation/screens/details/ArticleDetails.dart';
import 'package:newsapp/presentation/screens/search/SearchResultScreen.dart';

void main() {
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    debugPrint('STACKTRACE:\n${details.stack}');
  };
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
          HomeScreen.routeName: (context) =>  HomeScreen(),
          SearchResultscreen.routeName: (context) =>  SearchResultscreen(),
        },
      initialRoute: HomeScreen.routeName,
      debugShowCheckedModeBanner: false,
      title: 'NEWS APP',
    );
  }
}
