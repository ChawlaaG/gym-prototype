class User {
  final String id;
  final String name;
  final String email;
  final String photoUrl;
  final int points;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.photoUrl,
    required this.points,
  });
}

class GymClass {
  final String id;
  final String title;
  final String instructor;
  final String time;
  final String duration;
  final String imageUrl;
  bool isBooked;

  GymClass({
    required this.id,
    required this.title,
    required this.instructor,
    required this.time,
    required this.duration,
    required this.imageUrl,
    this.isBooked = false,
  });
}

class LeaderboardEntry {
  final String id;
  final String name;
  final int points;
  final int rank;
  final String avatarUrl;

  LeaderboardEntry({
    required this.id,
    required this.name,
    required this.points,
    required this.rank,
    required this.avatarUrl,
  });
}
