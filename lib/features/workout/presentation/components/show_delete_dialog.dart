import 'package:app_3/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:app_3/features/workout/presentation/cubits/workout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/model/workout.dart';

  void showDeleteDialog(
     BuildContext context,
     Workout workout,
      ){
    final authCubit = context.read<AuthCubit>();
    final workoutCubit = context.read<WorkoutCubit>();
    showDialog(context: context,
        builder: (context) => AlertDialog(
          title: const Text('Delete Workout'),
          content: Text('Are you sure you want to delete ${workout.name} workout ?'),
          actions: [
            TextButton(onPressed: () =>  Navigator
                .pop(context),
                child: const Text('Cancel'),),
            TextButton(onPressed: (){
              workoutCubit.deleteWorkout(workout.id, authCubit.currentUser!.uid);
              Navigator.pop(context);
            },
                child: const Text('Delete'))
          ],
        ));}

