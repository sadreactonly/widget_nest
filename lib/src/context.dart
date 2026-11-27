import 'package:material_ui/material_ui.dart';

/// Theme access without any application-specific localisation dependency.
extension ContextExtension on BuildContext {
  /// Returns the nearest Material theme and registers an inherited dependency.
  ThemeData get theme => Theme.of(this);

  /// The nearest Material color scheme; updates when the theme changes.
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// The nearest Material typography; updates when the theme changes.
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// The ambient media size, not this widget's layout constraints.
  /// Subscribes only to size changes rather than all MediaQuery fields.
  Size get mediaSize => MediaQuery.sizeOf(this);

  /// Obscured screen regions, such as the on-screen keyboard.
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  /// The platform's text scaler, including nonlinear accessibility scaling.
  TextScaler get textScaler => MediaQuery.textScalerOf(this);
}
