import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:qavah_mobile/features/auth/domain/auth_user.dart';

/// Coordinates reading and initializing the owner's minimal Firestore profile
/// document (`users/{uid}`) without ever seeding mock spiritual records.
abstract interface class UserProfileRepository {
  Future<void> ensureUserProfile(QavahAuthUser user);
  Future<Map<String, Object?>?> fetchUserProfile(String uid);
}

class FirestoreUserProfileRepository implements UserProfileRepository {
  FirestoreUserProfileRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  @override
  Future<void> ensureUserProfile(QavahAuthUser user) async {
    final docRef = _firestore.collection('users').doc(user.uid);
    final snapshot = await docRef.get();

    if (!snapshot.exists) {
      await docRef.set(<String, Object?>{
        'displayName': user.displayName ?? '',
        'email': user.email ?? '',
        'schemaVersion': 1,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return;
    }

    await docRef.update(<String, Object?>{
      'email': user.email ?? '',
      if (user.displayName != null && user.displayName!.isNotEmpty)
        'displayName': user.displayName,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<Map<String, Object?>?> fetchUserProfile(String uid) async {
    final snapshot = await _firestore.collection('users').doc(uid).get();
    if (!snapshot.exists) {
      return null;
    }
    return snapshot.data();
  }
}
