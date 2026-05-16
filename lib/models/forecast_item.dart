class ForecastItem {
  final DateTime dateTime;
  final double temperature;
  final String condition;
  final String iconCode;
  final int humidity;

  const ForecastItem ({
    required this.dateTime,
    required this.temperature,
    required this.condition,
    required this.iconCode,
    required this.humidity,
  });
  factory ForecastItem.fromJson(Map<String, dynamic> json){
    return ForecastItem(
      dateTime: DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000),
      temperature: (json['main']['temp'] as num).toDouble(),
      condition: json['weather'][0]['main'],
      iconCode: json['weather'][0]['icon'],
      humidity: json['main']['humidity'],
    );
  }
  String get iconUrl => 'https://openweathermap.org/img/wn/$iconCode@2x.png';


}