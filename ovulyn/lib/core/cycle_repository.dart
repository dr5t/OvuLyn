import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_client.dart';

class CycleRepository {
  final SupabaseClient _client = SupabaseManager.client;

  Future<void> insertCycleLog({
    required DateTime logDate,
    required int flowIntensity,
    required List<String> symptoms,
    required List<String> moods,
    String? aiNotes,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not logged in');

    await _client.from('cycle_logs').insert({
      'user_id': userId,
      'log_date': logDate.toIso8601String().split('T')[0],
      'flow_intensity': flowIntensity,
      'symptoms': symptoms,
      'moods': moods,
      'ai_notes': aiNotes,
    });
  }

  Future<List<Map<String, dynamic>>> fetchCycleLogs() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return [];

    final response = await _client
        .from('cycle_logs')
        .select()
        .eq('user_id', userId)
        .order('log_date', ascending: false);

    return response;
  }
}
