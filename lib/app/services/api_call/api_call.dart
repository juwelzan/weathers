import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weathers/app/services/urls/urls.dart';

class ApiCall {
  ///Crurret Location
  static Future<dynamic> getCrurretLocation({
    required String log,
    required String lat,
  }) async {
    final String url = Urls.locationUrl(log: log, lat: lat);

    try {
      final data = await http.get(Uri.parse(url));
      if (data.statusCode == 200) {
        var body = jsonDecode(data.body);
        return body;
      }
    } catch (ex) {
      throw ("$ex");
    }
  }

  ///Crurret Location end

  ///Get Weather
  static Future<dynamic> getWeather({
    required String log,
    required String lat,
  }) async {
    final String url = Urls.weatherUrl(log: log, lat: lat);

    try {
      final data = await http.get(Uri.parse(url));
      if (data.statusCode == 200) {
        final dynamic body = jsonDecode(data.body);
        return body;
      }
    } catch (ex) {
      throw ("$ex");
    }
  }

  /// get Weather end
  static Future<dynamic> geoCoding({required String name}) async {
    final String url = Urls.geocodingUrl(locationName: name);

    try {
      final data = await http.get(Uri.parse(url));
      if (data.statusCode == 200) {
        final dynamic body = jsonDecode(data.body);
        return body;
      }
    } catch (ex) {
      throw ("$ex");
    }
  }
}
