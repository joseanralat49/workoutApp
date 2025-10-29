
import 'excercises.dart';

class Workout{
  final String id;
  final String name;
  final DateTime date;
  final List<Excercise> excercises;

  Workout({required this.date,required this.id, required this.name, required this.excercises});

  Map<String,dynamic> toJson(){
    return {
      'id':id,
      'name':name,
      'date':date.toIso8601String(),
      'excercises':excercises.map((excercise) => excercise.toJson()).toList(),
    };
    }

    factory Workout.fromJson(Map<String,dynamic> json){
    return Workout(
        date: DateTime.parse(json['date'] as String),
        id: json['id'],
        name: json['name'],
        excercises:
        (json['excercises'] as List<dynamic>).map((excerciseJson) => Excercise.fromJson(excerciseJson as Map<String,dynamic>)).toList()
    );
    }

}
