import 'package:flutter/material.dart';
import 'package:siyaha/app_data.dart';

class TripDetailScreen extends StatelessWidget {
  const TripDetailScreen({super.key});

  Widget buildSectionTitle(BuildContext context, String title) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
      alignment: Alignment.topRight,
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge!.copyWith(
          color: Colors.blue,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tripId = ModalRoute.of(context)!.settings.arguments as String;
    final selectedTrip = Trips_data.firstWhere((trip) => trip.id == tripId);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedTrip.title,
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(  // 👈 pour éviter l'overflow
        child: Column(
          children: [
            // --- Image ---
            Container(
              height: 300,
              width: double.infinity,
              child: Image.network(
                selectedTrip.imageUrl,
                fit: BoxFit.cover,
              ),
            ),

            // --- Titre Activités ---
            buildSectionTitle(context, "الأنشطة"),

            // --- Liste Activités ---
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              height: 200,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListView.builder(
                itemCount: selectedTrip.activities.length,
                itemBuilder: (ctx, index) => Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: Text(selectedTrip.activities[index]),
                  ),
                ),
              ),
            ),

            // --- Titre Programme ---
            buildSectionTitle(context, "البرنامج"),

            // --- Liste Programme ---
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              height: 200,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListView.builder(
                itemCount: selectedTrip.program.length,
                itemBuilder: (ctx, index) => Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: Text(selectedTrip.program[index]),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}