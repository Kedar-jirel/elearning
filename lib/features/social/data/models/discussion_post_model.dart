import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/discussion_post.dart';

part 'discussion_post_model.g.dart';

@JsonSerializable()
class DiscussionPostModel extends DiscussionPost {
  const DiscussionPostModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'userId') required super.userId,
    @JsonKey(name: 'userName') required super.userName,
    @JsonKey(name: 'userAvatarUrl') required super.userAvatarUrl,
    @JsonKey(name: 'content') required super.content,
    @JsonKey(name: 'timestamp') required super.timestamp,
    @JsonKey(name: 'replies') List<DiscussionPostModel> super.replies = const [],
  });

  @override
  @JsonKey(name: 'replies', toJson: _repliesToJson)
  List<DiscussionPost> get replies => super.replies;

  factory DiscussionPostModel.fromJson(Map<String, dynamic> json) => _$DiscussionPostModelFromJson(json);
  Map<String, dynamic> toJson() => _$DiscussionPostModelToJson(this);
}

List<Map<String, dynamic>> _repliesToJson(List<DiscussionPost> replies) => 
    replies.map((e) => (e as DiscussionPostModel).toJson()).toList();
