class FormatUtils {
  static String formatCount(int count) {
    if (count >= 1000000000) {
      return '${(count / 1000000000).toStringAsFixed(1)}B'.replaceAll('.0', '');
    } else if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M'.replaceAll('.0', '');
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K'.replaceAll('.0', '');
    }
    return '$count';
  }

  static String formatTimestamp(DateTime timestamp) {
    final difference = DateTime.now().difference(timestamp);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes}m';
    if (difference.inDays < 1) return '${difference.inHours}h';
    if (difference.inDays < 30) return '${difference.inDays}d';
    if (difference.inDays < 365) return '${(difference.inDays / 30).floor()}mo';
    return '${(difference.inDays / 365).floor()}y';
  }
}
