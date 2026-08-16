import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sumeeb_chat/data/models/story-model/story_views_model.dart';

class StoryModel {
  final String user;
  final String storyId;
  final String type;
  final String? text;
  final int? colorIndex;
  final String? photoUrl;
  final String? videoUrl;
  final String? caption;
  final String createdAt;
  final List<StoryViewsModel>? views;

  StoryModel({
    required this.user,
    required this.storyId,
    required this.type,
    required this.createdAt,
    this.text,
    this.colorIndex,
    this.photoUrl,
    this.videoUrl,
    this.caption,
    this.views,
  });

  factory StoryModel.fromJson(
    Map<String, dynamic> json,
    List<Map<String, dynamic>> views,
  ) {
    final Timestamp timestamp = json['timestamp'];
    return StoryModel(
      user: json['userId'],
      storyId: json['storyId'],
      type: json['type'],
      text: json['text'],
      createdAt: timestamp.toDate().toString(),
      colorIndex: json['color'],
      photoUrl: json['photoUrl'],
      videoUrl: json['videoUrl'],
      caption: json['caption'],
      views: views
          .map(
            (view) => StoryViewsModel(
              storyId: view['storyId'],
              userId: view['userId'],
            ),
          )
          .toList(),
    );
  }
}
