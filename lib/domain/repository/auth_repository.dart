import 'package:dartz/dartz.dart';
import 'package:elearning/core/error/api_error.dart';
import 'package:elearning/domain/data/response/user.dart';

abstract class AuthRepository {
  Future<Either<ApiError, User>> login(String email, String password);
  Future<Either<ApiError, User>> register(String name, String email, String password);
  Future<Either<ApiError, void>> logout();
  Future<Option<User>> getCurrentUser();
}
