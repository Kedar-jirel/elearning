import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/notification.dart';

part 'notification_model.g.dart';

@JsonSerializable()
class NotificationModel extends AppNotification {
  const NotificationModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'title') required super.title,
    @JsonKey(name: 'message') required super.message,
    @JsonKey(name: 'isRead') required super.isRead,
    @JsonKey(name: 'timestamp') required super.timestamp,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);
}
