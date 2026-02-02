class RecycledItem {
  final String id;
  final String userId;
  final String pointId;
  final String material;
  final double weight;
  final int pointsEarned;
  final DateTime timestamp;

  RecycledItem({
    required this.id,
    required this.userId,
    required this.pointId,
    required this.material,
    required this.weight,
    required this.pointsEarned,
    required this.timestamp,
  });

  factory RecycledItem.fromMap(Map<String, dynamic> data, String id) {
    return RecycledItem(
      id: id,
      userId: data['userId'] ?? '',
      pointId: data['pointId'] ?? '',
      material: data['material'] ?? '',
      weight: data['weight'] ?? 0.0,
      pointsEarned: data['pointsEarned'] ?? 0,
      timestamp: DateTime.fromMillisecondsSinceEpoch(data['timestamp'] ?? 0),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'pointId': pointId,
      'material': material,
      'weight': weight,
      'pointsEarned': pointsEarned,
      'timestamp': timestamp.millisecondsSinceEpoch,
    };
  }
}