import 'dart:convert';
import 'package:app3_dbe6_isep/core/models/entreprise.dart';
import 'package:http/http.dart' as http;

abstract class ApiService {
  static const String _baseUrl = "https://retoolapi.dev/XHlJ0S/data";

  static Future<List<Entreprise>> fetchAllEntreprises() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Entreprise.fromJson(json)).toList();
      } else {
        final code = response.statusCode;
        final raison = response.reasonPhrase;
        throw Exception('Erreur de chargement des données: $code, $raison');
      }
    } catch (e, stackTrace) {
      print('Une erreur s\'est produite: $e, $stackTrace');
      rethrow;
    }
  }
}
