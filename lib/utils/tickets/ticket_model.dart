// ignore_for_file: deprecated_member_use

import 'dart:typed_data';

import 'package:flutter_zxing/flutter_zxing.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:traewelcross/config/converters.dart';
import "package:traewelcross/utils/api_providers/api_models.dart";

part "ticket_model.g.dart";

Object? _readBarcodeFormat(Map json, String key){
  final v = json[key];
  if (v is int){
    return switch(v){
      Format.aztec => BarcodeFormat.aztec,
      Format.qrCode => BarcodeFormat.qrCode,
      Format.dataMatrix => BarcodeFormat.dataMatrix,
      Format.pdf417 => BarcodeFormat.pdf417,
      Format.code128 => BarcodeFormat.code128,
      _ => BarcodeFormat.aztec
    };
  }
  return v;
}

@JsonSerializable()
class Ticket {
  String uuid;
  @Uint8ListConverter()
  Uint8List data;
  DateTime? expire;
  DateTime? begin;
  OperatorV2? operator;
  // int or BarcodeFormat
  @JsonKey(readValue: _readBarcodeFormat, unknownEnumValue: BarcodeFormat.aztec)
  BarcodeFormat format;
  String? name;
  App? overriddenAppPackage;
  String? notes;
  Ticket({
    required this.uuid,
    required this.data,
    this.expire,
    this.begin,
    this.operator,
    required this.format,
    this.name,
    this.overriddenAppPackage,
    this.notes,
  });
  factory Ticket.fromJson(Map<String, dynamic> json) => _$TicketFromJson(json);
  Map<String, dynamic> toJson() => _$TicketToJson(this);
}

@JsonSerializable()
class App {
  final String packageName;
  final String name;
  const App({required this.packageName, required this.name});
  factory App.fromJson(Map<String, dynamic> json) => _$AppFromJson(json);
  Map<String, dynamic> toJson() => _$AppToJson(this);
}
