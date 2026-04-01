enum TripType { Exploration, Recovery, Activities }
enum Season { Winter, Summer, Spring }

class Trip {
  final String id;
  final List<String> categories;
  final String title;
  final String imageUrl;
  final int duration;
  final List<String> activities;
  final List<String> program;
  final TripType tripType;
  final Season season;
  final bool isInSummer;
  final bool isForFamilies;
  final bool isInWinter;

  const Trip({
    required this.id,
    required this.categories,
    required this.title,
    required this.imageUrl,
    required this.duration,
    required this.activities,
    required this.program,
    required this.tripType,
    required this.season,
    required this.isInSummer,
    required this.isForFamilies,
    required this.isInWinter,
  });
}