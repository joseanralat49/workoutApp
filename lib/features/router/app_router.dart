import 'package:app_3/features/workout/domain/model/workout.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../auth/presentation/cubits/auth_cubit.dart';
import '../auth/presentation/cubits/auth_state.dart';
import '../auth/presentation/pages/login_0r_register.dart';
import '../workout/presentation/pages/add_workout_page.dart';
import '../workout/presentation/pages/edit_workout_page.dart';
import '../workout/presentation/pages/workout_details_page.dart';
import '../home/home_page.dart';
import 'go_router_refresh.dart';

class AppRouter {
  static GoRouter create(AuthCubit authCubit) {
    final refresh = GoRouterRefresh(authCubit.stream);

    return GoRouter(
      initialLocation: '/',
      refreshListenable: refresh,
      redirect: (context, state) {
        final isLoggedIn = authCubit.state is Authenticated;
        final atAuth = state.matchedLocation == '/auth';

        if (!isLoggedIn && !atAuth) return '/auth';
        if (isLoggedIn && atAuth) return '/';
        return null;
      },
      errorBuilder: (context, state) =>
          Scaffold(body: Center(child: Text('Error: ${state.error}'))),
      routes: [
        GoRoute(
          path: '/auth',
          name: 'auth',
          builder: (context, state) => const Login0rRegister(),
        ),
        GoRoute(
          path: '/',
          name: 'home',
          builder: (context, state) => const HomePage(),
          routes: [
            GoRoute(
              path: 'add',
              name: 'addWorkout',
              builder: (context, state) => const AddWorkoutPage(),
            ),
            GoRoute(
              path: 'workout/:id/details',
              name: 'workoutDetails',
              builder: (context, state) {
                final workoutId = state.pathParameters['id']!;
                final workout = state.extra as Workout;
                return WorkoutDetailsPage(workoutId: workoutId, workout: workout);
              },
            ),
            GoRoute(
              path: 'workout/:id/edit',
              name: 'editWorkout',
              builder: (context, state) {
                final workoutId = state.pathParameters['id']!;
                final workout = state.extra as Workout;
                return EditWorkoutPage(workoutId: workoutId, workout: workout);
              },
            ),
          ],
        ),
      ],
    );
  }
}
