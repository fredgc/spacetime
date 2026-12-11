import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'package:spacetime/help.dart';
import 'package:spacetime/scene.dart';
import 'package:spacetime/settings.dart';
import 'package:spacetime/widget.dart';

import 'app_tester.dart';

void main() {
  group('Version comparison and Recent Changes trigger logic', () {
    test('parseVersion parses semver with optional build metadata', () {
      expect(Settings.parseVersion('6.3.0'), [6, 3, 0]);
      expect(Settings.parseVersion('6.3.0+6'), [6, 3, 0]);
      expect(Settings.parseVersion('6.3'), [6, 3, 0]);
      expect(Settings.parseVersion('mock version'), isNull);
      expect(Settings.parseVersion(''), isNull);
      expect(Settings.parseVersion(null), isNull);
    });

    test('compareVersions compares semantic versions accurately', () {
      expect(Settings.compareVersions('6.2.14', '6.3.0'), lessThan(0));
      expect(Settings.compareVersions('6.3.0', '6.3.0'), 0);
      expect(Settings.compareVersions('6.3.0+6', '6.3.0+1'), 0);
      expect(Settings.compareVersions('6.3.1', '6.3.0'), greaterThan(0));
      expect(Settings.compareVersions('7.0.0', '6.9.9'), greaterThan(0));
      expect(Settings.compareVersions('mock version', '6.3.0'), isNull);
    });

    test('computeShouldShowRecentChanges handles upgrades and bugfixes', () {
      // First launch (no saved version) on important release -> show.
      expect(
        Settings.computeShouldShowRecentChanges(
          previousVersion: null,
          currentVersion: '6.3.0',
          importantVersion: '6.3.0',
        ),
        isTrue,
      );

      // Upgrading from older version across important release -> show.
      expect(
        Settings.computeShouldShowRecentChanges(
          previousVersion: '6.2.14',
          currentVersion: '6.3.0',
          importantVersion: '6.3.0',
        ),
        isTrue,
      );

      // Second launch on same version -> do not show.
      expect(
        Settings.computeShouldShowRecentChanges(
          previousVersion: '6.3.0',
          currentVersion: '6.3.0',
          importantVersion: '6.3.0',
        ),
        isFalse,
      );

      // Bugfix release (6.3.1) after already seeing 6.3.0 -> do not show.
      expect(
        Settings.computeShouldShowRecentChanges(
          previousVersion: '6.3.0',
          currentVersion: '6.3.1',
          importantVersion: '6.3.0',
        ),
        isFalse,
      );

      // User skipped 6.3.0 and upgraded from 6.2.14 -> 6.3.1 -> show.
      expect(
        Settings.computeShouldShowRecentChanges(
          previousVersion: '6.2.14',
          currentVersion: '6.3.1',
          importantVersion: '6.3.0',
        ),
        isTrue,
      );

      // Current version below important threshold -> do not show.
      expect(
        Settings.computeShouldShowRecentChanges(
          previousVersion: '6.2.0',
          currentVersion: '6.2.14',
          importantVersion: '6.3.0',
        ),
        isFalse,
      );

      // Unparseable mock version -> do not show.
      expect(
        Settings.computeShouldShowRecentChanges(
          previousVersion: null,
          currentVersion: 'mock version',
          importantVersion: '6.3.0',
        ),
        isFalse,
      );
    });
  });

  group('In-app help cross-page link handling', () {
    test('parseHelpTarget parses relative html links and fragments', () {
      final simple = HelpScreen.parseHelpTarget('files.html');
      expect(simple, isNotNull);
      expect(simple!.filename, 'files.html');
      expect(simple.fragment, isNull);

      final withFrag = HelpScreen.parseHelpTarget(
        './files.html#google-drive-setup',
      );
      expect(withFrag, isNotNull);
      expect(withFrag!.filename, 'files.html');
      expect(withFrag.fragment, 'google-drive-setup');

      final devPage = HelpScreen.parseHelpTarget('dev/README.html');
      expect(devPage, isNotNull);
      expect(devPage!.filename, 'dev/README.html');

      expect(
        HelpScreen.parseHelpTarget('https://spacetime.gchouse.org/files.html'),
        isNull,
      );
      expect(HelpScreen.parseHelpTarget('../secret.html'), isNull);
      expect(HelpScreen.parseHelpTarget('#local-anchor'), isNull);
      expect(HelpScreen.parseHelpTarget('mailto:test@example.com'), isNull);
    });

    test(
      'prepareHtmlContent injects help-nav click handler and fragment scroll',
      () {
        final html = HelpScreen.prepareHtmlContent(
          '<html><body><a href="files.html#google-drive-setup">Files</a></body></html>',
          cssContent: '',
          isDark: false,
          fragment: 'google-drive-setup',
        );
        expect(html, contains('id="spacetime-help-nav"'));
        expect(html, contains('spacetime-help-nav:'));
        expect(html, contains('window.HelpNav'));
        expect(html, contains('getElementById("google-drive-setup")'));
      },
    );
  });

  group('Recent Changes UI and persistence', () {
    testWidgets('auto-opens /changes on upgrade and persists version', (
      tester,
    ) async {
      final app = AppTester(tester);
      // Override mock PackageInfo to a real version >= latestImportantChangesVersion
      // and seed an older stored version in SharedPreferences.
      PackageInfo.setMockInitialValues(
        appName: 'Spacetime',
        packageName: 'spacetime.gchouse.org',
        version: Settings.latestImportantChangesVersion,
        buildNumber: '6',
        buildSignature: 'signature',
      );
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.withData({
            Settings.lastSeenVersionKey: '6.2.14',
          });

      await app.setup();
      await app.initialize();
      await app.finishFile('reload', 'initial');
      await tester.pumpAndSettle();

      // Recent Changes HelpScreen should have opened automatically.
      expect(find.byType(HelpScreen), findsOneWidget);
      final helpWidget = tester.widget<HelpScreen>(find.byType(HelpScreen));
      expect(helpWidget.initialPage, 'changes.html');
      expect(app.settings.shouldShowRecentChanges, isFalse);

      // Both bottom and top-left OK buttons are shown on wide screen.
      expect(find.byKey(const ValueKey('help_ok_button')), findsOneWidget);
      expect(find.byKey(const ValueKey('help_top_ok_button')), findsOneWidget);

      // Tapping the bottom OK button returns to the editor.
      await tester.tap(find.byKey(const ValueKey('help_ok_button')));
      await tester.pumpAndSettle();
      expect(find.byType(HelpScreen), findsNothing);
      expect(find.byType(AppWidget), findsOneWidget);

      // Stored version in SharedPreferences is updated to current version.
      final prefs = await SharedPreferencesWithCache.create(
        cacheOptions: const SharedPreferencesWithCacheOptions(),
      );
      expect(
        prefs.getString(Settings.lastSeenVersionKey),
        Settings.latestImportantChangesVersion,
      );

      await app.teardown();
    });

    testWidgets('does not auto-open /changes when version already seen', (
      tester,
    ) async {
      final app = AppTester(tester);
      PackageInfo.setMockInitialValues(
        appName: 'Spacetime',
        packageName: 'spacetime.gchouse.org',
        version: Settings.latestImportantChangesVersion,
        buildNumber: '6',
        buildSignature: 'signature',
      );
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.withData({
            Settings.lastSeenVersionKey: Settings.latestImportantChangesVersion,
          });

      await app.setup();
      await app.initialize();
      await app.loadAndFindScene('initial', SceneData());

      expect(find.byType(HelpScreen), findsNothing);
      expect(find.byType(AppWidget), findsOneWidget);

      await app.teardown();
    });

    testWidgets('navigating to /changes opens HelpScreen on changes.html', (
      tester,
    ) async {
      final app = AppTester(tester, url: '/changes');
      await app.setup();
      await tester.pumpAndSettle();

      expect(find.byType(HelpScreen), findsOneWidget);
      final helpWidget = tester.widget<HelpScreen>(find.byType(HelpScreen));
      expect(helpWidget.initialPage, 'changes.html');
      expect(find.text('Recent Changes'), findsOneWidget);

      await app.teardown();
    });

    testWidgets(
      'debug setting lets user save an old version so reload triggers recent changes',
      (tester) async {
        final app = AppTester(tester, url: '/settings');
        PackageInfo.setMockInitialValues(
          appName: 'Spacetime',
          packageName: 'spacetime.gchouse.org',
          version: Settings.latestImportantChangesVersion,
          buildNumber: '6',
          buildSignature: 'signature',
        );
        SharedPreferencesAsyncPlatform
            .instance = InMemorySharedPreferencesAsync.withData({
          Settings.lastSeenVersionKey: Settings.latestImportantChangesVersion,
        });

        await app.setup();
        await app.finish('settings');
        await tester.pumpAndSettle();

        // Hidden until debug mode is enabled.
        expect(
          find.byKey(const ValueKey('saved_app_version_field')),
          findsNothing,
        );

        // Enable debug mode.
        Settings.enableDebug.value = true;
        app.settings.notify();
        await tester.pumpAndSettle();

        final fieldFinder = find.byKey(
          const ValueKey('saved_app_version_field'),
        );
        final saveButtonFinder = find.byKey(
          const ValueKey('save_app_version_button'),
        );
        expect(fieldFinder, findsOneWidget);
        expect(saveButtonFinder, findsOneWidget);

        // Enter an older version (< 6.3.3) and tap the inline Save button.
        await tester.enterText(fieldFinder, '6.3.2');
        await tester.pumpAndSettle();
        await tester.tap(saveButtonFinder);
        await tester.pumpAndSettle();

        // Verify persisted value is the old version, not overwritten by current.
        final prefs = await SharedPreferencesWithCache.create(
          cacheOptions: const SharedPreferencesWithCacheOptions(),
        );
        expect(prefs.getString(Settings.lastSeenVersionKey), '6.3.2');
        expect(app.settings.lastSeenVersion, '6.3.2');

        // Simulate app reload with a fresh Settings instance reading the same prefs.
        final reloaded = Settings();
        final loadFuture = reloaded.load();
        await app.finish('settings');
        await loadFuture;
        expect(Settings.latestImportantChangesVersion, '6.3.3');
        expect(reloaded.shouldShowRecentChanges, isTrue);

        // Reset static debug flag.
        Settings.enableDebug.value = false;
        await app.teardown();
      },
    );
  });
}
