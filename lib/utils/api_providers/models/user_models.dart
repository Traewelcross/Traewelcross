part of "../api_models.dart";

@JsonSerializable(fieldRename: .none)
class UserAuth extends User {
  final String mapProvider;
  final Station? home;
  final String? language;
  final TripVisibilityEnum defaultStatusVisibility;
  final List<String>? roles;

  UserAuth({
    required super.id,
    required super.uuid,
    required super.displayName,
    required super.username,
    required super.profilePicture,
    required super.totalDistance,
    required super.totalDuration,
    required super.points,
    required super.privateProfile,
    required super.pointsEnabled,
    super.userInvisibleToMe = false,
    super.muted = false,
    super.blocked = false,
    super.following = false,
    super.followPending = false,
    super.followedBy = false,
    required super.preventIndex,
    super.bio,
    super.profileLinks,
    super.mastodonUrl,
    super.likesEnabled,
    required this.mapProvider,
    this.home,
    required this.defaultStatusVisibility,
    this.roles,
    this.language,
  }) : super();
  factory UserAuth.fromJson(Map<String, dynamic> json) =>
      _$UserAuthFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UserAuthToJson(this);
}

@JsonSerializable(fieldRename: .none)
class User {
  final int id;
  final String? uuid;
  final String displayName;
  final String username;
  final String profilePicture;
  final int totalDistance;
  final int totalDuration;
  final int points;
  final String? mastodonUrl;
  final bool privateProfile;
  final bool? pointsEnabled;
  @JsonKey(name: "likes_enabled")
  final bool? likesEnabled; // nullable for now, so when it get's renamed to likesEnabled, we don't throw an error because we can't find the field
  final bool userInvisibleToMe;
  final bool muted;
  final bool blocked;
  final bool following;
  final bool followPending;
  final bool followedBy;
  final bool preventIndex;
  final String? bio;
  final List<ProfileLink>? profileLinks;
  User({
    required this.id,
    required this.uuid,
    required this.displayName,
    required this.username,
    required this.profilePicture,
    required this.totalDistance,
    required this.totalDuration,
    required this.points,
    this.mastodonUrl,
    required this.privateProfile,
    required this.pointsEnabled,
    required this.userInvisibleToMe,
    required this.muted,
    required this.blocked,
    required this.following,
    required this.followPending,
    required this.followedBy,
    required this.preventIndex,
    required this.bio,
    required this.profileLinks,
    this.likesEnabled,
  });
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
  @override
  String toString() {
    return this.toJson().toString();
  }
}

@JsonSerializable(fieldRename: .none)
class ProfileLink {
  final String name;
  final String url;
  const ProfileLink({required this.name, required this.url});
  factory ProfileLink.fromJson(Map<String, dynamic> json) =>
      _$ProfileLinkFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileLinkToJson(this);
}



@JsonSerializable(fieldRename: .none)
class LightUser {
  final int id;
  final String uuid;
  final String displayName;
  final String username;
  final String profilePicture;
  final LightUserMastodon? mastodon;
  final bool preventIndex;
  final List<ProfileLink>? profileLinks;

  const LightUser({
    required this.id,
    required this.uuid,
    required this.displayName,
    required this.username,
    required this.profilePicture,
    this.mastodon,
    this.profileLinks,
    required this.preventIndex,
  });
  factory LightUser.fromJson(Map<String, dynamic> json) =>
      _$LightUserFromJson(json);
  Map<String, dynamic> toJson() => _$LightUserToJson(this);

  /// Return LightUser info in a User format, wonky but good enough (hopefully)
  /// TODO: Make this better maybe
  User promoteToUser() {
    return User(
      id: id,
      uuid: uuid,
      displayName: displayName,
      username: username,
      profilePicture: profilePicture,
      totalDistance: 0,
      totalDuration: 0,
      points: 0,
      privateProfile: false,
      pointsEnabled: true,
      userInvisibleToMe: false,
      muted: false,
      blocked: false,
      following: false,
      followPending: false,
      followedBy: false,
      preventIndex: preventIndex,
      bio: "",
      profileLinks: [],
    );
  }
}
@JsonSerializable(fieldRename: .none)
class LightUserMastodon {
  final String? server;
  @JsonKey(name: "user_id")
  final int? userId;
  const LightUserMastodon({required this.server, required this.userId});
  factory LightUserMastodon.fromJson(Map<String, dynamic> json) =>
      _$LightUserMastodonFromJson(json);
  Map<String, dynamic> toJson() => _$LightUserMastodonToJson(this);
}

@JsonSerializable(fieldRename: .none)
class TrustedUser {
  final LightUser user;
  final String? expiresAt;
  const TrustedUser({required this.user, this.expiresAt});
  factory TrustedUser.fromJson(Map<String, dynamic> json) =>
      _$TrustedUserFromJson(json);
  Map<String, dynamic> toJson() => _$TrustedUserToJson(this);
}
@JsonSerializable(fieldRename: .none)
class UserProfileSettings {
  String username;
  String displayName;
  String profilePicture;
  bool privateProfile;
  bool preventIndex;
  TripVisibilityEnum defaultStatusVisibility;
  int? privacyHideDays;
  bool password;
  String email;
  bool emailVerified;
  bool profilePictureSet;
  String? mastodon;
  MastodonVisibility mastodonVisibility;
  //TODO: Use enum
  String friendCheckin;
  bool likesEnabled;
  bool pointsEnabled;
  String timezone;
  String? bio;
  List<ProfileLink>? profileLinks;
  bool experimental;
  UserProfileSettings({
    required this.username,
    required this.displayName,
    required this.profilePicture,
    required this.privateProfile,
    required this.preventIndex,
    required this.defaultStatusVisibility,
    this.privacyHideDays,
    required this.password,
    required this.email,
    required this.emailVerified,
    required this.profilePictureSet,
    this.mastodon,
    required this.mastodonVisibility,
    required this.friendCheckin,
    required this.likesEnabled,
    required this.pointsEnabled,
    required this.timezone,
    this.bio,
    this.profileLinks,
    required this.experimental,
  });
  factory UserProfileSettings.fromJson(Map<String, dynamic> json) =>
      _$UserProfileSettingsFromJson(json);
  Map<String, dynamic> toJson() => _$UserProfileSettingsToJson(this);
}