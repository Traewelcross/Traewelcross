import 'dart:convert';

import 'package:traewelcross/utils/api_providers/api_models.dart';
import 'package:traewelcross/utils/api_service.dart';

class OperatorApiProvider {
  final ApiService _api;
  OperatorApiProvider(this._api);

  Future<List<OperatorV2>> autocompleteOperator(String query) async {
    final response = await _api.request("/operators?query=$query", .GET, version: .v2);
    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body)["data"];
      final List<OperatorV2> operators = jsonData
          .map((o) => OperatorV2.fromJson(o as Map<String, dynamic>))
          .toList();
      return operators;
    }
    return [];
  }
}
