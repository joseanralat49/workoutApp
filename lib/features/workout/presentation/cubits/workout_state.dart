import 'package:app_3/features/workout/domain/model/workout.dart';

abstract class WorkoutState{}
class WorkoutInitial extends WorkoutState{}
class WorkoutLoading extends WorkoutState{}
class WorkoutLoaded extends WorkoutState{
  final List<Workout> workouts;
  WorkoutLoaded(this.workouts);
}
class WorkoutError extends WorkoutState{
  final String message;
  WorkoutError(this.message);
}