import 'package:blog_app/models/blog.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Blog.fromJson parses an EntryOverview from the backend', () {
    final blog = Blog.fromJson({
      "author": "michael-hftm",
      "comments": 2,
      "contentPreview": "Wow, this title is so interesting!",
      "createdAt": "2026-09-25T18:32:59",
      "createdByMe": false,
      "headerImageUrl": "",
      "id": 862,
      "likedByMe": false,
      "likes": 3,
      "title": "Interesting Title",
      "updatedAt": "2026-09-25T18:32:59",
    });

    expect(blog.id, 862);
    expect(blog.title, "Interesting Title");
    expect(blog.contentPreview, "Wow, this title is so interesting!");
    expect(blog.author, "michael-hftm");
    expect(blog.createdAt, DateTime(2026, 9, 25, 18, 32, 59));
    expect(blog.likes, 3);
    expect(blog.comments, 2);
    expect(blog.likedByMe, false);
  });
}
