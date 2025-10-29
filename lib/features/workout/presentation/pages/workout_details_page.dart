import 'package:app_3/features/auth/presentation/widgets/loading.dart';
import 'package:app_3/features/workout/domain/model/workout.dart';
import 'package:app_3/features/workout/presentation/cubits/workout_cubit.dart';
import 'package:app_3/features/workout/presentation/cubits/workout_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class WorkoutDetailsPage extends StatelessWidget {
  final String workoutId;
  final Workout workout;
  const WorkoutDetailsPage({super.key,required this.workoutId, required this.workout});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkoutCubit,WorkoutState>(
        builder: (context,state){
          Workout? currentWorkout;
          if(state is WorkoutLoaded){
            try{
            currentWorkout = state.workouts.firstWhere((wk) => wk.id == workoutId);}
            catch(e){
              currentWorkout = null;
            }
          }
          final currentw = currentWorkout ?? workout;
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                currentw.name,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              actions: [
                IconButton(
                    onPressed: (){
                      context.goNamed(
                        'editWorkout',
                        pathParameters: {'id':workoutId},
                        extra: currentw
                      );
                    }, icon: Icon(Icons.edit),),
              ],
            ),
            body: Builder(
                builder: (_){
                  if(state is WorkoutLoading){
                    return LoadingScreen();
                  }
                  if(state is WorkoutLoaded && currentWorkout == null){
                    return Center(child: Text('No workout found'),);
                  }
                  return ListView(
                    children: [
                      Padding(
                          padding: EdgeInsets.all(8),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today),
                          SizedBox(width: 5,),
                          Text(DateFormat('MM-dd-y').format(currentw.date)),
                        ],
                      ),
                      ),
                      ...currentw.excercises.map(
                  (miau) => Card(
                  child: ExpansionTile(
                  title: Text(miau.name),
                  children: [
                    ...miau.sets.asMap().entries.map((set){
                      final num = set.key + 1;
                      final s = set.value;
                      return ListTile(
                  title: Text('Set $num'),
                  subtitle: Text('${s.reps} reps -- ${s.weight} lbs'),
                  );
                  })
                  ],),
                  )
                  )
                    ],
                  );
                }
                ),
          );
        });
  }
}
