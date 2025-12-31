import 'dart:convert';
import 'dart:developer' as dev;
import 'package:flutter_assignment_neodocs/features/score_ranges/data/models/range_model.dart';
import 'package:http/http.dart' as http;

import '../../../../core/errors/app_exception.dart';
import '../../../../core/constants/network/network_constants.dart';

abstract class RangeApiService {
  Future<List<RangeModel>> fetchRanges();
}

class RangeApiServiceImpl implements RangeApiService {
  final http.Client httpClient;

  RangeApiServiceImpl({required this.httpClient});

  @override
  Future<List<RangeModel>> fetchRanges() async {
    try {
      final response = await httpClient.get(
        Uri.parse(NetworkConstants.baseUrl),
        headers: {
          'Authorization': 'Bearer ${NetworkConstants.bearerToken}',
          'Content-Type': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw NetworkException('Request timed out'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        dev.log('API Response: $jsonData', name: 'RangeApiService');
        return jsonData.map((data)=>RangeModel.fromJson(data)).toList();
      } else if (response.statusCode == 401) {
        throw NetworkException('Unauthorized: Invalid token');
      } else if (response.statusCode >= 500) {
        throw ServerException('Server error: ${response.statusCode}');
      } else {
        throw NetworkException(
          'Failed to fetch ranges: ${response.statusCode}',
        );
      }
    } on NetworkException {
      rethrow;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw NetworkException('Network error: ${e.toString()}');
    }
  }
}