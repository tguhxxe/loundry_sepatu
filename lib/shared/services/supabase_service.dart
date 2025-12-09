import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static Future<void> init(
      {required String url, required String anonKey}) async {
    if (url.isEmpty || anonKey.isEmpty) {
      // Do not initialize if keys missing. The app can still run in local mode.
      return;
    }

    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;

  // Auth helpers (return dynamic to avoid depending on specific types)
  static Future<dynamic> signUp(String email, String password) async {
    return await client.auth.signUp(email: email, password: password);
  }

  static Future<dynamic> signIn(String email, String password) async {
    return await client.auth
        .signInWithPassword(email: email, password: password);
  }

  static Future<void> signOut() async {
    await client.auth.signOut();
  }

  // Simple DB helper: fetch rows from table. Uses dynamic calls to remain
  // compatible with different client versions; returns empty list on error.
  static Future<List<Map<String, dynamic>>> fetchTable(String table) async {
    try {
      final dynamic builder = client.from(table) as dynamic;
      // Call select without assuming a specific response API to avoid
      // analyzer errors across supabase versions.
      final dynamic res = await (builder.select() as dynamic);
      if (res == null) return [];
      if (res is List) {
        return res.map((e) => Map<String, dynamic>.from(e as Map)).toList();
      }
      // If response has 'data' field (older API), try to extract it.
      if (res is Map && res['data'] is List) {
        return (res['data'] as List)
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }
}
