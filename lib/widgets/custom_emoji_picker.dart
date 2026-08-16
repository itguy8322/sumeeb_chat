import 'dart:io';
import 'package:flutter/material.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';

class CustomEmojiPicker extends StatelessWidget {
  final void Function(Category?, Emoji) onEmojiSelected;
  final void Function() onEmojiDeleted;

  const CustomEmojiPicker({
    super.key,
    required this.onEmojiSelected,
    required this.onEmojiDeleted,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    // Calculate columns dynamically
    int columns = (width / (Platform.isWindows ? 40 : 36)).floor();
    columns = columns.clamp(6, 12);
    // keep between 6 and 10 for balance

    // Adjust emoji size relative to screen
    double emojiSize = Platform.isAndroid
        ? (width / columns) * 0.7
        : (width / columns) * 0.4;

    return EmojiPicker(
      onEmojiSelected: onEmojiSelected,
      onBackspacePressed: onEmojiDeleted,
      config: Config(
        emojiViewConfig: EmojiViewConfig(
          columns: columns,
          emojiSizeMax: emojiSize,
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
      ),
    );
  }
}
