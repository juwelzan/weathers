class LocationModel {
  final String county;
  final String city;
  final String village;

  LocationModel({
    required this.county,
    required this.city,
    required this.village,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      county: json["address"]["county"],
      city: json["address"]["city"],
      village: json["address"]["village"],
    );
  }
}
