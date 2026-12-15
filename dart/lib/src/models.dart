/// Response models for the Cat Breeds API.

/// API Response wrapper.
class CatbreedsResponse {
  final String status;
  final dynamic error;
  final CatbreedsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  CatbreedsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory CatbreedsResponse.fromJson(Map<String, dynamic> json) => CatbreedsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? CatbreedsData.fromJson(json['data']) : null,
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

/// Response data for the Cat Breeds API.

class CatbreedsData {
  String? query;
  num? totalMatches;
  num? count;
  List<CatbreedsDataBreedsItem>? breeds;

  CatbreedsData({
    this.query,
    this.totalMatches,
    this.count,
    this.breeds,
  });

  factory CatbreedsData.fromJson(Map<String, dynamic> json) => CatbreedsData(
      query: json['query'],
      totalMatches: json['totalMatches'],
      count: json['count'],
      breeds: (json['breeds'] as List?)?.map((e) => CatbreedsDataBreedsItem.fromJson(e)).toList(),
    );
}

class CatbreedsDataBreedsItem {
  String? id;
  String? name;
  List<String>? alternateNames;
  List<String>? origin;
  String? registryStatus;
  String? size;
  String? coat;
  List<dynamic>? wildAncestors;
  List<dynamic>? developedFrom;
  CatbreedsDataBreedsItemWeight? weight;
  CatbreedsDataBreedsItemLifespan? lifeSpan;
  List<String>? traits;
  num? energyLevel;
  num? groomingNeeds;
  num? sheddingLevel;
  num? vocalLevel;
  num? affectionLevel;
  bool? hypoallergenic;
  String? description;

  CatbreedsDataBreedsItem({
    this.id,
    this.name,
    this.alternateNames,
    this.origin,
    this.registryStatus,
    this.size,
    this.coat,
    this.wildAncestors,
    this.developedFrom,
    this.weight,
    this.lifeSpan,
    this.traits,
    this.energyLevel,
    this.groomingNeeds,
    this.sheddingLevel,
    this.vocalLevel,
    this.affectionLevel,
    this.hypoallergenic,
    this.description,
  });

  factory CatbreedsDataBreedsItem.fromJson(Map<String, dynamic> json) => CatbreedsDataBreedsItem(
      id: json['id'],
      name: json['name'],
      alternateNames: (json['alternateNames'] as List?)?.cast<String>(),
      origin: (json['origin'] as List?)?.cast<String>(),
      registryStatus: json['registryStatus'],
      size: json['size'],
      coat: json['coat'],
      wildAncestors: (json['wildAncestors'] as List?)?.cast<dynamic>(),
      developedFrom: (json['developedFrom'] as List?)?.cast<dynamic>(),
      weight: json['weight'] != null ? CatbreedsDataBreedsItemWeight.fromJson(json['weight']) : null,
      lifeSpan: json['lifeSpan'] != null ? CatbreedsDataBreedsItemLifespan.fromJson(json['lifeSpan']) : null,
      traits: (json['traits'] as List?)?.cast<String>(),
      energyLevel: json['energyLevel'],
      groomingNeeds: json['groomingNeeds'],
      sheddingLevel: json['sheddingLevel'],
      vocalLevel: json['vocalLevel'],
      affectionLevel: json['affectionLevel'],
      hypoallergenic: json['hypoallergenic'],
      description: json['description'],
    );
}

class CatbreedsDataBreedsItemWeight {
  num? lowerLbs;
  num? upperLbs;

  CatbreedsDataBreedsItemWeight({
    this.lowerLbs,
    this.upperLbs,
  });

  factory CatbreedsDataBreedsItemWeight.fromJson(Map<String, dynamic> json) => CatbreedsDataBreedsItemWeight(
      lowerLbs: json['lowerLbs'],
      upperLbs: json['upperLbs'],
    );
}

class CatbreedsDataBreedsItemLifespan {
  num? lowerYears;
  num? upperYears;

  CatbreedsDataBreedsItemLifespan({
    this.lowerYears,
    this.upperYears,
  });

  factory CatbreedsDataBreedsItemLifespan.fromJson(Map<String, dynamic> json) => CatbreedsDataBreedsItemLifespan(
      lowerYears: json['lowerYears'],
      upperYears: json['upperYears'],
    );
}

class CatbreedsRequest {
  String? name;
  String? breed;
  String? origin;
  String? size;
  String? coat;
  bool? hypoallergenic;

  CatbreedsRequest({
    this.name,
    this.breed,
    this.origin,
    this.size,
    this.coat,
    this.hypoallergenic,
  });

  Map<String, dynamic> toJson() => {
      if (name != null) 'name': name,
      if (breed != null) 'breed': breed,
      if (origin != null) 'origin': origin,
      if (size != null) 'size': size,
      if (coat != null) 'coat': coat,
      if (hypoallergenic != null) 'hypoallergenic': hypoallergenic,
    };
}
