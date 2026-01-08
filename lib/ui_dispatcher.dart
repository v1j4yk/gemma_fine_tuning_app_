import 'app_state.dart';

typedef AlertCallback = void Function(String title, String message);

class UIDispatcher {
  final AppState state;
  final AlertCallback? onShowAlert;

  UIDispatcher(this.state, {this.onShowAlert});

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

      case 'change_app_title':
        final title = args['title'] as String?;
        if (title != null) {
          state.setAppTitle(title);
          return 'App title changed to $title';
        }
        return 'Missing title parameter';

      case 'show_alert':
        final title = args['title'] as String?;
        final message = args['message'] as String?;
        if (title != null && message != null) {
          onShowAlert?.call(title, message);
          return 'Alert shown: $title';
        }
        return 'Missing title or message parameter';

      default:
        return 'Unknown function: $name';
    }
  }
}
