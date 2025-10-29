import 'package:app_3/features/workout/domain/model/workout.dart';
import 'package:app_3/features/workout/domain/repository/workout_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class FirebaseWorkoutRepo implements WorkoutRepo{
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  @override
  Future<void> addWorkout(Workout workout, String userId) async {
    try{
      final workoutData = workout.toJson();
      workoutData.remove('id');
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('workouts')
          .add(workoutData);
    }catch(e){
      throw Exception('Error creating workout: $e');
    }
  }

  @override
  Future<void> deleteWorkout(String workoutId, String userId) async {
    try{await _firestore
        .collection('users')
        .doc(userId)
        .collection('workouts')
        .doc(workoutId)
        .delete();}catch(e){
      throw Exception('Error deleting workout: $e');
    }
  }
  
  @override
  Future<void> updateWorkout(Workout workout, String userId) async {
    try{final workoutData = workout.toJson();
    workoutData.remove('id');
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('workouts')
        .doc(workout.id)
        .update(workoutData);}catch(e){
      throw Exception('Error updating workout: $e');
    }
  }

  @override
  Stream<List<Workout>> getUserWorkouts(String userId) {
    try{
      return _firestore.collection('users')
          .doc(userId)
          .collection('workouts')
          .orderBy('date',descending: true)
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => Workout.fromJson({
        ...doc.data(),
        'id':doc.id
      })).toList());
    }catch(e){
      return Stream.error(e);
    }
  }
  
}