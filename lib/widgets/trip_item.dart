import 'package:flutter/material.dart';
import '../models/trip.dart';

class TripItem extends StatelessWidget {
  final String title, imageUrl,id;
  final int duration;
  final TripType tripType;
  final Season season;

  TripItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.duration,
    required this.tripType,
    required this.season,
  });

  void selecteTrip(BuildContext context) {
    Navigator.of(context).pushNamed(
      '/trip-dtail',
      arguments:id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()=> selecteTrip(context),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 7,
        margin: EdgeInsets.all(10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            // 👈 Column pour séparer image et infos
            children: [
              Stack(
                children: [
                  Image.network(
                    imageUrl,
                    height: 250,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                  Positioned.fill(
                    child: Container(
                      alignment: Alignment.bottomRight,
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            const Color.fromARGB(8, 0, 0, 0),
                            Colors.black,
                          ],
                        ),
                      ),
                      child: Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          overflow: TextOverflow.fade,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // --- Infos en dessous de l'image ---
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.today, color: Colors.amber),
                        SizedBox(width: 6),
                        Text("$duration يوم"),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.wb_sunny, color: Colors.amber),
                        SizedBox(width: 6),
                        Text(season.name),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.family_restroom, color: Colors.amber),
                        SizedBox(width: 6),
                        Text(tripType.name),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
