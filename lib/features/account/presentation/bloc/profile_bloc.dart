import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/entities/user_profile.dart';
import '../../../../domain/usecases/account/account_usecases.dart';

part 'profile_event.dart';
part 'profile_state.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserProfile getUserProfile;
  final UpdateUserProfile updateUserProfile;

  ProfileBloc(this.getUserProfile, this.updateUserProfile) : super(ProfileInitial()) {
    on<ProfileLoadEvent>(_onLoadProfile);
    on<ProfileUpdateEvent>(_onUpdateProfile);
  }

  Future<void> _onLoadProfile(ProfileLoadEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    final result = await getUserProfile();
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (profile) => emit(ProfileLoaded(profile)),
    );
  }

  Future<void> _onUpdateProfile(ProfileUpdateEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    final result = await updateUserProfile(event.profile);
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (profile) => emit(ProfileLoaded(profile)),
    );
  }
}
