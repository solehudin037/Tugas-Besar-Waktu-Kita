class UserModel {
  final String uid;
  final String email;
  final String? name;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime? lastLogin;
  final List<String> favoriteNewsIds;
  final Map<String, dynamic> preferences;

  UserModel({
    required this.uid,
    required this.email,
    this.name,
    this.photoUrl,
    required this.createdAt,
    this.lastLogin,
    this.favoriteNewsIds = const [],
    this.preferences = const {},
  });

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'createdAt': createdAt.toIso8601String(),
      'lastLogin': lastLogin?.toIso8601String(),
      'favoriteNewsIds': favoriteNewsIds,
      'preferences': preferences,
    };
  }

  // Create from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] ?? '',
      email: json['email'] ?? '',
      name: json['name'],
      photoUrl: json['photoUrl'],
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      lastLogin: json['lastLogin'] != null ? DateTime.parse(json['lastLogin']) : null,
      favoriteNewsIds: List<String>.from(json['favoriteNewsIds'] ?? []),
      preferences: Map<String, dynamic>.from(json['preferences'] ?? {}),
    );
  }

  // Create from Firebase User
  factory UserModel.fromFirebaseUser(Map<String, dynamic> userData) {
    return UserModel(
      uid: userData['uid'] ?? '',
      email: userData['email'] ?? '',
      name: userData['displayName'] ?? userData['email']?.split('@').first,
      photoUrl: userData['photoURL'],
      createdAt: DateTime.now(),
      lastLogin: DateTime.now(),
    );
  }

  // Copy with new values
  UserModel copyWith({
    String? uid,
    String? email,
    String? name,
    String? photoUrl,
    DateTime? createdAt,
    DateTime? lastLogin,
    List<String>? favoriteNewsIds,
    Map<String, dynamic>? preferences,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
      favoriteNewsIds: favoriteNewsIds ?? this.favoriteNewsIds,
      preferences: preferences ?? this.preferences,
    );
  }

  // Get display name
  String get displayName {
    return name ?? email.split('@').first;
  }

  // Get initials for avatar
  String get initials {
    if (name != null && name!.isNotEmpty) {
      final parts = name!.split(' ');
      if (parts.length >= 2) {
        return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
      }
      return name![0].toUpperCase();
    }
    return email[0].toUpperCase();
  }

  // Check if user has premium features
  bool get isPremium {
    return preferences['isPremium'] ?? false;
  }

  // Get notification preferences
  bool get notificationsEnabled {
    return preferences['notifications'] ?? true;
  }

  // Get theme preference
  bool get darkModeEnabled {
    return preferences['darkMode'] ?? false;
  }

  // Get language preference
  String get language {
    return preferences['language'] ?? 'id';
  }
}