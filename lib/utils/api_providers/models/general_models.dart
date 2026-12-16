part of "../api_models.dart";

class GenericStatusResponse {
  final bool wasSuccess;
  final String? body;
  const GenericStatusResponse({required this.wasSuccess, this.body});
}

class GenericStatusResponseWithObject extends GenericStatusResponse {
  final dynamic object;

  GenericStatusResponseWithObject({
    required super.wasSuccess,
    required this.object,
  });
}
