import 'package:sumeeb_chat/data/models/story-model/story_model.dart';

class ViewStoryState {
  final StoryModel? currentStory;
  final bool showViewers;
  final bool showStoryOwner;
  ViewStoryState({
    required this.currentStory,
    required this.showViewers,
    required this.showStoryOwner,
  });

  factory ViewStoryState.initial() {
    return ViewStoryState(
      currentStory: null,
      showViewers: false,
      showStoryOwner: false,
    );
  }

  ViewStoryState copyWith({
    StoryModel? currentStory,
    bool? showViewers,
    bool? showStoryOwner,
  }) {
    return ViewStoryState(
      currentStory: currentStory ?? this.currentStory,
      showViewers: showViewers ?? this.showViewers,
      showStoryOwner: showStoryOwner ?? this.showStoryOwner,
    );
  }
}
