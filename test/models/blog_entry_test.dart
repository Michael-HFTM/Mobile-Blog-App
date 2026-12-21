import 'package:blog_app/models/blog_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('BlogEntry.fromJson parses an Entry from the backend', () {
    final entry = BlogEntry.fromJson({
      "id": 862,
      "title": "Interesting Title",
      "content": "The whole text, not only a preview.",
      "author": "michael-hftm",
      "createdAt": "2026-09-25T18:32:59",
      "updatedAt": "2026-09-25T18:32:59",
      "comments": [],
      "likes": 3,
      "likedByMe": false,
      "createdByMe": true,
    });

    expect(entry.id, 862);
    expect(entry.title, "Interesting Title");
    expect(entry.content, "The whole text, not only a preview.");
    expect(entry.author, "michael-hftm");
    expect(entry.createdAt, DateTime(2026, 9, 25, 18, 32, 59));
  });
}
