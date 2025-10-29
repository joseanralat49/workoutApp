import 'package:app_3/features/workout/domain/model/excercises.dart';
import 'package:app_3/features/workout/domain/model/sets.dart';
import 'package:uuid/uuid.dart';

List<Sets> addSet({
  required List<Sets> sets,
  required Uuid uuid,
}){
  final s = List<Sets>.from(sets);
  s.add(Sets(id: uuid.v4(),
      reps: 0, weight: 0));
  return s;
}

List<Sets> removeSet({
  required List<Sets> sets,
  required int index,
}){
  final s = List<Sets>.from(sets);
  if (index >= 0 && index < s.length) {
    s.removeAt(index);
  }
  return s;
}

List<Sets> updateSet({
  required List<Sets> sets,
  required int index,
  required int reps,
  required int weight,
}) {
  if (index < 0 || index >= sets.length) return List<Sets>.from(sets);
  final s = List<Sets>.from(sets);
  final og = s[index];
  s[index] = Sets(id: og.id, reps: reps, weight: weight);
  return s;
}

Excercise toExcercises({
  required String id,
  required String name,
  required List<Sets> sets,
}
){
  return Excercise(name: name,
      id: id,
      sets: List<Sets>.from(sets));
}