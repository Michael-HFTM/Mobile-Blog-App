// Matches EntryOverview from GET /entries of the blog backend.
class Blog {
  final int id;
  final String title;
  final String contentPreview;
  final String author;
  final DateTime createdAt;
  final int likes;
  final int comments; // number of comments, not the comments themselves
  final bool likedByMe;

  Blog({
    required this.id,
    required this.title,
    required this.contentPreview,
    required this.author,
    required this.createdAt,
    required this.likes,
    required this.comments,
    required this.likedByMe,
  });

  factory Blog.fromJson(Map<String, dynamic> json) => Blog(
    id: json['id'] as int,
    title: json['title'] as String,
    contentPreview: json['contentPreview'] as String,
    author: json['author'] as String,
    // backend sends LocalDateTime without time zone
    createdAt: DateTime.parse(json['createdAt'] as String),
    likes: json['likes'] as int,
    comments: json['comments'] as int,
    likedByMe: json['likedByMe'] as bool,
  );

  Blog copyWith({String? title, String? contentPreview, int? likes, bool? likedByMe}) => Blog(
    id: id,
    title: title ?? this.title,
    contentPreview: contentPreview ?? this.contentPreview,
    author: author,
    createdAt: createdAt,
    likes: likes ?? this.likes,
    comments: comments,
    likedByMe: likedByMe ?? this.likedByMe,
  );
}
