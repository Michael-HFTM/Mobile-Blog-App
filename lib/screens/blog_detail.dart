import 'package:blog_app/models/blog.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class BlogDetail extends StatelessWidget {
  const BlogDetail({super.key, required this.blogList, required this.index});

  final int index;
  final List<Blog> blogList;

  void _goTo(BuildContext context, int index) {
    // go() rebuilds the stack as list -> detail, so "back" always returns to the list
    context.go(AppRoutes.toBlogDetail(blogList[index].id));
  }

  Future<void> _confirmDelete(BuildContext context) async {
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
    // UI only: nothing is deleted yet, just return to the list
    if (confirmed == true && context.mounted) context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final blog = blogList[index];
    final textTheme = Theme.of(context).textTheme;
    final hasPrevious = index > 0;
    final hasNext = index + 1 < blogList.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(blog.title),
        actions: [
          IconButton(
            onPressed: () => context.go(AppRoutes.toBlogEdit(blog.id)),
            icon: const Icon(Icons.edit),
            tooltip: "Bearbeiten",
          ),
          IconButton(
            onPressed: () => _confirmDelete(context),
            icon: const Icon(Icons.delete),
            tooltip: "Löschen",
          ),
        ],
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
              onPressed: hasPrevious ? () => _goTo(context, index - 1) : null,
              icon: const Icon(Icons.chevron_left),
              tooltip: "Vorheriger Blog",
            ),
            Text("${index + 1} / ${blogList.length}", style: textTheme.labelLarge),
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
            Icon(Icons.favorite_border, size: 16, color: iconColor),
            const SizedBox(width: 4.0),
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
