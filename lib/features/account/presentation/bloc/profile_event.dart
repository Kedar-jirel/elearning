part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();
  @override
  List<Object> get props => [];
}

class ProfileLoadEvent extends ProfileEvent {}

class ProfileUpdateEvent extends ProfileEvent {
  final UserProfile profile;
  const ProfileUpdateEvent(this.profile);
  @override
  List<Object> get props => [profile];
}
