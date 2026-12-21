import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/screens/blog_detail.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late List<Blog> _blogs;

  @override
  void initState() {
    super.initState();
    _blogs = BlogRepository.instance.getBlogs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Blog")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: _blogs.length,
          itemBuilder: (context, index) => BlogWidget(blog: _blogs[index]),
        ),
      ),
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
