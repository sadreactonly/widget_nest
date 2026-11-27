# Contributing

Keep the package focused on Flutter-focused conveniences. Preserve existing method
names and defaults unless a deliberate API change is agreed. Use Flutter's native
constructors rather than extending the wrapper surface speculatively.

Add regression tests for layout behavior, condition handling, or argument changes.
Run the README's format, analysis, and test commands before sharing changes. CI tests the minimum supported Flutter SDK and stable.
Keep both supported when adding constructor options. Use core Flutter widgets
for layout and the official material_ui package for Material types; avoid the
deprecated bundled Material import.

Open focused issues or pull requests with a minimal reproduction. Do not include
credentials or private application data.
Keep examples free of app-specific services and user data. Do not remove
`publish_to: none` or publish the package without explicit approval.
