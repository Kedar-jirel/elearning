import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/user_profile.dart';

part 'user_profile_model.g.dart';

@JsonSerializable()
class UserProfileModel extends UserProfile {
  const UserProfileModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'name') required super.name,
    @JsonKey(name: 'email') required super.email,
    @JsonKey(name: 'avatarUrl') required super.avatarUrl,
    @JsonKey(name: 'role') required super.role,
    @JsonKey(name: 'bio') required super.bio,
    @JsonKey(name: 'joinedDate') required super.joinedDate,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) => _$UserProfileModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserProfileModelToJson(this);
}
