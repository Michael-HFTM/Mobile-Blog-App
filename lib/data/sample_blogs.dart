import 'package:blog_app/models/blog.dart';

// shortcut: static sample entries in the shape of the "data" array from GET /entries; replace with a repository once the backend is wired up.
final sampleBlogs = <Map<String, dynamic>>[
  {
    "id": 1,
    "title": "Flutter Grundlagen",
    "contentPreview": "Heute habe ich gelernt, wie Widgets in Flutter aufgebaut sind und warum alles ein Widget ist.",
    "author": "michael-hftm",
    "createdAt": "2026-09-20T09:15:00",
    "likes": 4,
    "comments": 1,
  },
  {
    "id": 2,
    "title": "ListView vs. Column",
    "contentPreview": "Column scrollt nicht, ListView schon. Mit ListView.builder werden nur die sichtbaren Einträge gebaut.",
    "author": "student@hftm.ch",
    "createdAt": "2026-09-22T14:30:00",
    "likes": 2,
    "comments": 0,
  },
  {
    "id": 3,
    "title": "Mein Wochenende",
    "contentPreview": "Am Samstag war ich in der Schule, am Sonntag habe ich an meiner Blog-App weitergearbeitet.",
    "author": "michael-hftm",
    "createdAt": "2026-09-25T18:32:59",
    "likes": 0,
    "comments": 3,
  },
].map(Blog.fromJson).toList();
