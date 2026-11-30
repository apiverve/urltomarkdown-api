/// Response models for the URL to Markdown API.

/// API Response wrapper.
class UrltomarkdownResponse {
  final String status;
  final dynamic error;
  final UrltomarkdownData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UrltomarkdownResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UrltomarkdownResponse.fromJson(Map<String, dynamic> json) => UrltomarkdownResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UrltomarkdownData.fromJson(json['data']) : null,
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

/// Response data for the URL to Markdown API.

class UrltomarkdownData {
  String? url;
  String? title;
  String? markdown;
  num? wordCount;
  num? imageCount;
  num? linkCount;

  UrltomarkdownData({
    this.url,
    this.title,
    this.markdown,
    this.wordCount,
    this.imageCount,
    this.linkCount,
  });

  factory UrltomarkdownData.fromJson(Map<String, dynamic> json) => UrltomarkdownData(
      url: json['url'],
      title: json['title'],
      markdown: json['markdown'],
      wordCount: json['wordCount'],
      imageCount: json['imageCount'],
      linkCount: json['linkCount'],
    );
}

class UrltomarkdownRequest {
  String url;
  bool? includeImages;
  bool? includeLinks;

  UrltomarkdownRequest({
    required this.url,
    this.includeImages,
    this.includeLinks,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
      if (includeImages != null) 'includeImages': includeImages,
      if (includeLinks != null) 'includeLinks': includeLinks,
    };
}
