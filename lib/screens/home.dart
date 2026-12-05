import 'package:blog_app/models/blog.dart';
import 'package:blog_app/screens/blog_detail.dart';
import 'package:blog_app/screens/blog_editor.dart';
import 'package:blog_app/screens/settings.dart';
import 'package:material_ui/material_ui.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // sample entries in the shape of the "data" array from GET /entries
  final blogs = <Map<String, dynamic>>[
    {
      "id": 1,
      "title": "Flutter Grundlagen",
      "contentPreview": "Heute habe ich gelernt, wie Widgets in Flutter aufgebaut sind und warum alles ein Widget ist.",
      "author": "michael-hftm",
      "createdAt": "2026-09-20T09:15:00",
      "likes": 4,
      "comments": 1,
    },
    {
      "id": 2,
      "title": "ListView vs. Column",
      "contentPreview": "Column scrollt nicht, ListView schon. Mit ListView.builder werden nur die sichtbaren Einträge gebaut.",
      "author": "student@hftm.ch",
      "createdAt": "2026-09-22T14:30:00",
      "likes": 2,
      "comments": 0,
    },
    {
      "id": 3,
      "title": "Mein Wochenende",
      "contentPreview": "Am Samstag war ich in der Schule, am Sonntag habe ich an meiner Blog-App weitergearbeitet.",
      "author": "michael-hftm",
      "createdAt": "2026-09-25T18:32:59",
      "likes": 0,
      "comments": 3,
    },
  ].map(Blog.fromJson).toList();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Blog"),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (context) => const Settings()),
            ),
            icon: const Icon(Icons.settings),
            tooltip: "Einstellungen",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const BlogEditor()),
        ),
        tooltip: "Neuer Beitrag",
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: blogs.length,
          itemBuilder: (context, index) => BlogWidget(blogList: blogs, index: index),
        ),
      ),
    );
  }
}

class BlogWidget extends StatelessWidget {
  const BlogWidget({super.key, required this.blogList, required this.index});

  final List<Blog> blogList;
  final int index;

  @override
  Widget build(BuildContext context) {
    final blog = blogList[index];

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => BlogDetail(blogList: blogList, index: index),
          ),
        ),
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
              Text(blog.contentPreview, maxLines: 3, overflow: TextOverflow.ellipsis),
              SizedBox(height: 8.0),
              BlogMeta(blog: blog),
            ],
          ),
        ),
      ),
    );
  }
}
