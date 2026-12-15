enum ApiVersion {
  v1("v1"),
  v2("v2");

  final String value;
  const ApiVersion(this.value);
  @override
  String toString() => value;
}