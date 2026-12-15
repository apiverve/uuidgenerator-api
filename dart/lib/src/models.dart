/// Response models for the UUID Generator API.

/// API Response wrapper.
class UuidgeneratorResponse {
  final String status;
  final dynamic error;
  final UuidgeneratorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UuidgeneratorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UuidgeneratorResponse.fromJson(Map<String, dynamic> json) => UuidgeneratorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UuidgeneratorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the UUID Generator API.

class UuidgeneratorData {
  List<String>? uuids;
  num? count;
  num? version;
  String? format;
  String? variant;
  String? rfc;

  UuidgeneratorData({
    this.uuids,
    this.count,
    this.version,
    this.format,
    this.variant,
    this.rfc,
  });

  factory UuidgeneratorData.fromJson(Map<String, dynamic> json) => UuidgeneratorData(
      uuids: (json['uuids'] as List?)?.cast<String>(),
      count: json['count'],
      version: json['version'],
      format: json['format'],
      variant: json['variant'],
      rfc: json['rfc'],
    );
}

class UuidgeneratorRequest {
  int? count;
  int? version;
  String? format;

  UuidgeneratorRequest({
    this.count,
    this.version,
    this.format,
  });

  Map<String, dynamic> toJson() => {
      if (count != null) 'count': count,
      if (version != null) 'version': version,
      if (format != null) 'format': format,
    };
}
