class Urls {
  static String lacationKey = "692ec82f1dc58188559135gved40dce";
  static String locationUrl({required String log, required String lat}) =>
      "https://geocode.maps.co/reverse?lat=$lat&lon=$log&api_key=$lacationKey&accept-language=en";

  static String weatherUrl({required String log, required String lat}) =>
      "https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$log&daily=visibility_min&hourly=temperature_2m,weather_code&current=temperature_2m,weather_code,wind_speed_10m,is_day,relative_humidity_2m";
  static String geocodingUrl({required String locationName}) =>
      "https://geocoding-api.open-meteo.com/v1/search?name=$locationName&count=1&language=en&format=json";
}
