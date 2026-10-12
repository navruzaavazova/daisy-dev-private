import 'package:account/account.dart';
import 'package:account/localization/generated/localization.dart' as account_l10n;
import 'package:bloc_test/bloc_test.dart';
import 'package:common_base/common_base.dart' hide L10n;
import 'package:common_base/localization/generated/localization.dart' as common_l10n;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:subscription/localization/generated/localization.dart' as sub_l10n;
import 'package:subscription/revenue_cat/revenue_cat.dart';

class _MockProfileBloc extends MockBloc<GetProfileInfoEvent, GetProfileInfoState> implements GetProfileInfoBloc {}

class _MockRevenueCatBloc extends MockBloc<RevenueCatEvent, RevenueCatState> implements RevenueCatBloc {}

class _MockRouter extends Mock implements AccountOptionsRouter {}

class _FakeContext extends Fake implements BuildContext {}

const _label = 'Geofence demo';

const Size _designSize = Size(375, 812);

void main() {
  late _MockProfileBloc profileBloc;
  late _MockRevenueCatBloc revenueCatBloc;
  late _MockRouter router;

  setUpAll(() {
    registerFallbackValue(_FakeContext());
  });

  setUp(() {
    // Default test surface is 800x600: `.w`/`.h` would be skewed and AccountButton overflows.
    final view = TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.views.first;
    view.devicePixelRatio = 1;
    view.physicalSize = _designSize;

    profileBloc = _MockProfileBloc();
    revenueCatBloc = _MockRevenueCatBloc();
    router = _MockRouter();
    when(() => profileBloc.state).thenReturn(GetProfileInfoState());
    when(() => revenueCatBloc.state).thenReturn(const RevenueCatState());
  });

  tearDown(() {
    final view = TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.views.first;
    view.resetPhysicalSize();
    view.resetDevicePixelRatio();
  });

  Future<void> pumpScreen(WidgetTester tester, AccountOptionsScreen screen) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: _designSize,
        builder: (context, _) => MaterialApp(
          theme: ThemeData(extensions: [greenThemeExtension]),
          localizationsDelegates: const [
            ...account_l10n.L10n.localizationsDelegates,
            ...sub_l10n.L10n.localizationsDelegates,
            ...common_l10n.L10n.localizationsDelegates,
          ],
          supportedLocales: account_l10n.L10n.supportedLocales,
          home: MultiBlocProvider(
            providers: [
              BlocProvider<GetProfileInfoBloc>.value(value: profileBloc),
              BlocProvider<RevenueCatBloc>.value(value: revenueCatBloc),
            ],
            child: screen,
          ),
        ),
      ),
    );
    await tester.pump();
  }

  /// The test font draws every glyph as a 1em square, so AccountButton's non-flexible text column
  /// overflows for titles that fit on a device. Only RenderFlex overflow is ignored; FlutterError.onError
  /// must be restored inside the test body, before flutter_test verifies it.
  Future<void> ignoringTestFontOverflow(Future<void> Function() body) async {
    final original = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('A RenderFlex overflowed')) return;
      original?.call(details);
    };
    try {
      await body();
    } finally {
      FlutterError.onError = original;
    }
  }

  testWidgets('hidden when showGeofenceDemo is false', (tester) async {
    await pumpScreen(tester, AccountOptionsScreen(router: router, showGeofenceDemo: false));

    expect(find.text(_label), findsNothing);
  });

  testWidgets('shown when showGeofenceDemo is true; tap opens the demo', (tester) async {
    await ignoringTestFontOverflow(
      () => pumpScreen(tester, AccountOptionsScreen(router: router, showGeofenceDemo: true)),
    );

    expect(find.text(_label), findsOneWidget);
    await tester.scrollUntilVisible(find.text(_label), 100, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text(_label));
    await tester.pump();

    verify(() => router.navigateToGeofenceDemo(any())).called(1);
  });

  testWidgets('by default follows FeatureFlags.geofenceDemo (${FeatureFlags.geofenceDemo})', (tester) async {
    await ignoringTestFontOverflow(() => pumpScreen(tester, AccountOptionsScreen(router: router)));

    expect(find.text(_label), FeatureFlags.geofenceDemo ? findsOneWidget : findsNothing);
  });
}
