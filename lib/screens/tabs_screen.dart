import 'package:flutter/material.dart';
import 'package:siyaha/screens/categoris_screens.dart';
import 'package:siyaha/screens/star_screen.dart';

class TabsScreen extends StatelessWidget {
  const TabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text(
            "Delile Sya7i",
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,  // 👈 ligne sous l'onglet actif
            overlayColor: WidgetStateProperty.all(Colors.white24), // ✅ corrigé
            tabs: [
              Tab(
                icon: Icon(Icons.dashboard, color: Colors.white),
                text: "تصنيفات",
              ),
              Tab(
                icon: Icon(Icons.star, color: Colors.white),
                text: "مفضلة",
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            CategorisScrens(),
            StarScreen(),
          ],
        ),
      ),
    );
  }
}