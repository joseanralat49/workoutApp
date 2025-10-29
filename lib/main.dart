
import 'package:app_3/features/auth/data/repository/firebase_repo.dart';
import 'package:app_3/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:app_3/features/router/app_router.dart';
import 'package:app_3/features/themes/dark_mode.dart';
import 'package:app_3/features/workout/data/repository/firebase_workout_repo.dart';
import 'package:app_3/features/workout/presentation/cubits/workout_cubit.dart';
import 'package:app_3/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import 'features/themes/light_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  final firebaseauthRepo = FirebaseAuthRepo();
  final firebaseworkoutRepo = FirebaseWorkoutRepo();
   MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
      BlocProvider<AuthCubit>(
          create: (context) => AuthCubit(authRepo: firebaseauthRepo)..checkAuth() ),
        BlocProvider<WorkoutCubit>(
            create: (context) => WorkoutCubit(workoutRepo: firebaseworkoutRepo))
    ],
        child: Builder(
            builder: (context) {
              final authCubit = context.read<AuthCubit>();
              final router = AppRouter.create(authCubit);

              return Sizer(
                builder: (context,orientation, devicetype){
                return MaterialApp.router(
                  debugShowCheckedModeBanner: false,
                  theme: lightMode,
                  darkTheme: darkMode,
                  routerConfig: router,
                );}
              );
            }));
  }
}

