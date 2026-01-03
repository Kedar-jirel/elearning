import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../models/user_model.dart';

abstract class AuthDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String name, String email, String password);
}

@LazySingleton(as: AuthDataSource)
class MockAuthDataSource implements AuthDataSource {
  @override
  Future<UserModel> login(String email, String password) async {
    final String response = await rootBundle.loadString('assets/json/user_profile.json');
    final Map<String, dynamic> data = json.decode(response);
    return UserModel.fromJson(data);
  }

  @override
  Future<UserModel> register(String name, String email, String password) async {
    final String response = await rootBundle.loadString('assets/json/user_profile.json');
    final Map<String, dynamic> data = json.decode(response);
    // Mocking registration: returning the same mock user but you could modify the name
    return UserModel.fromJson(data);
  }
}
