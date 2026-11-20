import 'package:blog_app/models/blog.dart';
import 'package:blog_app/screens/layout_demo.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final blogs = [
    Blog(
      title: "Flutter Grundlagen",
      content: "Heute habe ich gelernt, wie Widgets in Flutter aufgebaut sind und warum alles ein Widget ist.",
      createdAt: DateTime.now(),
    ),
    Blog(
      title: "ListView vs. Column",
      content: "Column scrollt nicht, ListView schon. Mit ListView.builder werden nur die sichtbaren Einträge gebaut.",
      createdAt: DateTime.now(),
    ),
    Blog(
      title: "Mein Wochenende",
      content: "Am Samstag war ich in der Schule, am Sonntag habe ich an meiner Blog-App weitergearbeitet.",
      createdAt: DateTime.now(),
    ),
  ];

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
            icon: const Icon(Icons.dashboard),
            tooltip: "Layout-Demo",
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LayoutDemo()),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(
          () => blogs.add(
            Blog(
              title: "Neuer Blog",
              content: "Dieser Blog wurde gerade hinzugefügt.",
              createdAt: DateTime.now(),
            ),
          ),
        ),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: blogs.length,
          itemBuilder: (context, index) => BlogWidget(blog: blogs[index]),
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
    return Card(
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
          ],
        ),
      ),
    );
  }
}
