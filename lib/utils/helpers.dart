import 'package:intl/intl.dart';

class Helpers {
  // Format date to readable string
  static String formatDate(String dateTimeString) {
    try {
      final dateTime = DateTime.parse(dateTimeString);
      return DateFormat('dd MMM yyyy').format(dateTime);
    } catch (e) {
      return dateTimeString;
    }
  }

  // Format date with time
  static String formatDateTime(String dateTimeString) {
    try {
      final dateTime = DateTime.parse(dateTimeString);
      return DateFormat('dd MMM yyyy, HH:mm').format(dateTime);
    } catch (e) {
      return dateTimeString;
    }
  }

  // Format relative time (e.g., "2 hours ago")
  static String formatRelativeTime(String dateTimeString) {
    try {
      final dateTime = DateTime.parse(dateTimeString);
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inDays > 365) {
        final years = (difference.inDays / 365).floor();
        return '$years tahun yang lalu';
      } else if (difference.inDays > 30) {
        final months = (difference.inDays / 30).floor();
        return '$months bulan yang lalu';
      } else if (difference.inDays > 0) {
        return '${difference.inDays} hari yang lalu';
      } else if (difference.inHours > 0) {
        return '${difference.inHours} jam yang lalu';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes} menit yang lalu';
      } else {
        return 'Baru saja';
      }
    } catch (e) {
      return dateTimeString;
    }
  }

  // Format reading time in minutes to human readable
  static String formatReadingTime(int minutes) {
    if (minutes < 60) {
      return '$minutes menit';
    } else {
      final hours = minutes ~/ 60;
      final remainingMinutes = minutes % 60;
      if (remainingMinutes == 0) {
        return '$hours jam';
      } else {
        return '$hours jam $remainingMinutes menit';
      }
    }
  }

  // Format seconds to readable time
  static String formatSeconds(int seconds) {
    if (seconds < 60) {
      return '$seconds detik';
    } else if (seconds < 3600) {
      final minutes = seconds ~/ 60;
      final remainingSeconds = seconds % 60;
      if (remainingSeconds == 0) {
        return '$minutes menit';
      } else {
        return '$minutes menit $remainingSeconds detik';
      }
    } else {
      final hours = seconds ~/ 3600;
      final remainingMinutes = (seconds % 3600) ~/ 60;
      if (remainingMinutes == 0) {
        return '$hours jam';
      } else {
        return '$hours jam $remainingMinutes menit';
      }
    }
  }

  // Calculate percentage
  static double calculatePercentage(int completed, int total) {
    if (total == 0) return 0.0;
    return (completed / total) * 100;
  }

  // Format percentage
  static String formatPercentage(double percentage) {
    return '${percentage.toStringAsFixed(1)}%';
  }

  // Truncate text with ellipsis
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  // Get greeting based on time of day
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Selamat Pagi';
    } else if (hour < 15) {
      return 'Selamat Siang';
    } else if (hour < 18) {
      return 'Selamat Sore';
    } else {
      return 'Selamat Malam';
    }
  }

  // Get current ISO string
  static String getCurrentISOString() {
    return DateTime.now().toIso8601String();
  }

  // Validate if string is not empty
  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  // Show snackbar message helper
  static String getSuccessMessage(String action) {
    final messages = {
      'bookmark_added': 'Berhasil ditambahkan ke bookmark',
      'bookmark_removed': 'Berhasil dihapus dari bookmark',
      'note_saved': 'Catatan berhasil disimpan',
      'note_deleted': 'Catatan berhasil dihapus',
      'material_completed': 'Materi berhasil diselesaikan',
      'material_uncompleted': 'Materi ditandai belum selesai',
    };
    return messages[action] ?? 'Berhasil';
  }

  // Get error message
  static String getErrorMessage(String error) {
    return 'Terjadi kesalahan: $error';
  }

  // Calculate estimated reading time from content
  static int estimateReadingTime(String content) {
    // Average reading speed: 200 words per minute
    final wordCount = content.split(RegExp(r'\s+')).length;
    final minutes = (wordCount / 200).ceil();
    return minutes < 1 ? 1 : minutes;
  }

  // Extract plain text from markdown
  static String extractPlainText(String markdown) {
    // Remove markdown headers
    String text = markdown.replaceAll(RegExp(r'#{1,6}\s'), '');
    // Remove markdown bold/italic
    text = text.replaceAll(RegExp(r'\*\*|__|\*|_'), '');
    // Remove markdown links
    text = text.replaceAll(RegExp(r'\[([^\]]+)\]\([^\)]+\)'), r'$1');
    // Remove markdown code blocks
    text = text.replaceAll(RegExp(r'```[^`]*```'), '');
    // Remove markdown inline code
    text = text.replaceAll(RegExp(r'`[^`]+`'), '');
    // Remove extra whitespace
    text = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    return text;
  }
}
