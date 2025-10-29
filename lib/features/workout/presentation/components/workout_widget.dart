import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/model/workout.dart';

class WorkoutWidget extends StatelessWidget {
  final Workout workout;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const WorkoutWidget({super.key, required this.workout, this.onTap, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 100,
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        workout.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        DateFormat('MM-dd-y').format(workout.date),
                        style: const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                        child: IconButton(
                            onPressed: onDelete,
                            icon: Icon(Icons.delete)),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
