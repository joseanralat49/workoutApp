
import 'sets.dart';

class Excercise{
  final String id;
  final String name;
  final List<Sets>sets;
  Excercise({required this.name, required this.id, required this.sets});

  Map<String,dynamic> toJson(){
    return {
      'id': id,
      'name':name,
      'sets':sets.map((set) => set.toJson()).toList(),
    };
  }

  factory Excercise.fromJson(Map<String,dynamic> json){
    return Excercise(
        name: json['name'],
        id: json['id'],
        sets: (json['sets'] as List<dynamic>).map((setJson) => Sets.fromJson(setJson as Map<String,dynamic>)).toList(),);
  }
}