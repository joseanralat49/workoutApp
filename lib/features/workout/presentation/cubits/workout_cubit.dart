import 'dart:async';
import 'package:app_3/features/workout/domain/model/workout.dart';
import 'package:app_3/features/workout/domain/repository/workout_repository.dart';
import 'package:app_3/features/workout/presentation/cubits/workout_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkoutCubit extends Cubit<WorkoutState>{
  final WorkoutRepo workoutRepo;
  StreamSubscription<List<Workout>>? _workoutSubscription;
  WorkoutCubit({required this.workoutRepo}) : super(WorkoutInitial());
  
  void loadWorkouts(String userId){
    emit(WorkoutLoading());
    _workoutSubscription?.cancel();
    _workoutSubscription = workoutRepo.getUserWorkouts(userId).listen(
        (workouts) {
          emit(WorkoutLoaded(workouts));
        },
        onError: (e){
          emit(WorkoutError('Error $e'));
    }
    );
  }
  Future<void> addWorkout(Workout workout, String userId) async {
    try{
      await workoutRepo.addWorkout(workout, userId);
    }catch(e){
      emit(WorkoutError('Error $e'));
    }
  }
  Future<void> updateWorkout(Workout workout, String userId) async{
    try{
      await workoutRepo.updateWorkout(workout, userId);
    }catch(e){
      emit(WorkoutError('Error $e'));
    }
  }
  Future<void> deleteWorkout(String workoutId, String userId) async{
    try{
      await workoutRepo.deleteWorkout(workoutId, userId);
    }catch(e){
      emit(WorkoutError('Error $e'));
    }
  }
  Future<void> close(){
    _workoutSubscription?.cancel();
    return super.close();
  }
}