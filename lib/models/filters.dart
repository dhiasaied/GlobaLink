import 'user.dart';

class DiscoveryFilters {
  final List<Gender> interestedGenders;
  final int minAge;
  final int maxAge;
  final int maxDistance;
  final Vibe? vibe;
  final LanguageExchangeMode languageExchangeMode;
  final bool verifiedOnly;
  final List<String> excludedCountries;
  final List<String> includedCountries;

  DiscoveryFilters({
    required this.interestedGenders,
    required this.minAge,
    required this.maxAge,
    required this.maxDistance,
    this.vibe,
    this.languageExchangeMode = LanguageExchangeMode.both,
    this.verifiedOnly = false,
    this.excludedCountries = const [],
    this.includedCountries = const [],
  });

  factory DiscoveryFilters.fromJson(Map<String, dynamic> json) {
    return DiscoveryFilters(
      interestedGenders: (json['interestedGenders'] as List?)
          ?.map((e) => Gender.values.firstWhere(
                (g) => g.name == e,
                orElse: () => Gender.other,
              ))
          .toList() ?? [],
      minAge: json['minAge'] ?? 18,
      maxAge: json['maxAge'] ?? 100,
      maxDistance: json['maxDistance'] ?? 50,
      vibe: json['vibe'] != null
          ? Vibe.values.firstWhere(
              (e) => e.name == json['vibe'],
              orElse: () => Vibe.chill,
            )
          : null,
      languageExchangeMode: LanguageExchangeMode.values.firstWhere(
        (e) => e.name == json['languageExchangeMode'],
        orElse: () => LanguageExchangeMode.both,
      ),
      verifiedOnly: json['verifiedOnly'] ?? false,
      excludedCountries: List<String>.from(json['excludedCountries'] ?? []),
      includedCountries: List<String>.from(json['includedCountries'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'interestedGenders': interestedGenders.map((e) => e.name).toList(),
      'minAge': minAge,
      'maxAge': maxAge,
      'maxDistance': maxDistance,
      'vibe': vibe?.name,
      'languageExchangeMode': languageExchangeMode.name,
      'verifiedOnly': verifiedOnly,
      'excludedCountries': excludedCountries,
      'includedCountries': includedCountries,
    };
  }

  DiscoveryFilters copyWith({
    List<Gender>? interestedGenders,
    int? minAge,
    int? maxAge,
    int? maxDistance,
    Vibe? vibe,
    LanguageExchangeMode? languageExchangeMode,
    bool? verifiedOnly,
    List<String>? excludedCountries,
    List<String>? includedCountries,
  }) {
    return DiscoveryFilters(
      interestedGenders: interestedGenders ?? this.interestedGenders,
      minAge: minAge ?? this.minAge,
      maxAge: maxAge ?? this.maxAge,
      maxDistance: maxDistance ?? this.maxDistance,
      vibe: vibe ?? this.vibe,
      languageExchangeMode: languageExchangeMode ?? this.languageExchangeMode,
      verifiedOnly: verifiedOnly ?? this.verifiedOnly,
      excludedCountries: excludedCountries ?? this.excludedCountries,
      includedCountries: includedCountries ?? this.includedCountries,
    );
  }
}

enum LanguageExchangeMode { 
  iTeachYou, // Je t'apprends ma langue
  youTeachMe, // Tu m'apprends ta langue
  both, // Les deux
  none, // Pas d'échange linguistique
}

class PremiumFeatures {
  final bool hasSpotlight;
  final bool hasAdFree;
  final bool hasExtendedFilters;
  final bool hasUnlimitedSuperLikes;
  final DateTime? expiresAt;

  PremiumFeatures({
    this.hasSpotlight = false,
    this.hasAdFree = false,
    this.hasExtendedFilters = false,
    this.hasUnlimitedSuperLikes = false,
    this.expiresAt,
  });

  bool get isActive => expiresAt?.isAfter(DateTime.now()) ?? false;

  factory PremiumFeatures.fromJson(Map<String, dynamic> json) {
    return PremiumFeatures(
      hasSpotlight: json['hasSpotlight'] ?? false,
      hasAdFree: json['hasAdFree'] ?? false,
      hasExtendedFilters: json['hasExtendedFilters'] ?? false,
      hasUnlimitedSuperLikes: json['hasUnlimitedSuperLikes'] ?? false,
      expiresAt: json['expiresAt'] != null 
          ? DateTime.parse(json['expiresAt']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hasSpotlight': hasSpotlight,
      'hasAdFree': hasAdFree,
      'hasExtendedFilters': hasExtendedFilters,
      'hasUnlimitedSuperLikes': hasUnlimitedSuperLikes,
      'expiresAt': expiresAt?.toIso8601String(),
    };
  }
}
