import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;

import 'package:flutter/services.dart' show rootBundle;
import 'webview_stub.dart' if (dart.library.js_interop) 'webview_web.dart';

import "printer.dart";
import 'settings.dart';
import 'l10n/l10n_extension.dart';
import 'navigation.dart';

class HelpScreen extends StatefulWidget {
  final Settings settings;
  final String initialPage;
  static const routeName = "/help";
  const HelpScreen(this.settings, {this.initialPage = "about.html", super.key});

  /// Decodes an HTTP response body as UTF-8 regardless of whether the server
  /// includes a `charset=utf-8` parameter in `Content-Type` (`response.body`
  /// defaults to Latin-1 when `charset` is omitted, corrupting UTF-8 smart
  /// quotes and localized text).
  static String decodeHttpResponse(http.Response response) {
    return utf8.decode(response.bodyBytes, allowMalformed: true);
  }

  /// Detects when Firebase Hosting's SPA catch-all rewrite returned the app's
  /// own `index.html` (HTTP 200) for a missing localized asset.
  static bool isSpaFallback(String html) {
    return html.contains('flutter_bootstrap.js');
  }

  static String colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2)}';
  }

  static String generateThemeCss(ColorScheme scheme) {
    final bgHex = colorToHex(scheme.surface);
    final textHex = colorToHex(scheme.onSurface);
    final sectionHex = colorToHex(scheme.surfaceContainerHighest);
    final primaryHex = colorToHex(scheme.primary);
    final borderHex = colorToHex(scheme.outline);

    return '''
<style id="theme-style">
html, body, .container {
  background: $bgHex !important;
  color: $textHex !important;
}
section {
  background: $sectionHex !important;
  border: 1px solid $borderHex !important;
  color: $textHex !important;
}
h1, h2, h3, h4, .title {
  color: $primaryHex !important;
}
p, li, td, th {
  color: $textHex !important;
}
table, th, td {
  border-color: $borderHex !important;
}
th {
  background: $sectionHex !important;
  color: $primaryHex !important;
}
a {
  color: $primaryHex !important;
}
a:visited {
  color: $primaryHex !important;
}
a:hover {
  color: $textHex !important;
}
code {
  background: $sectionHex !important;
  color: $textHex !important;
  padding: 2px 4px !important;
  border-radius: 4px !important;
}
nav {
  background-color: $sectionHex !important;
}
header, footer {
  background: inherit !important;
  color: $textHex !important;
}
</style>
''';
  }

  /// Parses an internal help link target such as `"files.html"` or
  /// `"files.html#google-drive-setup"` into a normalized filename and optional
  /// anchor fragment. Returns null for external or unsafe paths.
  static ({String filename, String? fragment})? parseHelpTarget(
    String rawTarget,
  ) {
    final trimmed = rawTarget.trim();
    if (trimmed.isEmpty) return null;
    if (RegExp(
      r'^(https?:|mailto:|javascript:)',
      caseSensitive: false,
    ).hasMatch(trimmed)) {
      return null;
    }
    final hashIndex = trimmed.indexOf('#');
    String path = hashIndex >= 0 ? trimmed.substring(0, hashIndex) : trimmed;
    final String? fragment = hashIndex >= 0
        ? trimmed.substring(hashIndex + 1).trim()
        : null;
    path = path.replaceFirst(RegExp(r'^(\./|/)+'), '');
    if (path.isEmpty || path.contains('..') || !path.endsWith('.html')) {
      return null;
    }
    return (
      filename: path,
      fragment: (fragment != null && fragment.isNotEmpty) ? fragment : null,
    );
  }

  /// Prepares raw HTML documentation for display in the WebView.
  static String prepareHtmlContent(
    String htmlContent, {
    required String cssContent,
    required bool isDark,
    String? versionTag,
    ColorScheme? colorScheme,
    String? fragment,
  }) {
    if (versionTag != null && versionTag.isNotEmpty) {
      htmlContent = htmlContent.replaceAll(
        RegExp(r'\{\{\s*VERSION\s*\}\}'),
        versionTag,
      );
    }

    // Ensure external links and /version5/ links open in the top browser tab/window
    // rather than inside the srcdoc iframe or triggering Flutter's SPA router.
    final anchorTargetRegExp = RegExp(
      r'<a\s+href="(https?://[^"]+|/version5/[^"]*)"(?![^>]*\btarget=)',
    );
    htmlContent = htmlContent.replaceAllMapped(anchorTargetRegExp, (match) {
      return '<a href="${match.group(1)}" target="_blank" rel="noopener"';
    });

    // Clean up any <pre class="mermaid"><code> blocks and unescape HTML entities
    // inside Mermaid source so quoted node labels and <br> tags parse cleanly.
    final mermaidRegExp = RegExp(
      r'<pre class="mermaid"><code>([\s\S]*?)</code></pre>',
    );
    htmlContent = htmlContent.replaceAllMapped(mermaidRegExp, (match) {
      final rawMermaid = (match.group(1) ?? '')
          .replaceAll('&quot;', '"')
          .replaceAll('&#39;', "'")
          .replaceAll('&lt;', '<')
          .replaceAll('&gt;', '>')
          .replaceAll('&amp;', '&');
      return '<pre class="mermaid">$rawMermaid</pre>';
    });

    if (htmlContent.contains('<pre class="mermaid">') &&
        !htmlContent.contains('mermaid.min.js')) {
      const mermaidScript =
          '<script src="https://cdn.jsdelivr.net/npm/mermaid/dist/mermaid.min.js"></script>\n'
          "<script>mermaid.initialize({ startOnLoad: true, theme: 'default' });</script>";
      if (htmlContent.contains('</body>')) {
        htmlContent = htmlContent.replaceFirst(
          '</body>',
          '$mermaidScript\n</body>',
        );
      } else {
        htmlContent = '$htmlContent\n$mermaidScript';
      }
    }

    // Replace stylesheet link with inlined CSS to avoid relative path loading issues on web and mobile.
    final linkRegExp = RegExp(
      r'''<link\s+rel=["']stylesheet["']\s+href=["'][^"']*doc_style\.css["']\s*/?>''',
    );
    final themeCss = colorScheme != null ? generateThemeCss(colorScheme) : '';
    final combinedCss = '<style>$cssContent</style>$themeCss';
    if (htmlContent.contains(linkRegExp)) {
      htmlContent = htmlContent.replaceFirst(linkRegExp, combinedCss);
    } else if (htmlContent.contains('</head>')) {
      htmlContent = htmlContent.replaceFirst('</head>', '$combinedCss</head>');
    } else {
      htmlContent = '<head>$combinedCss</head>$htmlContent';
    }

    if (isDark) {
      // Change mermaid theme to dark.
      htmlContent = htmlContent.replaceFirst(
        "theme: 'default'",
        "theme: 'dark'",
      );
      htmlContent = htmlContent.replaceFirst(
        'theme: "default"',
        'theme: "dark"',
      );

      if (htmlContent.contains("<html")) {
        htmlContent = htmlContent.replaceFirst(
          "<html",
          "<html class=\"dark-theme\"",
        );
      } else if (htmlContent.contains("<body")) {
        htmlContent = htmlContent.replaceFirst(
          "<body",
          "<body class=\"dark-theme\"",
        );
      }
    } else {
      // Change mermaid theme to default.
      htmlContent = htmlContent.replaceFirst(
        "theme: 'dark'",
        "theme: 'default'",
      );
      htmlContent = htmlContent.replaceFirst(
        'theme: "dark"',
        'theme: "default"',
      );

      if (htmlContent.contains("<html")) {
        htmlContent = htmlContent.replaceFirst(
          "<html",
          "<html class=\"light-theme\"",
        );
      } else if (htmlContent.contains("<body")) {
        htmlContent = htmlContent.replaceFirst(
          "<body",
          "<body class=\"light-theme\"",
        );
      }
    }
    // Intercept relative .html links so clicking cross-page help links
    // navigates inside HelpScreen on both Web and Android.
    const helpNavScript = '''
<script id="spacetime-help-nav">
document.addEventListener('click', function(e) {
  var a = e.target && e.target.closest ? e.target.closest('a[href]') : null;
  if (!a) return;
  var href = a.getAttribute('href');
  if (!href || /^(https?:|mailto:|#|\\/version5\\/)/i.test(href)) return;
  if (/\\.html(#.*)?\$/i.test(href)) {
    e.preventDefault();
    if (window.HelpNav && window.HelpNav.postMessage) {
      window.HelpNav.postMessage(href);
    } else if (window.parent && window.parent !== window) {
      window.parent.postMessage('spacetime-help-nav:' + href, '*');
    }
  }
});
</script>''';

    final fragmentScript = (fragment != null && fragment.isNotEmpty)
        ? '\n<script>window.addEventListener("load", function() {'
              ' var el = document.getElementById(${jsonEncode(fragment)});'
              ' if (el && el.scrollIntoView) el.scrollIntoView();'
              '});</script>'
        : '';

    final injectedScripts = '$helpNavScript$fragmentScript';
    if (htmlContent.contains('</body>')) {
      htmlContent = htmlContent.replaceFirst(
        '</body>',
        '$injectedScripts\n</body>',
      );
    } else {
      htmlContent = '$htmlContent\n$injectedScripts';
    }

    return htmlContent;
  }

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  late final WebViewController webViewController;
  double progress = 0;
  String _currentFilename = "about.html";
  bool _isMenuOpen = false;
  Brightness? _lastLoadedBrightness;
  Color? _lastLoadedSurface;
  Color? _lastLoadedPrimary;
  late final StreamSubscription<SettingsStatus> _settingsListener;
  void Function()? _removeWebMessageListener;

  @override
  void initState() {
    super.initState();
    _currentFilename = widget.initialPage;
    if (kIsWeb) {
      initWebviewPlatform();
    }
    webViewController = WebViewController();
    try {
      webViewController.setBackgroundColor(
        widget.settings.theme.themeData.colorScheme.surface,
      );
    } catch (e) {
      // Ignored if unsupported on the platform/test environment
    }
    if (!kIsWeb) {
      NavigationDelegate delegate;
      try {
        delegate = NavigationDelegate(
          onProgress: (int progress) {
            setState(() {
              this.progress = progress / 100.0;
            });
          },
          onPageFinished: (String url) {
            _applyTheme();
          },
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith("http")) {
              launchUrl(
                Uri.parse(request.url),
                mode: LaunchMode.externalApplication,
              );
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        );
      } catch (e) {
        delegate = NavigationDelegate(
          onProgress: (int progress) {
            setState(() {
              this.progress = progress / 100.0;
            });
          },
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith("http")) {
              launchUrl(
                Uri.parse(request.url),
                mode: LaunchMode.externalApplication,
              );
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        );
      }
      webViewController
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(delegate);
      try {
        webViewController.addJavaScriptChannel(
          'HelpNav',
          onMessageReceived: (JavaScriptMessage message) {
            _navigateToHelpTarget(message.message);
          },
        );
      } catch (e) {
        // Ignored if unsupported on the platform/test environment.
      }
    } else {
      progress = 1.0;
      _removeWebMessageListener = listenForHelpNavMessages(
        _navigateToHelpTarget,
      );
    }
    _settingsListener = widget.settings.statusStream().listen((status) {
      if (mounted) {
        setState(() {});
        _checkAndReloadTheme();
      }
    });
    LocaleController.currentLocale.addListener(_onLocaleChanged);
    loadHelpFile(_currentFilename);
  }

  @override
  void dispose() {
    _removeWebMessageListener?.call();
    _removeWebMessageListener = null;
    LocaleController.currentLocale.removeListener(_onLocaleChanged);
    _settingsListener.cancel();
    super.dispose();
  }

  void _navigateToHelpTarget(String rawTarget) {
    final parsed = HelpScreen.parseHelpTarget(rawTarget);
    if (parsed == null || !mounted) return;
    setState(() {
      _isMenuOpen = false;
      _currentFilename = parsed.filename;
    });
    loadHelpFile(parsed.filename, fragment: parsed.fragment);
  }

  void _onLocaleChanged() {
    if (mounted) {
      loadHelpFile(_currentFilename);
      setState(() {});
    }
  }

  Locale _resolveEffectiveLocale() {
    final active = LocaleController.currentLocale.value;
    if (active != null) return active;
    final systemLocale = WidgetsBinding.instance.platformDispatcher.locale;
    for (final supported in LocaleController.supportedLocales) {
      if (supported.languageCode == systemLocale.languageCode &&
          (systemLocale.countryCode == null ||
              supported.countryCode == null ||
              supported.countryCode == systemLocale.countryCode)) {
        return supported;
      }
    }
    for (final supported in LocaleController.supportedLocales) {
      if (supported.languageCode == systemLocale.languageCode) {
        return supported;
      }
    }
    return const Locale('en');
  }

  String _resolveLocalizedFilename(String filename) {
    final cleanBase = filename.replaceAll(
      RegExp(r'_[a-z]{2}(?:_[a-z]{2})?\.html$'),
      '.html',
    );
    final locale = _resolveEffectiveLocale();
    if (cleanBase.endsWith('.html') && !cleanBase.startsWith('dev/')) {
      final base = cleanBase.substring(0, cleanBase.length - 5);
      if (locale.countryCode != null && locale.countryCode!.isNotEmpty) {
        return '${base}_${locale.languageCode}_${locale.countryCode!.toLowerCase()}.html';
      }
      if (locale.languageCode != 'en') {
        return '${base}_${locale.languageCode}.html';
      }
    }
    return cleanBase;
  }

  void _applyTheme() {
    bool isDark = widget.settings.theme.scheme.brightness == Brightness.dark;
    String js = isDark
        ? "document.documentElement.classList.add('dark-theme'); document.documentElement.classList.remove('light-theme');"
        : "document.documentElement.classList.add('light-theme'); document.documentElement.classList.remove('dark-theme');";
    webViewController.runJavaScript(js).catchError((e) {
      Log.help.log("Error injecting theme JS: $e");
    });
  }

  void _checkAndReloadTheme() {
    final scheme = widget.settings.theme.scheme;
    if (_lastLoadedBrightness != scheme.brightness ||
        _lastLoadedSurface != scheme.surface ||
        _lastLoadedPrimary != scheme.primary) {
      try {
        webViewController.setBackgroundColor(scheme.surface);
      } catch (e) {
        // Ignored on platforms not supporting setBackgroundColor.
      }
      loadHelpFile(_currentFilename);
      _applyTheme();
    }
  }

  @override
  void didUpdateWidget(HelpScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialPage != oldWidget.initialPage) {
      _currentFilename = widget.initialPage;
      loadHelpFile(_currentFilename);
    }
  }

  void loadHelpFile(String filename, {String? fragment}) async {
    final scheme = widget.settings.theme.scheme;
    _lastLoadedBrightness = scheme.brightness;
    _lastLoadedSurface = scheme.surface;
    _lastLoadedPrimary = scheme.primary;
    final cleanBase = filename.replaceAll(
      RegExp(r'_[a-z]{2}(?:_[a-z]{2})?\.html$'),
      '.html',
    );
    _currentFilename = cleanBase;
    if (cleanBase == 'changes.html' &&
        widget.settings.shouldShowRecentChanges) {
      unawaited(widget.settings.markRecentChangesShown());
    }
    final localizedFilename = _resolveLocalizedFilename(cleanBase);
    try {
      String htmlContent;
      String cssContent;
      final versionTag =
          '${widget.settings.version}+${widget.settings.buildNumber}';
      if (kIsWeb) {
        var htmlUri = Uri.parse(
          'assets/assets/$localizedFilename?v=$versionTag',
        );
        final cssUri = Uri.parse(
          'assets/assets/css/doc_style.css?v=$versionTag',
        );

        var htmlResponse = await http.get(htmlUri);
        final cssResponse = await http.get(cssUri);

        String? tryDecode(http.Response response) {
          if (response.statusCode != 200) return null;
          final text = HelpScreen.decodeHttpResponse(response);
          return HelpScreen.isSpaFallback(text) ? null : text;
        }

        final localizedHtml = tryDecode(htmlResponse);
        if (localizedHtml != null) {
          htmlContent = localizedHtml;
        } else if (localizedFilename != cleanBase) {
          htmlUri = Uri.parse('assets/assets/$cleanBase?v=$versionTag');
          htmlResponse = await http.get(htmlUri);
          htmlContent =
              tryDecode(htmlResponse) ??
              await rootBundle.loadString('assets/$cleanBase');
        } else {
          htmlContent = await rootBundle.loadString('assets/$cleanBase');
        }

        cssContent =
            tryDecode(cssResponse) ??
            await rootBundle.loadString('assets/css/doc_style.css');
      } else {
        try {
          htmlContent = await rootBundle.loadString(
            'assets/$localizedFilename',
          );
        } catch (_) {
          htmlContent = await rootBundle.loadString('assets/$cleanBase');
        }
        cssContent = await rootBundle.loadString('assets/css/doc_style.css');
      }

      htmlContent = HelpScreen.prepareHtmlContent(
        htmlContent,
        cssContent: cssContent,
        isDark: _lastLoadedBrightness == Brightness.dark,
        versionTag: versionTag,
        colorScheme: widget.settings.theme.scheme,
        fragment: fragment,
      );
      await webViewController.loadHtmlString(htmlContent);
    } catch (e) {
      Log.help.log("Error loading help file: $e");
    }
  }

  AppBar appBar(BuildContext context, {required bool isWideScreen}) {
    final l10n = context.l10n;
    return AppBar(
      title: Row(
        children: [
          if (isWideScreen) ...[
            FilledButton(
              key: const ValueKey('help_top_ok_button'),
              onPressed: () => popOrHome(context),
              child: Text(l10n.ok),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Text(
              (!isWideScreen && _isMenuOpen) ? "Help Menu" : "Help & Docs",
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      leading: isWideScreen
          ? null
          : IconButton(
              icon: Icon(_isMenuOpen ? Icons.close : Icons.menu),
              tooltip: _isMenuOpen ? l10n.close : "Open Menu",
              onPressed: () {
                setState(() {
                  _isMenuOpen = !_isMenuOpen;
                });
              },
            ),
      automaticallyImplyLeading: false,
      actions: <Widget>[
        IconButton(
          icon: const Icon(Icons.settings),
          tooltip: l10n.settings,
          onPressed: () {
            context.push(SettingsScreen.routeName);
          },
        ),
        IconButton(
          icon: const Icon(Icons.close),
          tooltip: l10n.close,
          onPressed: () {
            popOrHome(context);
          },
        ),
      ],
    );
  }

  Widget buildNavigationList(BuildContext context, {required bool isSidebar}) {
    final l10n = context.l10n;
    List<Widget> items = [
      if (isSidebar) ...[
        const Padding(
          padding: EdgeInsets.only(left: 16, top: 24, bottom: 8),
          child: Text(
            "Spacetime Help",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        const Divider(),
      ] else ...[
        DrawerHeader(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Spacetime Help",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.helpDocumentationAndGuides,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
      Padding(
        padding: const EdgeInsets.only(left: 16, top: 16, bottom: 8),
        child: Text(
          l10n.helpUserGuides,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
      buildDrawerItem(
        context,
        l10n.aboutSpacetime,
        "about.html",
        Icons.info_outline,
        isSidebar: isSidebar,
      ),
      buildDrawerItem(
        context,
        l10n.helpRecentChanges,
        "changes.html",
        Icons.new_releases_outlined,
        isSidebar: isSidebar,
      ),
      buildDrawerItem(
        context,
        l10n.helpOverview,
        "overview.html",
        Icons.visibility_outlined,
        isSidebar: isSidebar,
      ),
      buildDrawerItem(
        context,
        l10n.helpControls,
        "controls.html",
        Icons.tune,
        isSidebar: isSidebar,
      ),
      buildDrawerItem(
        context,
        l10n.helpObjects,
        "objects.html",
        Icons.category_outlined,
        isSidebar: isSidebar,
      ),
      buildDrawerItem(
        context,
        l10n.helpTransformations,
        "transformations.html",
        Icons.transform,
        isSidebar: isSidebar,
      ),
      buildDrawerItem(
        context,
        l10n.helpFiles,
        "files.html",
        Icons.folder_open_outlined,
        isSidebar: isSidebar,
      ),
      buildDrawerItem(
        context,
        l10n.helpPrivacy,
        "privacy.html",
        Icons.privacy_tip_outlined,
        isSidebar: isSidebar,
      ),
      buildDrawerItem(
        context,
        l10n.helpTerms,
        "terms.html",
        Icons.gavel_outlined,
        isSidebar: isSidebar,
      ),
    ];
    if (Settings.kDebugEnabled && Settings.debugEnabled) {
      items.addAll([
        const Divider(),
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: Text(
            l10n.developerDocs,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        buildDrawerItem(
          context,
          l10n.helpReadme,
          "dev/README.html",
          Icons.description_outlined,
          isSidebar: isSidebar,
        ),
        buildDrawerItem(
          context,
          l10n.helpDeveloperGuide,
          "dev/GEMINI.html",
          Icons.code_outlined,
          isSidebar: isSidebar,
        ),
        buildDrawerItem(
          context,
          l10n.helpProjectPlan,
          "dev/plan.html",
          Icons.assignment_outlined,
          isSidebar: isSidebar,
        ),
        buildDrawerItem(
          context,
          "Tutorial Plan",
          "dev/tutorial_plan.html",
          Icons.assignment_outlined,
          isSidebar: isSidebar,
        ),
      ]);
    }
    return ListView(padding: EdgeInsets.zero, children: items);
  }

  Widget buildDrawerItem(
    BuildContext context,
    String title,
    String filename,
    IconData icon, {
    required bool isSidebar,
  }) {
    final isSelected = _currentFilename == filename;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Theme.of(context).colorScheme.primary : null,
        ),
      ),
      selected: isSelected,
      onTap: () {
        if (!isSidebar) {
          setState(() {
            _isMenuOpen = false;
          });
        }
        setState(() {
          _currentFilename = filename;
        });
        loadHelpFile(filename);
      },
    );
  }

  Widget webview(BuildContext c) {
    return WebViewWidget(controller: webViewController);
  }

  Widget _buildWebViewPane(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Builder(builder: (BuildContext c) => webview(context)),
              progress < 1.0
                  ? LinearProgressIndicator(value: progress)
                  : Container(),
            ],
          ),
        ),
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FilledButton(
                key: const ValueKey('help_ok_button'),
                onPressed: () => popOrHome(context),
                child: Text(l10n.ok),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isWideScreen = screenWidth > 750;
    return Scaffold(
      appBar: appBar(context, isWideScreen: isWideScreen),
      body: SafeArea(
        child: isWideScreen
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 280,
                    child: Material(
                      color: Theme.of(context).cardColor,
                      child: buildNavigationList(context, isSidebar: true),
                    ),
                  ),
                  const VerticalDivider(width: 1, thickness: 1),
                  Expanded(child: _buildWebViewPane(context)),
                ],
              )
            : (_isMenuOpen
                  ? Material(
                      color: Theme.of(context).cardColor,
                      child: buildNavigationList(context, isSidebar: false),
                    )
                  : _buildWebViewPane(context)),
      ),
    );
  }
}
