import 'package:blog_app/models/blog.dart';
import 'package:material_ui/material_ui.dart';

class BlogDetail extends StatefulWidget {

  const BlogDetail({super.key, required this.blogList, required this.index});

  final int index;
  final List<Blog> blogList;

  @override
  State<StatefulWidget> createState() => _BlogDetailState();
}

class _BlogDetailState extends State<BlogDetail> {
  @override
  void initState() {
    super.initState();
  }

  void _goTo(int index) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (context) => BlogDetail(blogList: widget.blogList, index: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final blog = widget.blogList[widget.index];
    final hasPrevious = widget.index > 0;
    final hasNext = widget.index + 1 < widget.blogList.length;

    return Scaffold(
      appBar: AppBar(title: const Text("Blogdetail")),
      body: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                blog.title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 8.0),
              Text(blog.content),
              const SizedBox(height: 8.0),
              Text(
                "${blog.createdAt.day}.${blog.createdAt.month}.${blog.createdAt.year}",
              ),
              const SizedBox(height: 8.0),
              Row(
                children: [
                  IconButton(
                    onPressed: hasPrevious ? () => _goTo(widget.index - 1) : null,
                    icon: const Icon(Icons.chevron_left),
                    tooltip: "Vorheriger Blog",
                  ),
                  IconButton(
                    onPressed: hasNext ? () => _goTo(widget.index + 1) : null,
                    icon: const Icon(Icons.chevron_right),
                    tooltip: "Nächster Blog",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
