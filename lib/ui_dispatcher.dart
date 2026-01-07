import 'app_state.dart';

class UIDispatcher {
  final AppState state;

  UIDispatcher(this.state);

  Future<String> execute(String name, Map<String, dynamic> args) async {
    switch (name) {
      case 'change_theme':
        final theme = args['theme'] as String?;
        if (theme != null) {
          state.setTheme(theme);
          return 'Theme changed to $theme';
        }
        return 'Missing theme parameter';

      case 'change_background_color':
        final color = args['color'] as String?;
        if (color != null) {
          state.setBackgroundColor(color);
          return 'Background changed to $color';
        }
        return 'Missing color parameter';

      case 'change_text_color':
        final color = args['color'] as String?;
        if (color != null) {
          state.setTextColor(color);
          return 'Text color changed to $color';
        }
        return 'Missing color parameter';

      case 'change_text_size':
        final size = args['size'] as String?;
        if (size != null) {
          state.setTextSize(size);
          return 'Text size changed to $size';
        }
        return 'Missing size parameter';

      default:
        return 'Unknown function: $name';
    }
  }
}
