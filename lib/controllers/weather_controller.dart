import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherController extends GetxController {
  var isLoading = false.obs;
  var weatherData = Rxn<WeatherModel>();
  var errorMessage = ''.obs;

  // WeatherAPI Key
  final String _apiKey = '8994bb0004504518b8a105013263004';

  Future<void> fetchWeather(String city) async {
    if (city.isEmpty) {
      errorMessage.value = "Please enter a city name";
      return;
    }

    try {
      final url = Uri.https('api.weatherapi.com', '/v1/current.json', {
        'key': _apiKey,
        'q': city,
      });

      final response = await http.get(
        url,
        headers: {'Accept': 'application/json'},
      );

      final contentType = response.headers['content-type'] ?? '';

      if (!contentType.contains('application/json')) {
        // Log the first 100 characters of the body for debugging
        final bodySnippet = response.body.length > 100
            ? response.body.substring(0, 100)
            : response.body;
        errorMessage.value =
            "Server returned non-JSON response ($contentType). Body start: $bodySnippet";
        return;
      }

      final data = json.decode(response.body);

      if (response.statusCode == 200) {
        weatherData.value = WeatherModel.fromJson(data);
      } else {
        errorMessage.value =
            data['error']?['message'] ??
            "Error ${response.statusCode}: Failed to fetch weather";
      }
    } on FormatException catch (e) {
      errorMessage.value = "Invalid response format: ${e.message}";
    } catch (e) {
      errorMessage.value = "Network error: $e";
    } finally {
      isLoading.value = false;
    }
  }

  void clearError() {
    errorMessage.value = '';
  }
}
