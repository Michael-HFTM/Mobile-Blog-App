import 'package:blog_app/l10n/app_localizations.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:blog_app/widgets/blog_entry_builder.dart';
import 'package:blog_app/widgets/error_message.dart';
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
  bool _saving = false;

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? AppLocalizations.of(context).fieldRequired : null;

  Future<void> _save() async {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();

    setState(() => _saving = true);
    final provider = context.read<BlogProvider>();
    final blog = widget.blog;
    try {
      if (blog != null) {
        await provider.updateBlog(blog, title: _title, content: _content);
        if (mounted) context.pop();
      } else {
        await provider.addBlog(title: _title, content: _content);
        form.reset(); // the tab keeps its state, so start with an empty form next time
        if (mounted) context.go(AppRoutes.home);
      }
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final blog = widget.blog;

    return Scaffold(
      appBar: AppBar(title: Text(blog == null ? l10n.newPost : l10n.editPost)),
      body: blog == null
          ? _form(l10n)
          // the list only has a preview, editing needs the full content
          : BlogEntryBuilder(
              id: blog.id,
              builder: (context, entry) => _form(l10n, title: entry.title, content: entry.content),
            ),
    );
  }

  Widget _form(AppLocalizations l10n, {String? title, String? content}) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                TextFormField(
                  initialValue: title,
                  decoration: InputDecoration(labelText: l10n.title),
                  validator: _required,
                  onSaved: (value) => _title = value!.trim(),
                ),
                const SizedBox(height: 16.0),
                TextFormField(
                  initialValue: content,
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
                child: FilledButton(onPressed: _saving ? null : _save, child: Text(l10n.save)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
