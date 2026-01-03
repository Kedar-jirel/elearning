// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discussion_post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiscussionPostModel _$DiscussionPostModelFromJson(Map<String, dynamic> json) =>
    DiscussionPostModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      userAvatarUrl: json['userAvatarUrl'] as String,
      content: json['content'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      replies:
          (json['replies'] as List<dynamic>?)
              ?.map(
                (e) => DiscussionPostModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$DiscussionPostModelToJson(
  DiscussionPostModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'userName': instance.userName,
  'userAvatarUrl': instance.userAvatarUrl,
  'content': instance.content,
  'timestamp': instance.timestamp.toIso8601String(),
  'replies': _repliesToJson(instance.replies),
};
