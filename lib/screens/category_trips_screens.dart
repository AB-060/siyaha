import 'package:flutter/material.dart';
import 'package:siyaha/app_data.dart';
import 'package:siyaha/widgets/trip_item.dart';

class CategoryTripsScreens extends StatelessWidget {
  const CategoryTripsScreens({super.key});
  @override
  Widget build(BuildContext context) {
    final routeArgiment =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    final tripFilter = Trips_data.where((trip) {
      return trip.categories.contains(routeArgiment['id']);
    }).toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(
          child: Text(
            routeArgiment['titel']!,
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      body: ListView.builder(
        itemBuilder: (ctx, index) {
          return TripItem(
            id:tripFilter[index].id,
            title: tripFilter[index].title,
             imageUrl: tripFilter[index].imageUrl,
              duration: tripFilter[index].duration,
               tripType: tripFilter[index].tripType,
                season: tripFilter[index].season
          );
        },
        itemCount: tripFilter.length,
      ),
    );
  }
}
