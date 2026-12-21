import 'package:blog_app/l10n/app_localizations.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

// Create (blog == null) and edit share one screen.
class BlogEditor extends StatefulWidget {
  const BlogEditor({super.key, this.blog});

  final Blog? blog;

  @override
  State<BlogEditor> createState() => _BlogEditorState();
}

class _BlogEditorState extends State<BlogEditor> {
  final _formKey = GlobalKey<FormState>();
  String _title = "";
  String _content = "";

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? AppLocalizations.of(context).fieldRequired : null;

  void _save() {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();

    final blog = widget.blog;
    if (blog != null) {
      context.read<BlogProvider>().updateBlog(blog, title: _title, content: _content);
      context.pop();
      return;
    }
    context.read<BlogProvider>().addBlog(title: _title, content: _content);
    form.reset(); // the tab keeps its state, so start with an empty form next time
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(widget.blog == null ? l10n.newPost : l10n.editPost)),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  TextFormField(
                    initialValue: widget.blog?.title,
                    decoration: InputDecoration(labelText: l10n.title),
                    validator: _required,
                    onSaved: (value) => _title = value!.trim(),
                  ),
                  const SizedBox(height: 16.0),
                  TextFormField(
                    initialValue: widget.blog?.contentPreview,
                    decoration: InputDecoration(labelText: l10n.content, alignLabelWithHint: true),
                    minLines: 8,
                    maxLines: null,
                    validator: _required,
                    onSaved: (value) => _content = value!.trim(),
                  ),
                ],
              ),
            ),
            // in the body (not bottomNavigationBar), so it moves up with the keyboard
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(onPressed: _save, child: Text(l10n.save)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
