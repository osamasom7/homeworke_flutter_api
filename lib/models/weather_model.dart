class WeatherModel {
  final String cityName;
  final String country;
  final double tempC;
  final String condition;
  final String iconUrl;
  final int humidity;
  final double visibilityKm;

  WeatherModel({
    required this.cityName,
    required this.country,
    required this.tempC,
    required this.condition,
    required this.iconUrl,
    required this.humidity,
    required this.visibilityKm,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['location']['name'],
      country: json['location']['country'],
      tempC: json['current']['temp_c'].toDouble(),
      condition: json['current']['condition']['text'],
      iconUrl: "https:${json['current']['condition']['icon']}",
      humidity: json['current']['humidity'],
      visibilityKm: json['current']['vis_km'].toDouble(),
    );
  }
}
