import 'package:intl/intl.dart';

String formatMessageTime(String input) {
  try {
    // Parse the input string to DateTime
    final dateTime = DateTime.tryParse(input);
    if (dateTime == null) return input;

    final now = DateTime.now();
    final difference = now.difference(dateTime);

    // If within the last minute → "Just now"
    if (difference.inMinutes == 0 && difference.inSeconds < 60) {
      return "Just now";
    }

    // If today → show only time
    if (dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day) {
      return DateFormat('h:mma').format(dateTime); // e.g. 12:49PM
    }

    // If yesterday
    final yesterday = now.subtract(const Duration(days: 1));
    if (dateTime.year == yesterday.year &&
        dateTime.month == yesterday.month &&
        dateTime.day == yesterday.day) {
      return "Yesterday ${DateFormat('h:mma').format(dateTime)}";
    }

    // Else show full date
    return DateFormat('h:mma, dd MMM, yy').format(dateTime);
  } catch (e) {
    return input;
  }
}
