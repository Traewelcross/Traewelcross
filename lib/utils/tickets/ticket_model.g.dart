// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Ticket _$TicketFromJson(Map<String, dynamic> json) => Ticket(
  uuid: json['uuid'] as String,
  data: const Uint8ListConverter().fromJson(json['data'] as List),
  expire: json['expire'] == null
      ? null
      : DateTime.parse(json['expire'] as String),
  begin: json['begin'] == null ? null : DateTime.parse(json['begin'] as String),
  operator: json['operator'] == null
      ? null
      : OperatorV2.fromJson(json['operator'] as Map<String, dynamic>),
  format: $enumDecode(
    _$BarcodeFormatEnumMap,
    _readBarcodeFormat(json, 'format'),
    unknownValue: BarcodeFormat.aztec,
  ),
  name: json['name'] as String?,
  overriddenAppPackage: json['overriddenAppPackage'] == null
      ? null
      : App.fromJson(json['overriddenAppPackage'] as Map<String, dynamic>),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$TicketToJson(Ticket instance) => <String, dynamic>{
  'uuid': instance.uuid,
  'data': const Uint8ListConverter().toJson(instance.data),
  'expire': instance.expire?.toIso8601String(),
  'begin': instance.begin?.toIso8601String(),
  'operator': instance.operator,
  'format': _$BarcodeFormatEnumMap[instance.format]!,
  'name': instance.name,
  'overriddenAppPackage': instance.overriddenAppPackage,
  'notes': instance.notes,
};

const _$BarcodeFormatEnumMap = {
  BarcodeFormat.codabar: 'codabar',
  BarcodeFormat.code39: 'code39',
  BarcodeFormat.code39Standard: 'code39Standard',
  BarcodeFormat.code39Extended: 'code39Extended',
  BarcodeFormat.code32: 'code32',
  BarcodeFormat.pzn: 'pzn',
  BarcodeFormat.code93: 'code93',
  BarcodeFormat.code128: 'code128',
  BarcodeFormat.itf: 'itf',
  BarcodeFormat.itf14: 'itf14',
  BarcodeFormat.dataBar: 'dataBar',
  BarcodeFormat.dataBarOmni: 'dataBarOmni',
  BarcodeFormat.dataBarStacked: 'dataBarStacked',
  BarcodeFormat.dataBarStackedOmni: 'dataBarStackedOmni',
  BarcodeFormat.dataBarLimited: 'dataBarLimited',
  BarcodeFormat.dataBarExpanded: 'dataBarExpanded',
  BarcodeFormat.dataBarExpandedStacked: 'dataBarExpandedStacked',
  BarcodeFormat.eanUpc: 'eanUpc',
  BarcodeFormat.ean13: 'ean13',
  BarcodeFormat.ean8: 'ean8',
  BarcodeFormat.ean5: 'ean5',
  BarcodeFormat.ean2: 'ean2',
  BarcodeFormat.isbn: 'isbn',
  BarcodeFormat.upcA: 'upcA',
  BarcodeFormat.upcE: 'upcE',
  BarcodeFormat.telepen: 'telepen',
  BarcodeFormat.telepenAlpha: 'telepenAlpha',
  BarcodeFormat.telepenNumeric: 'telepenNumeric',
  BarcodeFormat.dxFilmEdge: 'dxFilmEdge',
  BarcodeFormat.pdf417: 'pdf417',
  BarcodeFormat.compactPdf417: 'compactPdf417',
  BarcodeFormat.microPdf417: 'microPdf417',
  BarcodeFormat.aztec: 'aztec',
  BarcodeFormat.aztecCode: 'aztecCode',
  BarcodeFormat.aztecRune: 'aztecRune',
  BarcodeFormat.qrCode: 'qrCode',
  BarcodeFormat.qrCodeModel1: 'qrCodeModel1',
  BarcodeFormat.qrCodeModel2: 'qrCodeModel2',
  BarcodeFormat.microQrCode: 'microQrCode',
  BarcodeFormat.rmqrCode: 'rmqrCode',
  BarcodeFormat.dataMatrix: 'dataMatrix',
  BarcodeFormat.maxiCode: 'maxiCode',
  BarcodeFormat.unknown: 'unknown',
};

App _$AppFromJson(Map<String, dynamic> json) => App(
  packageName: json['packageName'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$AppToJson(App instance) => <String, dynamic>{
  'packageName': instance.packageName,
  'name': instance.name,
};
