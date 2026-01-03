import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../models/user_profile_model.dart';

abstract class AccountDataSource {
  Future<UserProfileModel> getUserProfile();
  Future<UserProfileModel> updateUserProfile(UserProfileModel profile);
}

@LazySingleton(as: AccountDataSource)
class MockAccountDataSource implements AccountDataSource {
  @override
  Future<UserProfileModel> getUserProfile() async {
    final String response = await rootBundle.loadString('assets/json/user_profile.json');
    final Map<String, dynamic> data = json.decode(response);
    return UserProfileModel.fromJson(data);
  }

  @override
  Future<UserProfileModel> updateUserProfile(UserProfileModel profile) async {
    // Return the updated profile (mock logic)
    return profile;
  }
}
