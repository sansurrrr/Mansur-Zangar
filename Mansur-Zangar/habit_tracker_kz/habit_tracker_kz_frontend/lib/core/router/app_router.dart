import 'package:flutter/material.dart';
import 'package:habit_tracker_kz/l10n/gen/app_localizations.dart';
import 'package:habit_tracker_kz/l10n/localization_extensions.dart';
import 'package:go_router/go_router.dart';
import 'package:habit_tracker_kz/core/shell/app_shell.dart';
import 'package:habit_tracker_kz/features/habits/presentation/home_screen.dart';
import 'package:habit_tracker_kz/features/stats/presentation/stats_screen.dart';
import 'package:habit_tracker_kz/features/settings/presentation/settings_screen.dart';
import 'package:habit_tracker_kz/features/settings/presentation/manage_habits_screen.dart';
import 'package:habit_tracker_kz/features/habits/presentation/add_hobby_screen.dart';
import 'package:habit_tracker_kz/features/habits/presentation/add_screen.dart';
import 'package:habit_tracker_kz/features/habits/presentation/habit_detail_screen.dart';
import 'package:habit_tracker_kz/features/habits/presentation/habit_edit_screen.dart';
import 'package:habit_tracker_kz/features/habits/presentation/schedule_screen.dart';
import 'package:habit_tracker_kz/features/habits/presentation/icon_select_screen.dart';
import 'package:habit_tracker_kz/features/auth/presentation/auth_wrapper.dart';

final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => CustomTransitionPage(
        transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
        child: const AuthWrapper(),
      ),
    ),
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          name: 'home',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: const HomeScreen(),
          ),
        ),
        GoRoute(
          path: '/stats',
          name: 'stats',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: const StatsScreen(),
          ),
        ),
        GoRoute(
          path: '/add',
          name: 'add',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: const AddScreen(),
          ),
        ),
        GoRoute(
          path: '/add/custom',
          name: 'add_custom',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: const AddHobbyScreen(),
          ),
        ),
        GoRoute(
          path: '/settings',
          name: 'settings',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: const SettingsScreen(),
          ),
        ),
        GoRoute(
          path: '/habit/:id',
          name: 'habit_detail',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: HabitDetailScreen(id: state.pathParameters['id']!),
          ),
        ),
        GoRoute(
          path: '/habit/:id/edit',
          name: 'habit_edit',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: HabitEditScreen(id: state.pathParameters['id']!),
          ),
        ),
        GoRoute(
          path: '/habit/:id/schedule',
          name: 'habit_schedule',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: ScheduleScreen(id: state.pathParameters['id']!),
          ),
        ),
        GoRoute(
          path: '/habit/:id/icon',
          name: 'habit_icon',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: IconSelectScreen(id: state.pathParameters['id']!),
          ),
        ),
        GoRoute(
          path: '/manage-habits',
          name: 'manage_habits',
          pageBuilder: (context, state) => CustomTransitionPage(
            transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: const ManageHabitsScreen(),
          ),
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Center(child: Text(l10n.routeNotFound)),
    );
  },
);
