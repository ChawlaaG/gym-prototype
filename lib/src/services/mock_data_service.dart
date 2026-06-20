import 'package:flutter/material.dart';
import 'package:gym_prototype/src/models/models.dart';

class MockDataService extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;

  final List<GymClass> _classes = [
    GymClass(
      id: '1',
      title: 'Neon Yoga Flow',
      instructor: 'Sarah Connor',
      time: '10:00 AM',
      duration: '60 min',
      imageUrl: 'https://images.unsplash.com/photo-1552196563-55cd4e45efb3?q=80&w=600&auto=format&fit=crop',
    ),
    GymClass(
      id: '2',
      title: 'Cyber HIIT',
      instructor: 'Major Kusanagi',
      time: '2:00 PM',
      duration: '45 min',
      imageUrl: 'https://images.unsplash.com/photo-1517963879466-e9b5ce382569?q=80&w=600&auto=format&fit=crop',
    ),
    GymClass(
      id: '3',
      title: 'Night City Boxing',
      instructor: 'Johnny Silverhand',
      time: '6:30 PM',
      duration: '90 min',
      imageUrl: 'https://images.unsplash.com/photo-1599058945522-28d584b6f0ff?q=80&w=600&auto=format&fit=crop',
    ),
  ];

  final List<LeaderboardEntry> _leaderboard = [
    LeaderboardEntry(id: 'u1', name: 'Alex M.', points: 2450, rank: 1, avatarUrl: 'https://i.pravatar.cc/150?u=a1'),
    LeaderboardEntry(id: 'u2', name: 'Jenna O.', points: 2300, rank: 2, avatarUrl: 'https://i.pravatar.cc/150?u=a2'),
    LeaderboardEntry(id: 'u3', name: 'You', points: 2150, rank: 3, avatarUrl: 'https://i.pravatar.cc/150?u=me'),
    LeaderboardEntry(id: 'u4', name: 'Marcus R.', points: 1900, rank: 4, avatarUrl: 'https://i.pravatar.cc/150?u=a4'),
    LeaderboardEntry(id: 'u5', name: 'Lisa K.', points: 1850, rank: 5, avatarUrl: 'https://i.pravatar.cc/150?u=a5'),
  ];

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  List<GymClass> get classes => _classes;
  List<LeaderboardEntry> get leaderboard => _leaderboard;

  MockDataService() {
    _initData();
  }

  Future<void> _initData() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    _currentUser = User(
      id: 'u3',
      name: 'Cyber Athlete',
      email: email,
      photoUrl: 'https://i.pravatar.cc/300?u=me',
      points: 2150,
    );
    _isLoading = false;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  Future<bool> bookClass(String classId) async {
    final index = _classes.indexWhere((c) => c.id == classId);
    if (index != -1 && !_classes[index].isBooked) {
      _classes[index].isBooked = true;
      notifyListeners();
      return true;
    }
    return false;
  }
}
