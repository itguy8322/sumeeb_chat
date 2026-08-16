import 'package:flutter/widgets.dart';
// import 'package:characters/characters.dart';

extension EditingControllerUtils on TextEditingController {
  void deletePreviousCharacter() {
    final value = this.value;
    final text = value.text;
    final selection = value.selection;

    if (!selection.isValid) {
      final newText = text;
      this.value = value.copyWith(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
        composing: TextRange.empty,
      );
      return;
    }

    final start = selection.start;
    final end = selection.end;

    if (text.isEmpty) return;

    if (start != end) {
      final newText = text.replaceRange(start, end, '');
      this.value = value.copyWith(
        text: newText,
        selection: TextSelection.collapsed(offset: start),
        composing: TextRange.empty,
      );
      return;
    }

    if (start == 0) return;

    final prefix = text.substring(0, start);
    final suffix = text.substring(start);

    final prefixChars = prefix.characters;
    if (prefixChars.isEmpty) return;

    final newPrefix = prefixChars.skipLast(1).toString();
    final newText = newPrefix + suffix;
    final newOffset = newPrefix.length;

    this.value = value.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newOffset),
      composing: TextRange.empty,
    );
  }
}
