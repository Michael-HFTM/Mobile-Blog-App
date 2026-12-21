import 'dart:convert';

import 'package:blog_app/data/blog_api_data_source.dart';
import 'package:blog_app/data/blog_api_exception.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

final baseUrl = Uri.parse("https://blog.example.com");

const overviewJson = {
  "id": 1,
  "title": "Grüezi",
  "contentPreview": "Vorschau",
  "author": "michael-hftm",
  "createdAt": "2026-09-20T09:15:00",
  "likes": 4,
  "comments": 1,
  "likedByMe": false,
};

void main() {
  late List<http.Request> requests;

  /// Data source whose backend answers every request with [status] and [body].
  BlogApiDataSource dataSource({int status = 200, Object? body, String? token}) {
    requests = [];
    final client = MockClient((request) async {
      requests.add(request);
      // bytes without charset, like a backend that does not declare UTF-8
      return http.Response.bytes(body == null ? [] : utf8.encode(jsonEncode(body)), status);
    });
    return BlogApiDataSource(client: client, baseUrl: baseUrl, accessToken: () async => token);
  }

  group('reading', () {
    test('fetchBlogs loads one page of entries', () async {
      final blogs = await dataSource(
        body: {
          "data": [overviewJson],
          "pageIndex": 0,
          "pageSize": 100,
          "totalCount": 1,
          "maxPageSize": 1000,
        },
      ).fetchBlogs();

      expect(blogs.single.title, "Grüezi"); // umlaut decoded as UTF-8
      expect(requests.single.method, "GET");
      expect(requests.single.url.toString(), "https://blog.example.com/entries?pageSize=100");
      expect(requests.single.headers["Accept"], "application/json");
    });

    test('fetchBlog loads the full entry', () async {
      final entry = await dataSource(body: {...overviewJson, "content": "Der ganze Text"})
          .fetchBlog(1);

      expect(entry.content, "Der ganze Text");
      expect(requests.single.url.path, "/entries/1");
    });

    test('no Authorization header without a token', () async {
      await dataSource(body: {"data": []}).fetchBlogs();
      expect(requests.single.headers.containsKey("Authorization"), false);
    });
  });

  group('writing', () {
    test('createBlog posts title and content with the token', () async {
      await dataSource(token: "abc").createBlog(title: "Neu", content: "Hallo");

      final request = requests.single;
      expect(request.method, "POST");
      expect(request.url.path, "/entries");
      expect(request.headers["Authorization"], "Bearer abc");
      expect(request.headers["Content-Type"], startsWith("application/json"));
      expect(jsonDecode(request.body), {"title": "Neu", "content": "Hallo"});
    });

    test('updateBlog patches the entry', () async {
      await dataSource(status: 204).updateBlog(3, title: "Neu", content: "Hallo");

      expect(requests.single.method, "PATCH");
      expect(requests.single.url.path, "/entries/3");
      expect(jsonDecode(requests.single.body), {"title": "Neu", "content": "Hallo"});
    });

    test('deleteBlog deletes the entry', () async {
      await dataSource(status: 204).deleteBlog(3);

      expect(requests.single.method, "DELETE");
      expect(requests.single.url.path, "/entries/3");
    });

    test('setLiked puts the like info', () async {
      await dataSource(status: 204).setLiked(3, liked: true);

      expect(requests.single.method, "PUT");
      expect(requests.single.url.path, "/entries/3/like-info");
      expect(jsonDecode(requests.single.body), {"likedByMe": true});
    });
  });

  group('errors', () {
    test('error status throws a BlogApiException', () async {
      final call = dataSource(status: 500, body: "boom").fetchBlogs();
      await expectLater(
        call,
        throwsA(isA<BlogApiException>().having((e) => e.statusCode, "statusCode", 500)),
      );
    });

    test('401 is reported as unauthorized', () async {
      try {
        await dataSource(status: 401).deleteBlog(1);
        fail("should throw");
      } on BlogApiException catch (e) {
        expect(e.isUnauthorized, true);
        expect(e.toString(), "BlogApiException(401)");
      }
    });

    test('other errors are not unauthorized', () {
      expect(BlogApiException(404).isUnauthorized, false);
      expect(BlogApiException(400, "invalid").toString(), "BlogApiException(400: invalid)");
    });
  });

  test('without a token provider no token is sent', () async {
    requests = [];
    final source = BlogApiDataSource(
      client: MockClient((request) async {
        requests.add(request);
        return http.Response("", 204);
      }),
      baseUrl: baseUrl,
    );
    await source.deleteBlog(1);
    expect(requests.single.headers.containsKey("Authorization"), false);
  });
}
