import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/authentication/presentation/login_screen.dart';
import '../../features/authentication/presentation/register_screen.dart';
import '../../features/canteen/presentation/canteen_screens.dart';
import '../../features/events/presentation/events_screens.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/leadership/presentation/leadership_screens.dart';
import '../../features/lives/presentation/lives_screen.dart';
import '../../features/notices/presentation/notices_screens.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/offerings/presentation/offerings_screens.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/prayers/presentation/prayers_screens.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/repertoire/presentation/repertoire_screens.dart';
import '../../features/schedules/presentation/schedules_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/teams/presentation/teams_screen.dart';
import '../../features/visitors/presentation/visitors_screen.dart';
import '../../shared/models/enums.dart';
import '../../shared/providers/app_providers.dart';
import '../theme/app_colors.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(path: '/', redirect: (_, __) => '/splash'),
      GoRoute(path: '/splash', builder: (_, __) => const SplashScreen()),
      GoRoute(
          path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, __) => const RegisterScreen()),
      GoRoute(
        name: 'latest-live',
        path: '/lives/latest',
        builder: (_, __) => const LiveDetailScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
          GoRoute(path: '/lives', builder: (_, __) => const LivesScreen()),
          GoRoute(path: '/notices', builder: (_, __) => const NoticesScreen()),
          GoRoute(
              path: '/notices/:id',
              builder: (_, state) =>
                  NoticeDetailScreen(id: state.pathParameters['id']!)),
          GoRoute(path: '/events', builder: (_, __) => const EventsScreen()),
          GoRoute(
              path: '/events/:id',
              builder: (_, state) =>
                  EventDetailScreen(id: state.pathParameters['id']!)),
          GoRoute(path: '/canteen', builder: (_, __) => const CanteenScreen()),
          GoRoute(
              path: '/canteen/cart', builder: (_, __) => const CartScreen()),
          GoRoute(
              path: '/canteen/checkout',
              builder: (_, __) => const CheckoutScreen()),
          GoRoute(
              path: '/canteen/confirmed',
              builder: (_, __) => const OrderConfirmedScreen()),
          GoRoute(
              path: '/offerings', builder: (_, __) => const OfferingsScreen()),
          GoRoute(
              path: '/offerings/new',
              builder: (_, __) => const OfferingNewScreen()),
          GoRoute(
              path: '/offerings/payment',
              builder: (_, __) => const OfferingPaymentScreen()),
          GoRoute(
              path: '/offerings/receipt',
              builder: (_, __) => const OfferingReceiptScreen()),
          GoRoute(path: '/prayers', builder: (_, __) => const PrayersScreen()),
          GoRoute(
              path: '/prayers/new',
              builder: (_, __) => const NewPrayerScreen()),
          GoRoute(
              path: '/schedules', builder: (_, __) => const SchedulesScreen()),
          GoRoute(
              path: '/repertoire',
              builder: (_, __) => const RepertoireScreen()),
          GoRoute(
              path: '/repertoire/:id',
              builder: (_, state) =>
                  SongDetailScreen(id: state.pathParameters['id']!)),
          GoRoute(path: '/teams', builder: (_, __) => const TeamsScreen()),
          GoRoute(
              path: '/visitors', builder: (_, __) => const VisitorsScreen()),
          GoRoute(
              path: '/notifications',
              builder: (_, __) => const NotificationsScreen()),
          GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
          GoRoute(
              path: '/leadership',
              builder: (_, __) => const LeadershipScreen()),
          GoRoute(
              path: '/leadership/finance',
              builder: (_, __) => const FinanceDashboardScreen()),
        ],
      ),
    ],
  );
});

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  bool _navVisible = true;
  Timer? _showTimer;

  @override
  void dispose() {
    _showTimer?.cancel();
    super.dispose();
  }

  void _setNavVisible(bool visible) {
    if (_navVisible == visible) return;
    setState(() => _navVisible = visible);
  }

  void _showAfterIdle() {
    _showTimer?.cancel();
    _showTimer = Timer(const Duration(milliseconds: 260), () {
      if (mounted) _setNavVisible(true);
    });
  }

  bool _handleScroll(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;
    if (notification is UserScrollNotification) {
      if (notification.direction == ScrollDirection.reverse) {
        _showTimer?.cancel();
        _setNavVisible(false);
      } else if (notification.direction == ScrollDirection.forward) {
        _showTimer?.cancel();
        _setNavVisible(true);
      } else if (notification.direction == ScrollDirection.idle) {
        _showAfterIdle();
      }
      return false;
    }

    if (notification is ScrollEndNotification) {
      _showAfterIdle();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final userRole = ref.watch(currentUserProvider.select((user) => user.role));
    final tabs = _tabsForRole(userRole);
    final location = GoRouterState.of(context).uri.path;
    final index = tabs.indexWhere((tab) => location.startsWith(tab.path));
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: NotificationListener<ScrollNotification>(
        onNotification: _handleScroll,
        child: Stack(
          children: [
            Positioned.fill(child: widget.child),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                top: false,
                child: IgnorePointer(
                  ignoring: !_navVisible,
                  child: AnimatedSlide(
                    offset: _navVisible ? Offset.zero : const Offset(0, 1.35),
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    child: AnimatedOpacity(
                      opacity: _navVisible ? 1 : 0,
                      duration: const Duration(milliseconds: 160),
                      curve: Curves.easeOutCubic,
                      child: Center(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color:
                                context.palette.surface.withValues(alpha: 0.88),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: context.palette.border
                                  .withValues(alpha: 0.64),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    context.palette.ink.withValues(alpha: 0.16),
                                blurRadius: 22,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 7,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (var tabIndex = 0;
                                    tabIndex < tabs.length;
                                    tabIndex++)
                                  _FloatingNavButton(
                                    tab: tabs[tabIndex],
                                    selected: index == tabIndex,
                                    onTap: () =>
                                        context.go(tabs[tabIndex].path),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FloatingNavButton extends StatelessWidget {
  const _FloatingNavButton({
    required this.tab,
    required this.selected,
    required this.onTap,
  });

  final _TabItem tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Tooltip(
      message: tab.label,
      child: InkResponse(
        onTap: onTap,
        radius: 30,
        containedInkWell: false,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            width: selected ? 48 : 42,
            height: 38,
            decoration: BoxDecoration(
              color: selected
                  ? colors.gold.withValues(alpha: isDark ? 0.28 : 0.18)
                  : Colors.transparent,
              border: selected
                  ? Border.all(
                      color: colors.gold.withValues(alpha: 0.36),
                    )
                  : null,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Icon(
              tab.icon,
              size: selected ? 24 : 22,
              color: selected
                  ? (isDark ? colors.goldLight : colors.goldDark)
                  : colors.textSecondary
                      .withValues(alpha: isDark ? 0.82 : 0.68),
            ),
          ),
        ),
      ),
    );
  }
}

List<_TabItem> _tabsForRole(UserRole role) {
  if (role == UserRole.musician) {
    return const [
      _TabItem('Início', Icons.home_outlined, '/home'),
      _TabItem('Escalas', Icons.event_available, '/schedules'),
      _TabItem('Repertório', Icons.library_music_outlined, '/repertoire'),
      _TabItem('Equipes', Icons.groups_outlined, '/teams'),
    ];
  }
  if (role == UserRole.pastor) {
    return const [
      _TabItem('Visão Geral', Icons.dashboard_outlined, '/leadership'),
      _TabItem('Pessoas', Icons.groups_outlined, '/visitors'),
      _TabItem('Eventos', Icons.event_outlined, '/events'),
      _TabItem('Ofertas', Icons.volunteer_activism, '/offerings'),
    ];
  }
  return const [
    _TabItem('Início', Icons.home_outlined, '/home'),
    _TabItem('Lives', Icons.play_circle_outline_rounded, '/lives'),
    _TabItem('Comunidade', Icons.groups_outlined, '/prayers'),
    _TabItem('Ofertas', Icons.volunteer_activism, '/offerings'),
  ];
}

class _TabItem {
  const _TabItem(this.label, this.icon, this.path);

  final String label;
  final IconData icon;
  final String path;
}
