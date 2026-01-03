import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/error/failures.dart';
import '../../entities/user_profile.dart';
import '../../repositories/account_repository.dart';

@lazySingleton
class GetUserProfile {
  final AccountRepository repository;

  GetUserProfile(this.repository);

  Future<Either<Failure, UserProfile>> call() async {
    return await repository.getUserProfile();
  }
}

@lazySingleton
class UpdateUserProfile {
  final AccountRepository repository;

  UpdateUserProfile(this.repository);

  Future<Either<Failure, UserProfile>> call(UserProfile profile) async {
    return await repository.updateUserProfile(profile);
  }
}
