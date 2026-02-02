import 'package:flutter/material.dart';
import '../models/recycling_point.dart';
import '../services/firestore_service.dart';

class MapViewModel extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<RecyclingPoint> _recyclingPoints = [];
  bool _isLoading = false;

  List<RecyclingPoint> get recyclingPoints => _recyclingPoints;
  bool get isLoading => _isLoading;

  // Load recycling points
  void loadRecyclingPoints() {
    _isLoading = true;
    notifyListeners();

    _firestoreService.getRecyclingPoints().listen((points) {
      _recyclingPoints = points;
      _isLoading = false;
      notifyListeners();
    });
  }
}