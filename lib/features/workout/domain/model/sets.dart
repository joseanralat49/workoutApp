class Sets{
  final String id;
  final int reps;
  final int weight;

  Sets({required this.id, required this.reps, required this.weight});

  Map<String,dynamic> toJson(){
    return{
      'id': id,
      'reps':reps,
      'weight':weight,
    };
  }

  factory Sets.fromJson(Map<String,dynamic> json){
    return Sets(
        id: json['id'] as String,
        reps: json['reps'] as int,
        weight: json['weight'] as int
    );
  }
}