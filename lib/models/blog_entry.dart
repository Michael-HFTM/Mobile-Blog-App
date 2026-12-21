// Matches Entry from GET /entries/{id} of the blog backend: the full post, not only a preview.
class BlogEntry {
  final int id;
  final String title;
  final String content;
  final String author;
  final DateTime createdAt;

  BlogEntry({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.createdAt,
  });

  factory BlogEntry.fromJson(Map<String, dynamic> json) => BlogEntry(
    id: json['id'] as int,
    title: json['title'] as String,
    content: json['content'] as String,
    author: json['author'] as String,
    // backend sends LocalDateTime without time zone
    createdAt: DateTime.parse(json['createdAt'] as String),
  );
}
