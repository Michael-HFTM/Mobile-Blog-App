import 'package:blog_app/l10n/app_localizations.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:blog_app/widgets/blog_entry_builder.dart';
import 'package:blog_app/widgets/error_message.dart';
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
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deletePostTitle),
        content: Text(l10n.deletePostMessage),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.cancel)),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.delete)),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final provider = context.read<BlogProvider>();
    final messenger = ScaffoldMessenger.of(context);
    // leave the page first, it can't show a blog that no longer exists
    context.go(AppRoutes.home);
    try {
      await provider.deleteBlog(blog);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(errorMessage(l10n, e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final blogList = context.watch<BlogProvider>().blogs;
    final index = blogList.indexWhere((b) => b.id == id);
    // the page is still built while closing after the blog was deleted
    if (index == -1) return const Scaffold();
    final blog = blogList[index];
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final hasPrevious = index > 0;
    final hasNext = index + 1 < blogList.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(blog.title),
        actions: [
          IconButton(
            onPressed: () => _confirmDelete(context, blog),
            icon: const Icon(Icons.delete),
            tooltip: l10n.delete,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go(AppRoutes.toBlogEdit(blog.id)),
        tooltip: l10n.edit,
        child: const Icon(Icons.edit),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text(blog.title, style: textTheme.headlineSmall),
          const SizedBox(height: 8.0),
          BlogMeta(blog: blog),
          const SizedBox(height: 16.0),
          BlogEntryBuilder(
            id: blog.id,
            builder: (context, entry) => Text(entry.content, style: textTheme.bodyLarge),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: hasPrevious ? () => _goTo(context, blogList, index - 1) : null,
              icon: const Icon(Icons.chevron_left),
              tooltip: l10n.previousPost,
            ),
            Text(l10n.postPosition(index + 1, blogList.length), style: textTheme.labelLarge),
            IconButton(
              onPressed: hasNext ? () => _goTo(context, blogList, index + 1) : null,
              icon: const Icon(Icons.chevron_right),
              tooltip: l10n.nextPost,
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
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.authorAndDate(blog.author, blog.createdAt), style: style),
        const SizedBox(height: 4.0),
        Row(
          children: [
            IconButton(
              onPressed: () async {
                try {
                  await context.read<BlogProvider>().toggleLike(blog);
                } catch (e) {
                  if (context.mounted) showError(context, e);
                }
              },
              icon: Icon(blog.likedByMe ? Icons.favorite : Icons.favorite_border, size: 16),
              color: blog.likedByMe ? theme.colorScheme.primary : iconColor,
              tooltip: blog.likedByMe ? l10n.unlike : l10n.like,
              visualDensity: VisualDensity.compact,
            ),
            Text(l10n.count(blog.likes), style: style),
            const SizedBox(width: 16.0),
            Icon(Icons.comment_outlined, size: 16, color: iconColor),
            const SizedBox(width: 4.0),
            Text(l10n.count(blog.comments), style: style),
          ],
        ),
      ],
    );
  }
}
