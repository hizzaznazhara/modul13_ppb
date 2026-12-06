import 'package:cloud_firestore/cloud_firestore.dart';

class UserEntry {
  const UserEntry({
    required this.id,
    required this.name,
    required this.description,
  });

  final String id;
  final String name;
  final String description;

  factory UserEntry.fromFirestore(
    QueryDocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data();
    return UserEntry(
      id: document.id,
      name: data['name'] as String? ?? '',
      description: data['description'] as String? ?? '',
    );
  }
}

/// Reads and creates user documents in the Firestore `users` collection.
class UsersController {
  UsersController({FirebaseFirestore? firestore})
    : _users = (firestore ?? FirebaseFirestore.instance).collection('users');

  final CollectionReference<Map<String, dynamic>> _users;

  /// Emits the current list and every subsequent Firestore change.
  Stream<List<UserEntry>> streamUsers() {
    return _users
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(UserEntry.fromFirestore).toList());
  }

  /// Adds a user document and lets [streamUsers] deliver it to the UI.
  Future<void> createUsers({
    required String name,
    required String description,
  }) {
    return _users.add({
      'name': name.trim(),
      'description': description.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
