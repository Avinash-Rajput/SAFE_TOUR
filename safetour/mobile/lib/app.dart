import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'core/storage/hive_service.dart';

// ── Route Placeholders (will be replaced in Phase 1) ──────────────────────────
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(
    body: Center(child: CircularProgressIndicator()),
  );
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Text('Login — P1-001', style: Theme.of(context).textTheme.headlineMedium),
    ),
  );
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Text('Onboarding — P1-003', style: Theme.of(context).textTheme.headlineMedium),
    ),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Text('Home — P2+', style: Theme.of(context).textTheme.headlineMedium),
    ),
  );
}

class SosActiveScreen extends StatelessWidget {
  const SosActiveScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Text('SOS Active — P5', style: Theme.of(context).textTheme.headlineMedium),
    ),
  );
}

class LiveShareScreen extends StatelessWidget {
  const LiveShareScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Text('Live Share — P6', style: Theme.of(context).textTheme.headlineMedium),
    ),
  );
}

// ── Router ────────────────────────────────────────────────────────────────────
final GoRouter _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash',      builder: (_, __) => const SplashScreen()),
    GoRoute(path: '/login',       builder: (_, __) => const LoginScreen()),
    GoRoute(path: '/onboarding',  builder: (_, __) => const OnboardingScreen()),
    GoRoute(path: '/home',        builder: (_, __) => const HomeScreen()),
    GoRoute(path: '/sos-active',  builder: (_, __) => const SosActiveScreen()),
    GoRoute(path: '/live-share',  builder: (_, __) => const LiveShareScreen()),
  ],
);

// ── Root App Widget ───────────────────────────────────────────────────────────
class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'SafeTour',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: _router,
    );
  }
}
