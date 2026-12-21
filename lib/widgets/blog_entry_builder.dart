import 'package:blog_app/l10n/app_localizations.dart';
import 'package:blog_app/models/blog_entry.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/widgets/error_message.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

/// Loads the full post via [BlogProvider.loadEntry] and builds [builder] once it is there.
/// Shows a spinner while loading and a retry button if loading failed.
class BlogEntryBuilder extends StatefulWidget {
  const BlogEntryBuilder({super.key, required this.id, required this.builder});

  final int id;
  final Widget Function(BuildContext context, BlogEntry entry) builder;

  @override
  State<BlogEntryBuilder> createState() => _BlogEntryBuilderState();
}

class _BlogEntryBuilderState extends State<BlogEntryBuilder> {
  Future<void>? _loading;

  @override
  Widget build(BuildContext context) {
    final entry = context.watch<BlogProvider>().entry(widget.id);
    if (entry != null) {
      _loading = null; // load again if the entry is dropped after an edit
      return widget.builder(context, entry);
    }

    _loading ??= context.read<BlogProvider>().loadEntry(widget.id);
    return FutureBuilder(
      future: _loading,
      builder: (context, snapshot) => snapshot.hasError
          ? RetryMessage(
              message: AppLocalizations.of(context).postLoadFailed,
              onRetry: () => setState(() => _loading = null),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
