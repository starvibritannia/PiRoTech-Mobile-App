// lib/services/prediction_service.dart

import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import '../models/temperature_prediction.dart';

class PredictionService {
  // Ganti ke http://10.0.2.2:3000 jika uji lokal pakai Android Emulator,
  // atau http://<IP_LAPTOP>:3000 untuk HP fisik dalam 1 Wi-Fi.
  static const String baseUrl = 'https://monitoring.pirotech.id';

  static Future<TemperaturePrediction?> fetchTemperaturePrediction({
    required int startTs,
    required double beratKg,
    required String jenisPlastik,
    double? currentTempC,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || startTs <= 0) return null;

    String? idToken = await user.getIdToken();
    if (idToken == null) return null;

    final uri = Uri.parse('$baseUrl/api/predict/t150');
    final body = jsonEncode({
      'startTs': startTs,
      'berat_kg': beratKg,
      'jenis_plastik': jenisPlastik,
      if (currentTempC != null) 'currentTempC': currentTempC,
    });

    var response = await http
        .post(
          uri,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $idToken',
          },
          body: body,
        )
        .timeout(const Duration(seconds: 15));

    // Retry 1x dengan force refresh token jika menerima 401
    if (response.statusCode == 401) {
      idToken = await user.getIdToken(true);
      if (idToken == null) return null;
      response = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $idToken',
            },
            body: body,
          )
          .timeout(const Duration(seconds: 15));
    }

    if (response.statusCode != 200) {
      throw Exception('Prediction API error: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return TemperaturePrediction.fromJson(decoded);
  }
}
