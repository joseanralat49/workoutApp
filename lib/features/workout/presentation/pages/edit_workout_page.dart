import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:uuid/uuid.dart';
import '../../../auth/presentation/cubits/auth_cubit.dart';
import '../../domain/model/excercises.dart';
import '../../domain/model/sets.dart';
import '../../domain/model/workout.dart';
import '../components/excercise_widget.dart';
import '../cubits/workout_cubit.dart';
import 'package:app_3/features/workout/domain/usecases/sets_usecases.dart';

class EditWorkoutPage extends StatefulWidget {
  final String workoutId;
  final Workout workout;
  const EditWorkoutPage({super.key,required this.workoutId, required this.workout});

  @override
  State<EditWorkoutPage> createState() => _EditWorkoutPageState();
}

class _EditWorkoutPageState extends State<EditWorkoutPage> {
  late TextEditingController _nameController;
  late DateTime workoutDate;
  late List<Excercise> excerciseList;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.workout.name);
    workoutDate = widget.workout.date;
    excerciseList = widget.workout.excercises
        .map((e) => Excercise(
      id: e.id,
      name: e.name,
      sets: e.sets
          .map((s) => Sets(id: s.id, reps: s.reps, weight: s.weight))
          .toList(),
    ))
        .toList();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void addNewExcercise() {
    setState(() {
      excerciseList.add(Excercise(id: const Uuid().v4(), name: '', sets: const []));
    });
  }

  void deleteExcercise(int index) {
    setState(() {
      excerciseList.removeAt(index);
    });
  }

  void pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: workoutDate,
      firstDate: DateTime(2005),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) setState(() => workoutDate = pickedDate);
  }

  bool _validation(List<Excercise> list) {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a workout name')),
      );
      return false;
    }
    if (list.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one excercise')),
      );
      return false;
    }
    for (int i = 0; i < list.length; i++) {
      final ex = list[i];
      if (ex.name.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Enter a name for excercise ${i + 1}')),
        );
        return false;
      }
      if (ex.sets.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Add sets for ${ex.name.isEmpty ? "excercise ${i + 1}" : ex.name}'),
          ),
        );
        return false;
      }
    }
    return true;
  }

  Future<void> saveWorkout() async {
    FocusScope.of(context).unfocus();
    final latestExercises = excerciseList;
    if (!_validation(latestExercises)) return;

    setState(() => isSaving = true);
    try {
      final updated = Workout(
        id: widget.workout.id,
        name: _nameController.text,
        date: workoutDate,
        excercises: latestExercises,
      );

      final authCubit = context.read<AuthCubit>();
      final workoutCubit = context.read<WorkoutCubit>();
      await workoutCubit.updateWorkout(updated, authCubit.currentUser!.uid);

      if (!mounted) return;
      setState(() => isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Workout updated successfully!')),
      );
      context.pop(updated);
    } catch (e) {
      if (!mounted) return;
      setState(() => isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating workout: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Edit Workout'),
        actions: [
          if (isSaving)
            const Padding(
              padding: EdgeInsets.all(16),
              child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator()),
            )
          else
            TextButton(
              onPressed: saveWorkout,
              child: Text(
                'Save',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 4.w,vertical: 2.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Enter Workout Name',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                prefixIcon: const Icon(Icons.fitness_center),
              ),
            ),
            const SizedBox(height: 7),
            GestureDetector(
              onTap: pickDate,
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_month),
                    const SizedBox(width: 12),
                    Text(
                      'Date: ${workoutDate.day}/${workoutDate.month}/${workoutDate.year}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const Spacer(),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Excercises', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                ElevatedButton.icon(
                  onPressed: addNewExcercise,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Excercise'),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Expanded(
              child: excerciseList.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.fitness_center, size: 64, color: Theme.of(context).colorScheme.secondary),
                    const SizedBox(height: 16),
                    Text('No excercises yet', style: TextStyle(fontSize: 18, color: Theme.of(context).colorScheme.secondary)),
                    const SizedBox(height: 8),
                    const Text('Tap "Add Excercise" to start', style: TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(height: 100),
                  ],
                ),
              )
                  : ListView.builder(
                itemCount: excerciseList.length,
                itemBuilder: (context, index) {
                  final exc = excerciseList[index];
                  return ExcerciseWidget(
                    excercise: exc,
                    onDelete: () => deleteExcercise(index),
                    onNameChanged: (name) {
                      setState(() {
                        excerciseList[index] = Excercise(
                          id: exc.id,
                          name: name,
                          sets: exc.sets,
                        );
                      });
                    },
                    onAddSet: () {
                      setState(() {
                        final updatedSets = addSet(sets: exc.sets, uuid: const Uuid());
                        excerciseList[index] = Excercise(
                          id: exc.id,
                          name: exc.name,
                          sets: updatedSets,
                        );
                      });
                    },
                    onUpdateSet: (setIndex, {int? reps, int? weight}) {
                      setState(() {
                        final updated = updateSet(
                          sets: exc.sets,
                          index: setIndex,
                          reps: reps ?? exc.sets[setIndex].reps,
                          weight: weight ?? exc.sets[setIndex].weight,
                        );
                        excerciseList[index] = Excercise(
                          id: exc.id,
                          name: exc.name,
                          sets: updated,
                        );
                      });
                    },
                    onRemoveSet: (setIndex) {
                      setState(() {
                        final updated = removeSet(sets: exc.sets, index: setIndex);
                        excerciseList[index] = Excercise(
                          id: exc.id,
                          name: exc.name,
                          sets: updated,
                        );
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
