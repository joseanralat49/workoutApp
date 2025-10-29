import 'package:app_3/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:app_3/features/auth/presentation/widgets/loading.dart';
import 'package:app_3/features/workout/presentation/components/show_delete_dialog.dart';
import 'package:app_3/features/workout/presentation/components/workout_widget.dart';
import 'package:app_3/features/workout/presentation/cubits/workout_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../workout/presentation/cubits/workout_cubit.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    final authCubit = context.read<AuthCubit>();
    final workoutCubit = context.read<WorkoutCubit>();
    if (authCubit.currentUser != null) {
      workoutCubit.loadWorkouts(authCubit.currentUser!.uid);
    }
  }

  @override
    Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    final workoutCubit = context.read<WorkoutCubit>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Icon(Icons.fitness_center,
          color: Theme.of(context).colorScheme.primary,),
        title: Center(child: Text(
          'Workouts', style: TextStyle(fontWeight: FontWeight.bold),),),
        actions: [
          IconButton(
            onPressed: () {
              authCubit.logout();
            },
            icon: Icon(Icons.logout,
            ),)
        ],
      ),
      body: BlocConsumer<WorkoutCubit,WorkoutState>(
          builder: (context, state) {
            if (state is WorkoutLoading) {
              return const LoadingScreen();
            } else if (state is WorkoutLoaded) {
              if (state.workouts.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.fitness_center,
                      size: 80,),
                      SizedBox(height: 20,),
                      Text('No workouts yet',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25
                        ),),
                      SizedBox(height: 7,),
                      Text('Tap the + button to add your first workout!'),
                      SizedBox(height: 50,),
                    ],
                  ),
                );
              }
              return ListView.builder(
                padding: EdgeInsets.all(2),
                  itemCount: state.workouts.length,
                  itemBuilder: (context, index) {
                    final workout = state.workouts[index];
                    final workoutId = workout.id;
                    return WorkoutWidget(
                        onTap: () {
                          context.pushNamed('workoutDetails',
                            pathParameters: {'id': workoutId},
                            extra: workout
                          );
                        },
                        onDelete: () => showDeleteDialog(context, workout),
                        workout: workout);
                  }
              );
            } else if(state is WorkoutError){
              return Center(
                child: Column(
                  mainAxisAlignment:  MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                      color: Colors.red,
                    size:75,),
                    SizedBox(height: 20,),
                    Text('Error loading workouts',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25),),
                    SizedBox(height: 10,),
                    Text(state.message) ,
                    SizedBox(height: 20,),
                    ElevatedButton(
                        onPressed: (){
                          final authCubit = context.read<AuthCubit>();
                          final workoutCubit = context.read<WorkoutCubit>();
                          if(authCubit.currentUser != null){
                            workoutCubit.loadWorkouts(authCubit.currentUser!.uid);
                          }
                        }, child: const Text('Retry'))
                  ],
                ),
              );
            }
            return Center(child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline,
                  color: Colors.red,
                  size:75,),
                Text('Something went wrong!'),
              ],
            ));
          },
          listener: (context, state) {
            if (state is WorkoutError) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)));
            }
          }),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.goNamed('addWorkout');
          },
  child: const Icon(Icons.add),
    ),);
  }}