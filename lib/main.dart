import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/login_screen.dart';
import 'screens/main_shell.dart';
import 'onboarding_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const StudyFlowApp());
}

class StudyFlowApp extends StatefulWidget {
  const StudyFlowApp({super.key});

  @override
  State<StudyFlowApp> createState() => _StudyFlowAppState();
}

class _StudyFlowAppState extends State<StudyFlowApp> {
  bool _loading = true;
  bool _loggedIn = false;
  bool _seenOnboarding = false;

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _loggedIn = prefs.getBool('is_logged_in') ?? false;
      _seenOnboarding = prefs.getBool('seen_onboarding') ?? false;
      _loading = false;
    });
  }

  Future<void> _onLoginChanged(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', value);

    setState(() {
      _loggedIn = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudyFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: _loading
          ? const SplashLoading()
          : !_seenOnboarding
              ? OnboardingScreen(
                  onFinish: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool('seen_onboarding', true);

                    setState(() {
                      _seenOnboarding = true;
                    });
                  },
                )
              : _loggedIn
                  ? MainShell(
                      onLogout: () => _onLoginChanged(false),
                    )
                  : LoginScreen(
                      onLoggedIn: () => _onLoginChanged(true),
                      onBack: () {
                        setState(() {
                          _seenOnboarding = false;
                        });
                      },
                    ),
    );
  }
}

class SplashLoading extends StatelessWidget {
  const SplashLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
