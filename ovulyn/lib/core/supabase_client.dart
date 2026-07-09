import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseManager {
  // TODO: Replace these with your actual Supabase Project URL and Anon Key
  static const String _supabaseUrl = 'YOUR_SUPABASE_URL_HERE';
  static const String _supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY_HERE';

  static Future<void> initialize() async {
    // Only initialize if keys are provided to avoid crashing the UI prototype
    if (_supabaseUrl != 'YOUR_SUPABASE_URL_HERE') {
      await Supabase.initialize(
        url: _supabaseUrl,
        anonKey: _supabaseAnonKey,
      );
    }
  }

  static SupabaseClient get client {
    if (_supabaseUrl == 'YOUR_SUPABASE_URL_HERE') {
      throw Exception('Supabase is not configured. Please add your URL and Anon Key in lib/core/supabase_client.dart');
    }
    return Supabase.instance.client;
  }
}
