import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:elearning/core/error/api_error.dart';
import 'package:elearning/domain/data/response/user.dart';
import 'package:elearning/domain/repository/auth_repository.dart';

@lazySingleton
class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<Either<ApiError, User>> call(String email, String password) {
    return _repository.login(email, password);
  }
}
