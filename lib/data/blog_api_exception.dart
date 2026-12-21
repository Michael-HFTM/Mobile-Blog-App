/// The blog backend answered with an error status.
class BlogApiException implements Exception {
  BlogApiException(this.statusCode, [this.message = ""]);

  final int statusCode;
  final String message;

  /// Not logged in, or the login has expired.
  bool get isUnauthorized => statusCode == 401;

  @override
  String toString() => "BlogApiException($statusCode${message.isEmpty ? "" : ": $message"})";
}
