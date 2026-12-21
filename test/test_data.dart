import 'package:blog_app/models/blog.dart';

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
