import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/models/user_model.dart';

class UserRepository {
  static const String _tableName = 'users';

  /// Fetch user by ID from Supabase
  static Future<UserModel?> fetchUserById(String userId) async {
    try {
      final response = await Supabase.instance.client
          .from(_tableName)
          .select()
          .eq('id', userId)
          .single()
          .then((data) => UserModel.fromMap(data));
      return response;
    } catch (e) {
      print('Error fetching user: $e');
      return null;
    }
  }

  /// Fetch all users (admin only in production)
  static Future<List<UserModel>> fetchAllUsers() async {
    try {
      final response =
          await Supabase.instance.client.from(_tableName).select().then((data) {
        return (data as List).map((item) => UserModel.fromMap(item)).toList();
      });
      return response;
    } catch (e) {
      print('Error fetching users: $e');
      return [];
    }
  }

  /// Create or update user profile
  static Future<UserModel?> upsertUser(UserModel user) async {
    try {
      final response = await Supabase.instance.client
          .from(_tableName)
          .upsert(user.toMap())
          .select()
          .single()
          .then((data) => UserModel.fromMap(data));
      return response;
    } catch (e) {
      print('Error upserting user: $e');
      return null;
    }
  }

  /// Delete user (soft delete recommended in production)
  static Future<void> deleteUser(String userId) async {
    try {
      await Supabase.instance.client.from(_tableName).delete().eq('id', userId);
    } catch (e) {
      print('Error deleting user: $e');
    }
  }
}
