import 'package:blog_app/l10n/app_localizations.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/screens/blog_detail.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:blog_app/widgets/error_message.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BlogProvider>();
    final blogs = provider.blogs;
    final l10n = AppLocalizations.of(context);

    Future<void> refresh() async {
      await provider.loadBlogs();
      if (provider.error != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.loadFailed)));
      }
    }

    final Widget body;
    if (blogs.isNotEmpty) {
      body = RefreshIndicator(
        onRefresh: refresh,
        child: ListView.builder(
          // pull-to-refresh also works when the list is shorter than the screen
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(8.0),
          itemCount: blogs.length,
          itemBuilder: (context, index) => BlogWidget(blog: blogs[index]),
        ),
      );
    } else if (provider.isLoading) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = RetryMessage(
        message: provider.error == null ? l10n.noPosts : l10n.loadFailed,
        onRetry: provider.loadBlogs,
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeTitle)),
      body: body,
    );
  }
}

class BlogWidget extends StatelessWidget {
  const BlogWidget({super.key, required this.blog});

  final Blog blog;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(AppRoutes.toBlogDetail(blog.id)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(blog.title, style: textTheme.titleMedium),
              const SizedBox(height: 8.0),
              Text(
                blog.contentPreview,
                style: textTheme.bodyMedium,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8.0),
              BlogMeta(blog: blog),
            ],
          ),
        ),
      ),
    );
  }
}
