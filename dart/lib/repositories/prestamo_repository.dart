import 'package:supabase/supabase.dart';

import '../config/supabase_config.dart';
import '../models/prestamo.dart';

class PrestamoRepository {
  final SupabaseClient _client = SupabaseConfig.client;
  static const String _tabla = 'lh_prestamos';

  // 1. LEER todos los préstamos
  Future<List<Prestamo>> obtenerTodos() async {
    final respuesta = await _client
        .from(_tabla)
        .select()
        .order('id', ascending: true);

    return respuesta.map((fila) => Prestamo.fromJson(fila)).toList();
  }

  // 2. CREAR un préstamo nuevo
  Future<Prestamo> crear(Prestamo prestamo) async {
    final respuesta = await _client
        .from(_tabla)
        .insert(prestamo.toJson())
        .select()
        .single();

    return Prestamo.fromJson(respuesta);
  }

  // 3. ACTUALIZAR un préstamo existente por su ID
  Future<Prestamo> actualizar(int id, Prestamo prestamo) async {
    final respuesta = await _client
        .from(_tabla)
        .update(prestamo.toJson())
        .eq('id', id)
        .select()
        .single();

    return Prestamo.fromJson(respuesta);
  }

  // 4. BORRAR un préstamo por su ID
  Future<void> eliminar(int id) async {
    await _client.from(_tabla).delete().eq('id', id);
  }
}
