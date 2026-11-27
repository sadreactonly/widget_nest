/// Utilities for initial ASCII letter capitalisation.
extension StringExtensions on String {
  /// Uppercases an initial a–z character; leaves other characters unchanged.
  String capitalize() => isEmpty
      ? this
      : replaceFirstMapped(
          RegExp(r'^[a-z]'),
          (match) => match.group(0)!.toUpperCase(),
        );
}
