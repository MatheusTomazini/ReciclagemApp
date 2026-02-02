class RecyclingPoint {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final List<String> acceptedMaterials;
  final String qrCode;

  RecyclingPoint({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.acceptedMaterials,
    required this.qrCode,
  });

  // Factory constructor from Firestore
  factory RecyclingPoint.fromMap(Map<String, dynamic> data, String id) {
    return RecyclingPoint(
      id: id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      latitude: data['latitude'] ?? 0.0,
      longitude: data['longitude'] ?? 0.0,
      acceptedMaterials: List<String>.from(data['acceptedMaterials'] ?? []),
      qrCode: data['qrCode'] ?? '',
    );
  }

  // To Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'acceptedMaterials': acceptedMaterials,
      'qrCode': qrCode,
    };
  }
}