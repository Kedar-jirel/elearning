import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../models/notification_model.dart';
import '../models/discussion_post_model.dart';

abstract class SocialDataSource {
  Future<List<NotificationModel>> getNotifications();
  Future<void> markNotificationAsRead(String id);
  Future<List<DiscussionPostModel>> getDiscussionThreads(String courseId);
  Future<void> postReply(String threadId, String content);
}

@LazySingleton(as: SocialDataSource)
class MockSocialDataSource implements SocialDataSource {
  @override
  Future<List<NotificationModel>> getNotifications() async {
    final String response = await rootBundle.loadString('assets/json/notifications.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => NotificationModel.fromJson(json)).toList();
  }

  @override
  Future<void> markNotificationAsRead(String id) async {
    // Mock logic
  }

  @override
  Future<List<DiscussionPostModel>> getDiscussionThreads(String courseId) async {
    final String response = await rootBundle.loadString('assets/json/discussions.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => DiscussionPostModel.fromJson(json)).toList();
  }

  @override
  Future<void> postReply(String threadId, String content) async {
    // Mock logic
  }
}
