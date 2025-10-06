class User {
  final String id;
  final String email;
  final String displayName;
  final String photoUrl;
  final DateTime createdAt;
  final bool isVerified;
  final bool isVisible;
  final Location? location;
  final Profile profile;

  User({
    required this.id,
    required this.email,
    required this.displayName,
    required this.photoUrl,
    required this.createdAt,
    this.isVerified = false,
    this.isVisible = true,
    this.location,
    required this.profile,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      displayName: json['displayName'],
      photoUrl: json['photoUrl'],
      createdAt: DateTime.parse(json['createdAt']),
      isVerified: json['isVerified'] ?? false,
      isVisible: json['isVisible'] ?? true,
      location: json['location'] != null ? Location.fromJson(json['location']) : null,
      profile: Profile.fromJson(json['profile']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'createdAt': createdAt.toIso8601String(),
      'isVerified': isVerified,
      'isVisible': isVisible,
      'location': location?.toJson(),
      'profile': profile.toJson(),
    };
  }
}

class Location {
  final double latitude;
  final double longitude;
  final String? city;
  final String? country;
  final DateTime lastUpdated;

  Location({
    required this.latitude,
    required this.longitude,
    this.city,
    this.country,
    required this.lastUpdated,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      latitude: json['latitude'],
      longitude: json['longitude'],
      city: json['city'],
      country: json['country'],
      lastUpdated: DateTime.parse(json['lastUpdated']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'city': city,
      'country': country,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }
}

class Profile {
  final String bio;
  final int age;
  final Gender gender;
  final List<Language> languages;
  final List<String> photos;
  final List<String> hobbies;
  final List<String> musicGenres;
  final List<String> foodPreferences;
  final PersonalityType personalityType;
  final SocialLinks socialLinks;
  final Vibe vibe;
  final int completenessScore;

  Profile({
    required this.bio,
    required this.age,
    required this.gender,
    required this.languages,
    required this.photos,
    required this.hobbies,
    required this.musicGenres,
    required this.foodPreferences,
    required this.personalityType,
    required this.socialLinks,
    required this.vibe,
    required this.completenessScore,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      bio: json['bio'] ?? '',
      age: json['age'],
      gender: Gender.values.firstWhere(
        (e) => e.name == json['gender'],
        orElse: () => Gender.other,
      ),
      languages: (json['languages'] as List?)
          ?.map((e) => Language.fromJson(e))
          .toList() ?? [],
      photos: List<String>.from(json['photos'] ?? []),
      hobbies: List<String>.from(json['hobbies'] ?? []),
      musicGenres: List<String>.from(json['musicGenres'] ?? []),
      foodPreferences: List<String>.from(json['foodPreferences'] ?? []),
      personalityType: PersonalityType.values.firstWhere(
        (e) => e.name == json['personalityType'],
        orElse: () => PersonalityType.balanced,
      ),
      socialLinks: SocialLinks.fromJson(json['socialLinks'] ?? {}),
      vibe: Vibe.values.firstWhere(
        (e) => e.name == json['vibe'],
        orElse: () => Vibe.chill,
      ),
      completenessScore: json['completenessScore'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bio': bio,
      'age': age,
      'gender': gender.name,
      'languages': languages.map((e) => e.toJson()).toList(),
      'photos': photos,
      'hobbies': hobbies,
      'musicGenres': musicGenres,
      'foodPreferences': foodPreferences,
      'personalityType': personalityType.name,
      'socialLinks': socialLinks.toJson(),
      'vibe': vibe.name,
      'completenessScore': completenessScore,
    };
  }
}

enum Gender { male, female, nonBinary, other }

enum PersonalityType { introvert, extrovert, ambivert, balanced }

enum Vibe { chill, energetic, creative, adventurous, romantic, intellectual }

class Language {
  final String name;
  final LanguageLevel level;
  final bool isNative;

  Language({
    required this.name,
    required this.level,
    required this.isNative,
  });

  factory Language.fromJson(Map<String, dynamic> json) {
    return Language(
      name: json['name'],
      level: LanguageLevel.values.firstWhere(
        (e) => e.name == json['level'],
        orElse: () => LanguageLevel.beginner,
      ),
      isNative: json['isNative'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'level': level.name,
      'isNative': isNative,
    };
  }
}

enum LanguageLevel { beginner, intermediate, advanced, fluent, native }

class SocialLinks {
  final String? tiktok;
  final String? instagram;
  final String? twitter;
  final String? linkedin;

  SocialLinks({
    this.tiktok,
    this.instagram,
    this.twitter,
    this.linkedin,
  });

  factory SocialLinks.fromJson(Map<String, dynamic> json) {
    return SocialLinks(
      tiktok: json['tiktok'],
      instagram: json['instagram'],
      twitter: json['twitter'],
      linkedin: json['linkedin'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tiktok': tiktok,
      'instagram': instagram,
      'twitter': twitter,
      'linkedin': linkedin,
    };
  }
}
