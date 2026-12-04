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

  @override
  Widget build(BuildContext context) {
    final blog = widget.blogList[widget.index];
    final hasNext = widget.blogList.length > widget.index;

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
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 8.0),
              Text(blog.content),
              SizedBox(height: 8.0),
              Text(
                "${blog.createdAt.day}.${blog.createdAt.month}.${blog.createdAt.year}",
              ),
              SizedBox(height: 8.0),
              Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text("Zurück"),
                  ),
                  TextButton(
                    onPressed: () => {
                      Navigator.of(context).push(
                          MaterialPageRoute<void>(
                              builder: (context) => BlogDetail(blogList: blogList, index: index)
                          ),
                      )    
                    }
              ),
            ],
          ),
        ),
      ),
    );
  }
}
