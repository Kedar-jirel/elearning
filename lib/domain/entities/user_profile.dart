import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final String role;
  final String bio;
  final String joinedDate;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.role,
    required this.bio,
    required this.joinedDate,
  });

  @override
  List<Object?> get props => [id, name, email, avatarUrl, role, bio, joinedDate];
}
