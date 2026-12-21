import 'package:blog_app/models/blog.dart';
import 'package:blog_app/models/blog_entry.dart';

/// A blog with sensible defaults for tests.
Blog testBlog({int id = 1, String title = "Titel", int likes = 0, bool likedByMe = false}) => Blog(
  id: id,
  title: title,
  contentPreview: "Inhalt",
  author: "michael-hftm",
  createdAt: DateTime(2026, 9, 20),
  likes: likes,
  comments: 0,
  likedByMe: likedByMe,
);

/// A full post with sensible defaults for tests.
BlogEntry testEntry({int id = 1, String title = "Titel", String content = "Der ganze Text"}) =>
    BlogEntry(
      id: id,
      title: title,
      content: content,
      author: "michael-hftm",
      createdAt: DateTime(2026, 9, 20),
    );
