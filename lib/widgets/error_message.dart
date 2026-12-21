import 'package:blog_app/data/blog_api_exception.dart';
import 'package:blog_app/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// A message for a failed change that the user can understand.
String errorMessage(AppLocalizations l10n, Object error) =>
    error is BlogApiException && error.isUnauthorized ? l10n.loginRequired : l10n.actionFailed;

/// Shows [errorMessage] in a snack bar.
void showError(BuildContext context, Object error) {
  final message = errorMessage(AppLocalizations.of(context), error);
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

/// Centered message with a retry button, e.g. when loading failed.
class RetryMessage extends StatelessWidget {
  const RetryMessage({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 8.0),
            TextButton(onPressed: onRetry, child: Text(AppLocalizations.of(context).retry)),
          ],
        ),
      ),
    );
  }
}
