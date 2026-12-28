import 'package:supabase/supabase.dart';

class SupabaseConfig {
  static const String url = 'https://xkbwhuzwpgakwxabagep.supabase.co';
  static const String anonKey =
      'sb_publishable_ctvXeLxjqaIFKhJkwhkmpA_4BNYFZHC';

  static final SupabaseClient client = SupabaseClient(url, anonKey);
}
