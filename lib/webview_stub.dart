void initWebviewPlatform() {
  // Stub - does nothing on mobile/VM.
}

/// Registers a listener for web iframe postMessage help navigation events.
/// Returns a disposer callback to remove the listener.
void Function() listenForHelpNavMessages(
  void Function(String target) onNavigate,
) {
  return () {};
}
