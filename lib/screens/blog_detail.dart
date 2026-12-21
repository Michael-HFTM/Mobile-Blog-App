import 'package:blog_app/models/blog.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class BlogDetail extends StatelessWidget {
  const BlogDetail({super.key, required this.id});

  final int id;

  void _goTo(BuildContext context, List<Blog> blogList, int index) {
    // go() rebuilds the stack as list -> detail, so "back" always returns to the list
    context.go(AppRoutes.toBlogDetail(blogList[index].id));
  }

  Future<void> _confirmDelete(BuildContext context, Blog blog) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Beitrag löschen?"),
        content: const Text("Dieser Beitrag wird endgültig gelöscht."),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text("Abbrechen"),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text("Löschen"),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final provider = context.read<BlogProvider>();
    // leave the page first, it can't show a blog that no longer exists
    context.go(AppRoutes.home);
    await provider.deleteBlog(blog);
  }

  @override
  Widget build(BuildContext context) {
    final blogList = context.watch<BlogProvider>().blogs;
    final index = blogList.indexWhere((b) => b.id == id);
    // the page is still built while closing after the blog was deleted
    if (index == -1) return const Scaffold();
    final blog = blogList[index];
    final textTheme = Theme.of(context).textTheme;
    final hasPrevious = index > 0;
    final hasNext = index + 1 < blogList.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(blog.title),
        actions: [
          IconButton(
            onPressed: () => _confirmDelete(context, blog),
            icon: const Icon(Icons.delete),
            tooltip: "Löschen",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go(AppRoutes.toBlogEdit(blog.id)),
        tooltip: "Bearbeiten",
        child: const Icon(Icons.edit),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text(blog.title, style: textTheme.headlineSmall),
          const SizedBox(height: 8.0),
          BlogMeta(blog: blog),
          const SizedBox(height: 16.0),
          Text(blog.contentPreview, style: textTheme.bodyLarge),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: hasPrevious ? () => _goTo(context, blogList, index - 1) : null,
              icon: const Icon(Icons.chevron_left),
              tooltip: "Vorheriger Blog",
            ),
            Text("${index + 1} / ${blogList.length}", style: textTheme.labelLarge),
            IconButton(
              onPressed: hasNext ? () => _goTo(context, blogList, index + 1) : null,
              icon: const Icon(Icons.chevron_right),
              tooltip: "Nächster Blog",
            ),
          ],
        ),
      ),
    );
  }
}

class BlogMeta extends StatelessWidget {
  const BlogMeta({super.key, required this.blog});

  final Blog blog;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final iconColor = theme.colorScheme.onSurfaceVariant;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${blog.author} · ${blog.createdAt.day}.${blog.createdAt.month}.${blog.createdAt.year}",
          style: style,
        ),
        const SizedBox(height: 4.0),
        Row(
          children: [
            IconButton(
              onPressed: () => context.read<BlogProvider>().toggleLike(blog),
              icon: Icon(blog.likedByMe ? Icons.favorite : Icons.favorite_border, size: 16),
              color: blog.likedByMe ? theme.colorScheme.primary : iconColor,
              tooltip: blog.likedByMe ? "Gefällt mir nicht mehr" : "Gefällt mir",
              visualDensity: VisualDensity.compact,
            ),
            Text("${blog.likes}", style: style),
            const SizedBox(width: 16.0),
            Icon(Icons.comment_outlined, size: 16, color: iconColor),
            const SizedBox(width: 4.0),
            Text("${blog.comments}", style: style),
          ],
        ),
      ],
    );
  }
}
