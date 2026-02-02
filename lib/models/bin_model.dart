class BinModel {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final String status;

  BinModel({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.status,
  });

  factory BinModel.fromMap(String id, Map<String, dynamic> data) {
    return BinModel(
      id: id,
      name: data['name'],
      lat: data['lat'],
      lng: data['lng'],
      status: data['status'],
    );
  }
}