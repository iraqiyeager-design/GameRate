import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
class DatabaseService {
  static final DatabaseReference _ratingsRef =
      FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL:
        'https://gamerate-85e6d-default-rtdb.asia-southeast1.firebasedatabase.app/',
  ).ref('userRatings/demo_user');
  static Future<void> saveRating({
    required String gameId,
    required int userRating,
    required double averageRating,
    required int votes,
  }) async {
    await _ratingsRef.child(gameId).set({
      'userRating': userRating,
      'averageRating': averageRating,
      'votes': votes,
    });
  }
  static Future<Map<String, Map<String, dynamic>>>
      getSavedRatings() async {
    final snapshot = await _ratingsRef.get();
    final Map<String, Map<String, dynamic>> savedRatings = {};
    if (snapshot.exists && snapshot.value is Map) {
      final data = Map<String, dynamic>.from(
        snapshot.value as Map,
      );
      data.forEach((gameId, value) {
        if (value is Map) {
          savedRatings[gameId] =
              Map<String, dynamic>.from(value);
        }
      });
    }
    return savedRatings;
  }
}
