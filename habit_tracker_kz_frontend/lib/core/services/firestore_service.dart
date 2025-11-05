import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collection references
  static const String usersCollection = 'users';
  static const String habitsCollection = 'habits';

  // User operations
  Future<void> createUser(String userId, Map<String, dynamic> userData) async {
    await _firestore.collection(usersCollection).doc(userId).set({
      ...userData,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<DocumentSnapshot?> getUser(String userId) async {
    return await _firestore.collection(usersCollection).doc(userId).get();
  }

  // Habit operations
  Future<void> createHabit(String userId, Map<String, dynamic> habitData) async {
    final docRef = _firestore.collection(habitsCollection).doc();
    await docRef.set({
      ...habitData,
      'userId': userId,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateHabit(String habitId, Map<String, dynamic> habitData) async {
    await _firestore.collection(habitsCollection).doc(habitId).update({
      ...habitData,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteHabit(String habitId) async {
    await _firestore.collection(habitsCollection).doc(habitId).delete();
  }

  Stream<QuerySnapshot> getUserHabits(String userId) {
    return _firestore
        .collection(habitsCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<QuerySnapshot> getUserHabitsOnce(String userId) {
    return _firestore
        .collection(habitsCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .get();
  }
}
