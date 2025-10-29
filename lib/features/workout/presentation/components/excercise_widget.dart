import 'package:flutter/material.dart';
import 'package:app_3/features/workout/domain/model/excercises.dart';

class ExcerciseWidget extends StatefulWidget {
  final Excercise excercise;
  final VoidCallback onDelete;
  final ValueChanged<String> onNameChanged;
  final VoidCallback onAddSet;
  final void Function(int index, {int? reps, int? weight}) onUpdateSet;
  final void Function(int index) onRemoveSet;

  const ExcerciseWidget({
    super.key,
    required this.excercise,
    required this.onDelete,
    required this.onNameChanged,
    required this.onAddSet,
    required this.onUpdateSet,
    required this.onRemoveSet,
  });

  @override
  State<ExcerciseWidget> createState() => _ExcerciseWidgetState();
}

class _ExcerciseWidgetState extends State<ExcerciseWidget> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    final ex = widget.excercise;

    return Card(
      margin: const EdgeInsets.all(5),
      elevation: 5,
      child: Column(
        children: [
          ListTile(
            leading: IconButton(
              onPressed: () => setState(() => _isExpanded = !_isExpanded),
              icon: Icon(_isExpanded ? Icons.expand_less : Icons.expand_more),
            ),
            title: TextFormField(
              initialValue: ex.name,
              decoration: InputDecoration(
                hintText: 'Exercise Name',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
              ),
              onChanged: widget.onNameChanged,
            ),
            trailing: IconButton(
              onPressed: widget.onDelete,
              icon: const Icon(Icons.delete),
            ),
          ),
          if (_isExpanded) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.only(bottom: 10, left: 10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${ex.sets.length} Sets',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      ElevatedButton.icon(
                        onPressed: widget.onAddSet,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Set'),
                      ),
                    ],
                  ),
                  if (ex.sets.isEmpty)
                    const Text('No sets yet for this exercise')
                  else
                    Column(
                      children: List.generate(ex.sets.length, (i) {
                        final set = ex.sets[i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 58,
                                child: Text(
                                  'Set ${i + 1}',
                                  style: const TextStyle(fontSize: 17),
                                ),
                              ),
                              const SizedBox(width: 3),
                              Expanded(
                                child: TextFormField(
                                  key: ValueKey('reps_${ex.id}_${i}_${set.id}'),
                                  initialValue: set.reps.toString(),
                                  decoration: const InputDecoration(
                                    labelText: 'Reps',
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (n) {
                                    final reps = int.tryParse(n.trim()) ?? 0;
                                    widget.onUpdateSet(i, reps: reps, weight: set.weight);
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextFormField(
                                  key: ValueKey('weight_${ex.id}_${i}_${set.id}'),
                                  initialValue: set.weight.toString(),
                                  decoration: const InputDecoration(
                                    labelText: 'Weight',
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (n) {
                                    final weight = int.tryParse(n.trim()) ?? 0;
                                    widget.onUpdateSet(i, reps: set.reps, weight: weight);
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              IconButton(
                                onPressed: () => widget.onRemoveSet(i),
                                icon: const Icon(Icons.close),
                              ),
                              const SizedBox(width: 3),
                            ],
                          ),
                        );
                      }),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
