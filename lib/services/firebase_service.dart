import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  // Instances
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ─── AUTH ────────────────────────────────────────────────────────────────

  // Get current logged-in user
  static User? get currentUser => _auth.currentUser;

  // Register with email and password
  static Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    // Create account in Firebase Auth
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Save profile to Firestore
    await _db.collection('users').doc(credential.user!.uid).set({
      'name': name,
      'email': email,
      'joinDate': DateTime.now().toIso8601String(),
      'totalScans': 0,
    });

    return credential;
  }

  // Login with email and password
  static Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Logout
  static Future<void> logout() async {
    await _auth.signOut();
  }

  // ─── PROFILE ─────────────────────────────────────────────────────────────

  // Get user profile from Firestore
  static Future<Map<String, dynamic>?> getProfile() async {
    final uid = currentUser?.uid;
    if (uid == null) return null;

    final doc = await _db.collection('users').doc(uid).get();
    return doc.data();
  }

  // Update user profile
  static Future<void> updateProfile({required String name}) async {
    final uid = currentUser?.uid;
    if (uid == null) return;

    await _db.collection('users').doc(uid).update({'name': name});
  }

  // ─── HISTORY ─────────────────────────────────────────────────────────────

  // Save a scan result to history
  static Future<void> saveScanHistory({
    required String fileName,
    required String result,       // "AI Generated" or "Authentic"
    required double confidence,   // e.g. 94.2
  }) async {
    final uid = currentUser?.uid;
    if (uid == null) return;

    // Save to history collection
    await _db.collection('history').add({
      'userId': uid,
      'fileName': fileName,
      'result': result,
      'confidence': confidence,
      'timestamp': FieldValue.serverTimestamp(),
    });

    // Increment totalScans in user profile
    await _db.collection('users').doc(uid).update({
      'totalScans': FieldValue.increment(1),
    });
  }

  // Get current user's scan history (newest first)
  static Stream<QuerySnapshot> getHistory() {
    final uid = currentUser?.uid;
    return _db
        .collection('history')
        .where('userId', isEqualTo: uid)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}