import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:favorite_app/Models/favmodel.dart';

class FirebaseService {
  final CollectionReference _usersCollection = FirebaseFirestore.instance
      .collection('users');

  Future<void> addUser(String name, String message, String interest) async {
    await _usersCollection.add({
      'name': name,
      'message': message,
      'interest': interest,
    });
  }

  Future<void> updateUser(UserModel user) async {
    await _usersCollection.doc(user.id).update(user.toMap());
  }

  Future<void> deleteUser(String id) async {
    await _usersCollection.doc(id).delete();
  }

  Stream<List<UserModel>> getUsers() {
    return _usersCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return UserModel.fromDoc(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }
}
