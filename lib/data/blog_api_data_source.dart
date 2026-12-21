import 'dart:convert';

import 'package:blog_app/data/blog_api_exception.dart';
import 'package:blog_app/data/blog_data_source.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/models/blog_entry.dart';
import 'package:http/http.dart' as http;

/// Returns the current access token, or `null` when nobody is logged in.
typedef AccessTokenProvider = Future<String?> Function();

/// Talks to the blog backend (`/entries`). Reading works without login, writing needs a token.
class BlogApiDataSource implements BlogDataSource {
  BlogApiDataSource({
    required this._client,
    required this._baseUrl,
    AccessTokenProvider? accessToken,
  }) : _accessToken = accessToken ?? (() async => null);

  /// One page is enough for the course backend; the backend allows up to 1000.
  static const pageSize = 100;

  final http.Client _client;
  final Uri _baseUrl;
  final AccessTokenProvider _accessToken;

  @override
  Future<List<Blog>> fetchBlogs() async {
    final json = await _send("GET", "/entries", query: {"pageSize": "$pageSize"});
    final data = (json as Map<String, dynamic>)["data"] as List<dynamic>;
    return data.map((e) => Blog.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<BlogEntry> fetchBlog(int id) async =>
      BlogEntry.fromJson(await _send("GET", "/entries/$id") as Map<String, dynamic>);

  @override
  Future<void> createBlog({required String title, required String content}) =>
      _send("POST", "/entries", body: {"title": title, "content": content});

  @override
  Future<void> updateBlog(int id, {required String title, required String content}) =>
      _send("PATCH", "/entries/$id", body: {"title": title, "content": content});

  @override
  Future<void> deleteBlog(int id) => _send("DELETE", "/entries/$id");

  @override
  Future<void> setLiked(int id, {required bool liked}) =>
      _send("PUT", "/entries/$id/like-info", body: {"likedByMe": liked});

  /// Sends a request and returns the decoded JSON body, or `null` when there is none.
  Future<Object?> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, Object?>? body,
  }) async {
    final request = http.Request(method, _baseUrl.resolve(path).replace(queryParameters: query))
      ..headers["Accept"] = "application/json";
    final token = await _accessToken();
    if (token != null) request.headers["Authorization"] = "Bearer $token";
    if (body != null) {
      request.headers["Content-Type"] = "application/json";
      request.body = jsonEncode(body);
    }

    final response = await http.Response.fromStream(await _client.send(request));
    // decode as UTF-8 even if the server does not send a charset, so umlauts stay intact
    final text = utf8.decode(response.bodyBytes);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw BlogApiException(response.statusCode, text);
    }
    return text.isEmpty ? null : jsonDecode(text);
  }
}
