import 'package:flutter/material.dart';
import 'package:siyaha/screens/category_trips_screens.dart';
import 'package:siyaha/screens/tabs_screen.dart';
import 'package:siyaha/screens/trip_detail_screens.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel app',
      home: TabsScreen(),
      routes: {
        '/category-trips':(ctx)=>CategoryTripsScreens(),
        '/trip-dtail':(ctx)=>TripDetailScreen(),
      },
    );
  }
}
