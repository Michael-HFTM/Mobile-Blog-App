import 'package:blog_app/models/blog.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

// Create (blog == null) and edit share one screen.
class BlogEditor extends StatefulWidget {
  const BlogEditor({super.key, this.blog});

  final Blog? blog;

  @override
  State<BlogEditor> createState() => _BlogEditorState();
}

class _BlogEditorState extends State<BlogEditor> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.blog?.title);
  late final _content = TextEditingController(text: widget.blog?.contentPreview);

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? "Darf nicht leer sein" : null;

  void _save() {
    // UI only: nothing is persisted yet. Editing returns to the detail page,
    // creating (its own tab, nothing to pop) goes to the list.
    if (!_formKey.currentState!.validate()) return;
    if (context.canPop()) return context.pop();
    // the tab keeps its state, so start with an empty form next time
    _title.clear();
    _content.clear();
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.blog == null ? "Neuer Beitrag" : "Beitrag bearbeiten"),
        actions: [
          IconButton(onPressed: _save, icon: const Icon(Icons.check), tooltip: "Speichern"),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: "Titel"),
              validator: _required,
            ),
            const SizedBox(height: 16.0),
            TextFormField(
              controller: _content,
              decoration: const InputDecoration(labelText: "Inhalt", alignLabelWithHint: true),
              minLines: 8,
              maxLines: null,
              validator: _required,
            ),
          ],
        ),
      ),
    );
  }
}
