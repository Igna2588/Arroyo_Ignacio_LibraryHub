import 'package:dart/config/supabase_config.dart';

Future<void> main() async {
  print('Conectando con Supabase...');

  final response = await SupabaseConfig.client
      .from('lh_libros')
      .select('id, titulo, autor, stock_disponible');

  print('Libros encontrados: ${response.length}');
  for (final libro in response) {
    print(
      '- [${libro['id']}] ${libro['titulo']} (${libro['autor']}) - Disp: ${libro['stock_disponible']}',
    );
  }
}
