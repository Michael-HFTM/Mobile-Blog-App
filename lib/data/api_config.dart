/// Base URL of the blog backend. Override with `--dart-define=BLOG_API_URL=...`.
final blogApiUrl = Uri.parse(
  const String.fromEnvironment(
    "BLOG_API_URL",
    defaultValue:
        "https://d-cap-blog-backend---v2.whitepond-b96fee4b.westeurope.azurecontainerapps.io",
  ),
);
