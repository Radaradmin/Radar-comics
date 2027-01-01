import 'dart:convert';

import 'package:http/http.dart' as http;

const radarApiBaseUrl = String.fromEnvironment(
  'RADAR_API_URL',
  defaultValue: 'http://127.0.0.1:8000',
);

class BetaOpportunity {
  const BetaOpportunity({
    required this.id,
    required this.title,
    required this.publisher,
    required this.store,
    required this.sourceName,
    required this.sourceUrl,
    required this.checkedAt,
    required this.status,
    this.issue,
    this.artist,
    this.variant,
    this.price,
    this.currency,
    this.availability,
    this.notes,
  });

  final int id;
  final String title;
  final String publisher;
  final String store;
  final String sourceName;
  final String sourceUrl;
  final DateTime checkedAt;
  final String status;
  final String? issue;
  final String? artist;
  final String? variant;
  final num? price;
  final String? currency;
  final String? availability;
  final String? notes;

  factory BetaOpportunity.fromJson(Map<String, dynamic> json) {
    return BetaOpportunity(
      id: json['id'] as int,
      title: json['title'] as String,
      issue: json['issue'] as String?,
      publisher: json['publisher'] as String,
      artist: json['artist'] as String?,
      store: json['store'] as String,
      variant: json['variant'] as String?,
      price: json['price'] as num?,
      currency: json['currency'] as String?,
      availability: json['availability'] as String?,
      sourceUrl: json['source_url'] as String,
      sourceName: json['source_name'] as String,
      checkedAt: DateTime.parse(json['checked_at'] as String),
      status: json['status'] as String,
      notes: json['notes'] as String?,
    );
  }
}

class RadarApi {
  const RadarApi();

  Future<List<BetaOpportunity>> opportunities({
    String query = '',
    String status = 'all',
  }) async {
    final params = <String, String>{};
    if (query.trim().isNotEmpty) params['q'] = query.trim();
    if (status != 'all') params['status'] = status;
    final uri = Uri.parse('$radarApiBaseUrl/v1/opportunities')
        .replace(queryParameters: params.isEmpty ? null : params);
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('La API respondió con código ${response.statusCode}.');
    }
    final decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((item) => BetaOpportunity.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> createOpportunity(Map<String, dynamic> payload) async {
    final response = await http
        .post(
          Uri.parse('$radarApiBaseUrl/v1/opportunities'),
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 201) {
      String detail = 'No se pudo guardar el cómic.';
      try {
        final body = jsonDecode(response.body) as Map<String, dynamic>;
        detail = body['detail']?.toString() ?? detail;
      } catch (_) {}
      throw Exception(detail);
    }
  }

  Future<Map<String, dynamic>> sourceStatus() async {
    final response = await http
        .get(Uri.parse('$radarApiBaseUrl/v1/sources/status'))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('No se pudo consultar el estado de las fuentes.');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
