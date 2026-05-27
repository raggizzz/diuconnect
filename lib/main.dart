import 'dart:async';

import '/custom_code/actions/index.dart' as actions;
import '/backend/backend.dart';

import 'package:flutter/material.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'auth/firebase_auth/firebase_user_provider.dart';
import 'auth/firebase_auth/auth_util.dart';

import 'backend/firebase/firebase_config.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'flutter_flow/internationalization.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  usePathUrlStrategy();
  runApp(const MyApp());
}

Future<void> _runStartupActions() async {
  try {
    await actions
        .scheduleAutoNotification()
        .timeout(const Duration(seconds: 8));
  } catch (_) {
    // Ignore startup notification failures so the app can still open.
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  State<MyApp> createState() => MyAppState();

  static MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<MyAppState>()!;
}

class MyAppState extends State<MyApp> {
  Locale? _locale;

  ThemeMode _themeMode = ThemeMode.system;
  late Future<void> _bootstrapFuture;

  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;
  StreamSubscription<UsersRecord?>? _authUserSub;
  StreamSubscription<BaseAuthUser>? _userStreamSub;
  StreamSubscription<dynamic>? _jwtTokenSub;

  @override
  void initState() {
    super.initState();

    _appStateNotifier = AppStateNotifier.instance;
    _router = createRouter(_appStateNotifier);
    _bootstrapFuture = _bootstrapApp();
    Future.delayed(
      const Duration(milliseconds: 3000),
      () => _appStateNotifier.stopShowingSplashImage(),
    );
  }

  Future<void> _bootstrapApp() async {
    // Read onboarding flag before Firebase to avoid routing race condition.
    await initOnboardingFlag();
    await initFirebase();
    _authUserSub ??= authenticatedUserStream.listen((_) {});
    _userStreamSub ??= dIUConectaFirebaseUserStream().listen((user) {
      _appStateNotifier.update(user);
    });
    _jwtTokenSub ??= jwtTokenStream.listen((_) {});
    await _runStartupActions();
  }

  @override
  void dispose() {
    _authUserSub?.cancel();
    _userStreamSub?.cancel();
    _jwtTokenSub?.cancel();

    super.dispose();
  }

  void setLocale(String language) {
    safeSetState(() => _locale = createLocale(language));
  }

  void setThemeMode(ThemeMode mode) => safeSetState(() {
        _themeMode = mode;
      });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _bootstrapFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return _buildBootApp(
            child: const _StartupGate(
              title: 'Abrindo o DIU ConecTa',
              description:
                  'Estamos preparando sua experiência, calendário e conteúdos para você.',
              loading: true,
            ),
          );
        }

        if (snapshot.hasError) {
          return _buildBootApp(
            child: _StartupGate(
              title: 'Não foi possível iniciar o app',
              description:
                  'A inicialização falhou antes de abrir a home. Toque abaixo para tentar novamente.',
              loading: false,
              buttonLabel: 'Tentar novamente',
              onPressed: () {
                safeSetState(() => _bootstrapFuture = _bootstrapApp());
              },
            ),
          );
        }

        return MaterialApp.router(
          title: 'DIU ConecTa',
          localizationsDelegates: const [
            FFLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            FallbackMaterialLocalizationDelegate(),
            FallbackCupertinoLocalizationDelegate(),
          ],
          locale: _locale,
          supportedLocales: const [
            Locale('pt'),
            Locale('es'),
          ],
          theme: ThemeData(
            brightness: Brightness.light,
            useMaterial3: false,
          ),
          themeMode: _themeMode,
          routerConfig: _router,
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: mediaQuery.textScaler.clamp(
                  minScaleFactor: 1.0,
                  maxScaleFactor: 1.0,
                ),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }

  MaterialApp _buildBootApp({required Widget child}) {
    return MaterialApp(
      title: 'DIU ConecTa',
      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: false,
      ),
      themeMode: _themeMode,
      home: Builder(
        builder: (context) {
          final mediaQuery = MediaQuery.of(context);
          return MediaQuery(
            data: mediaQuery.copyWith(
              textScaler: mediaQuery.textScaler.clamp(
                minScaleFactor: 1.0,
                maxScaleFactor: 1.0,
              ),
            ),
            child: child,
          );
        },
      ),
    );
  }
}

class _StartupGate extends StatelessWidget {
  const _StartupGate({
    required this.title,
    required this.description,
    required this.loading,
    this.buttonLabel,
    this.onPressed,
  });

  final String title;
  final String description;
  final bool loading;
  final String? buttonLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FB),
      body: Stack(
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFDFBFF),
                  Color(0xFFF5EEFB),
                  Color(0xFFFBEAF3),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520.0),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(32.0),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x140E0A1F),
                          blurRadius: 28.0,
                          offset: Offset(0.0, 18.0),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 54.0,
                          height: 54.0,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFF93B0),
                                Color(0xFFFF6F93),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: loading
                              ? const Padding(
                                  padding: EdgeInsets.all(13.0),
                                  child: CircularProgressIndicator(
                                    strokeWidth: 3.0,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : const Icon(
                                  Icons.error_outline_rounded,
                                  color: Colors.white,
                                  size: 30.0,
                                ),
                        ),
                        const SizedBox(height: 18.0),
                        Text(
                          title,
                          style: const TextStyle(
                            color: Color(0xFF241A33),
                            fontSize: 28.0,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.8,
                          ),
                        ),
                        const SizedBox(height: 10.0),
                        Text(
                          description,
                          style: const TextStyle(
                            color: Color(0xFF6F6782),
                            fontSize: 15.0,
                            fontWeight: FontWeight.w600,
                            height: 1.55,
                          ),
                        ),
                        if (!loading &&
                            buttonLabel != null &&
                            onPressed != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 22.0),
                            child: SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: onPressed,
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFFFF6F93),
                                  minimumSize: const Size.fromHeight(54.0),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18.0),
                                  ),
                                ),
                                child: Text(
                                  buttonLabel!,
                                  style: const TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

