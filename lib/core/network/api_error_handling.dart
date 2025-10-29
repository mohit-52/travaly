import 'package:dio/dio.dart';

// class ApiErrorHandling {
//   static String handleDioException<T extends HasMessage>(
//       DioException dioException,
//       T Function(Map<String, dynamic>) fromJsonFunction,
//       {String defaultErrorMessage = 'Something Went Wrong!'}) {
//     if (dioException.response?.data != null) {
//       final errorResponse = fromJsonFunction(dioException.response?.data);
//       return errorResponse.message;
//     }
//     return defaultErrorMessage;
//   }
// }

class ApiErrorHandling {
  static String handleDioException<T extends HasMessage>(
      DioException dioException,
      T Function(Map<String, dynamic>) fromJsonFunction,
      {String defaultErrorMessage = 'Something Went Wrong!'}) {
    if (dioException.response?.data != null) {
      try {
        // Check if the response is JSON
        final responseData = dioException.response?.data;

        // Handle JSON responses
        if (responseData is Map<String, dynamic>) {
          final errorResponse = fromJsonFunction(responseData);
          return errorResponse.message;
        }

        // Handle HTML responses
        if (responseData is String && _isHtml(responseData)) {
          String? errorMessageFromHtml = _extractErrorMessageFromHtml(responseData);
            return 'Internal Server Error -- ${errorMessageFromHtml ?? ''}';
        }
      } catch (e) {
        // Log or handle unexpected parsing errors
        return 'Something Went Wrong: ${e.toString()}';
      }
    }
    // Fallback to default error message
    return defaultErrorMessage;
  }

  // Helper to detect if the response is HTML
  static bool _isHtml(String data) {
    return data.contains('<html') ||
        data.contains('<body') ||
        data.contains('<HTML') ||
        data.contains('<BODY');
  }

  // Helper to extract error message from HTML
  static String? _extractErrorMessageFromHtml(String html) {
    try {
      // Use regex to extract <title> or other meaningful tags from HTML
      final titleRegex = RegExp(r'<title>(.*?)</title>', caseSensitive: false);
      final match = titleRegex.firstMatch(html);
      if (match != null && match.group(1) != null) {
        return match.group(1)?.trim();
      }

      // Optionally, look for other common patterns in error pages
      final errorMessageRegex = RegExp(r'(<h1.*?>(.*?)</h1>)|(<p.*?>(.*?)</p>)',
          caseSensitive: false);
      final errorMatch = errorMessageRegex.firstMatch(html);
      if (errorMatch != null) {
        return errorMatch.group(2)?.trim() ?? errorMatch.group(4)?.trim();
      }
    } catch (e) {
      // Log or ignore HTML parsing errors
    }
    return null; // Return null if no meaningful message is found
  }
}

abstract class HasMessage {
  String get message;
}
