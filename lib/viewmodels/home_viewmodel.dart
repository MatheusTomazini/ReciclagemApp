import 'package:flutter/material.dart';
import '../models/recycled_item.dart';
import '../services/firestore_service.dart';

class HomeViewModel extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<RecycledItem> _recycledItems = [];
  bool _isLoading = false;

  List<RecycledItem> get recycledItems => _recycledItems;
  bool get isLoading => _isLoading;

  // Load recycled items for user
  void loadRecycledItems(String userId) {
    _isLoading = true;
    notifyListeners();

    _firestoreService.getRecycledItems(userId).listen((items) {
      _recycledItems = items;
      _isLoading = false;
      notifyListeners();
    });
  }

  // Add recycled item
  Future<void> addRecycledItem(RecycledItem item) async {
    await _firestoreService.addRecycledItem(item);
    await _firestoreService.updateUserPoints(item.userId, item.pointsEarned);
  }
}