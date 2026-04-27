import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static Future<List<dynamic>> fetchProducts() async {
    final response =
        await Supabase.instance.client.from('products').select().gt('id', 5);

    return response;
  }
}