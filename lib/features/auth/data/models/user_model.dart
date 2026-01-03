import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/user.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends User {
  const UserModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'email') required super.email,
    @JsonKey(name: 'name') required super.name,
    @JsonKey(name: 'avatarUrl') super.avatarUrl,
    @JsonKey(name: 'role') required super.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
