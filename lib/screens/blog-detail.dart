
import 'package:blog_app/models/blog.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

class BlogDetail extends StatefulWidget {


  const BlogDetail({super.key, required this.blog});

  final Blog blog;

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
    return Scaffold(
      appBar: AppBar(title: const Text("Blogdetail")),
      body: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.blog.title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 8.0),
              Text(widget.blog.content),
              SizedBox(height: 8.0),
              Text(
                "${widget.blog.createdAt.day}.${widget.blog.createdAt.month}.${widget.blog.createdAt.year}",
              ),
              SizedBox(height: 8.0),
              TextButton(onPressed: () => Navigator.of(context).pop(), child: Text("Zurück"))
            ],
          ),
        ),
      )
    );
  }


}