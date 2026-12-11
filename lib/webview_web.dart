// ignore_for_file: depend_on_referenced_packages
import 'dart:js_interop';
import 'package:web/web.dart' as web;
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';
import 'package:webview_flutter_web/webview_flutter_web.dart';

void initWebviewPlatform() {
  WebViewPlatform.instance ??= WebWebViewPlatform();
}

/// Registers a window `message` listener for `spacetime-help-nav:` events
/// posted from the help WebView srcdoc iframe. Returns a disposer callback.
void Function() listenForHelpNavMessages(
  void Function(String target) onNavigate,
) {
  const prefix = 'spacetime-help-nav:';
  final listener = ((web.Event event) {
    if (event.isA<web.MessageEvent>()) {
      final data = (event as web.MessageEvent).data;
      if (data != null && data.isA<JSString>()) {
        final text = (data as JSString).toDart;
        if (text.startsWith(prefix)) {
          final target = text.substring(prefix.length).trim();
          if (target.isNotEmpty) {
            onNavigate(target);
          }
        }
      }
    }
  }).toJS;
  web.window.addEventListener('message', listener);
  return () {
    web.window.removeEventListener('message', listener);
  };
}
