import 'package:blog_app/models/blog.dart';
import 'package:material_ui/material_ui.dart';

class BlogDetail extends StatelessWidget {
  const BlogDetail({super.key, required this.blogList, required this.index});

  final int index;
  final List<Blog> blogList;

  void _goTo(BuildContext context, int index) {
    // replace instead of push, so "back" always returns to the list
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (context) => BlogDetail(blogList: blogList, index: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final blog = blogList[index];
    final hasPrevious = index > 0;
    final hasNext = index + 1 < blogList.length;

    return Scaffold(
      appBar: AppBar(title: Text(blog.title)),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text(
            blog.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          const SizedBox(height: 8.0),
          BlogMeta(blog: blog),
          const SizedBox(height: 16.0),
          Text(blog.contentPreview, style: const TextStyle(fontSize: 16)),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: hasPrevious ? () => _goTo(context, index - 1) : null,
              icon: const Icon(Icons.chevron_left),
              tooltip: "Vorheriger Blog",
            ),
            Text("${index + 1} / ${blogList.length}"),
            IconButton(
              onPressed: hasNext ? () => _goTo(context, index + 1) : null,
              icon: const Icon(Icons.chevron_right),
              tooltip: "Nächster Blog",
            ),
          ],
        ),
      ),
    );
  }
}

// Author, date, likes and comment count; shared by list card and detail page.
class BlogMeta extends StatelessWidget {
  const BlogMeta({super.key, required this.blog});

  final Blog blog;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${blog.author} · ${blog.createdAt.day}.${blog.createdAt.month}.${blog.createdAt.year}",
        ),
        const SizedBox(height: 4.0),
        Row(
          children: [
            const Icon(Icons.favorite_border, size: 16),
            const SizedBox(width: 4.0),
            Text("${blog.likes}"),
            const SizedBox(width: 16.0),
            const Icon(Icons.comment_outlined, size: 16),
            const SizedBox(width: 4.0),
            Text("${blog.comments}"),
          ],
        ),
      ],
    );
  }
}
