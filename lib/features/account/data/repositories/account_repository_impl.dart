import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../domain/entities/user_profile.dart';
import '../../../../domain/repositories/account_repository.dart';
import '../datasources/mock_account_datasource.dart';
import '../models/user_profile_model.dart';

@LazySingleton(as: AccountRepository)
class AccountRepositoryImpl implements AccountRepository {
  final AccountDataSource dataSource;

  AccountRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, UserProfile>> getUserProfile() async {
    try {
      final profile = await dataSource.getUserProfile();
      return Right(profile);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserProfile>> updateUserProfile(UserProfile profile) async {
    try {
      // Cast to model or create model from entity if needed, assuming direct casting works or simple conversion
      // For clean arch, we should convert entity to model
      final model = UserProfileModel(
        id: profile.id,
        name: profile.name,
        email: profile.email,
        avatarUrl: profile.avatarUrl,
        role: profile.role,
        bio: profile.bio,
        joinedDate: profile.joinedDate,
      );
      final updatedProfile = await dataSource.updateUserProfile(model);
      return Right(updatedProfile);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
