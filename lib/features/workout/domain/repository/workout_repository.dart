import 'package:app_3/features/workout/domain/model/workout.dart';

abstract class WorkoutRepo{

  Future<void> addWorkout(Workout workout, String userId);
  Future<void> updateWorkout(Workout workout,String userId);
  Future<void> deleteWorkout(String workoutId, String userId);
  Stream<List<Workout>> getUserWorkouts(String userId);
}