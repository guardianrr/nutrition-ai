import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/config/app_config.dart';

class SupabaseService {
  static SupabaseService? _instance;
  
  late final SupabaseClient _client;

  SupabaseService._internal();

  static SupabaseService get instance {
    _instance ??= SupabaseService._internal();
    return _instance!;
  }

  SupabaseClient get client => _client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: AppConfig.instance.supabaseUrl,
      anonKey: AppConfig.instance.supabaseAnonKey,
    );
    
    _instance = SupabaseService._internal();
    _instance!._client = Supabase.instance.client;
  }

  GoTrueClient get auth => _client.auth;
  RealtimeChannel get realtime => _client.channel('app');
}
