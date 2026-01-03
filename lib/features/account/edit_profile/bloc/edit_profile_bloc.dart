import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

// Events
abstract class EditProfileEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class UpdateProfileRequested extends EditProfileEvent {
  final String name;
  final String email;
  final String phone;
  final String bio;

  UpdateProfileRequested({
    required this.name,
    required this.email,
    required this.phone,
    required this.bio,
  });

  @override
  List<Object?> get props => [name, email, phone, bio];
}

// States
abstract class EditProfileState extends Equatable {
  @override
  List<Object?> get props => [];
}

class EditProfileInitial extends EditProfileState {}
class EditProfileLoading extends EditProfileState {}
class EditProfileSuccess extends EditProfileState {}
class EditProfileError extends EditProfileState {
  final String message;
  EditProfileError(this.message);
  @override
  List<Object?> get props => [message];
}

// BLoC
@injectable
class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  EditProfileBloc() : super(EditProfileInitial()) {
    on<UpdateProfileRequested>(_onUpdateProfileRequested);
  }

  Future<void> _onUpdateProfileRequested(UpdateProfileRequested event, Emitter<EditProfileState> emit) async {
    emit(EditProfileLoading());
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    emit(EditProfileSuccess());
  }
}
