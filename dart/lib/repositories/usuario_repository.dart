import 'package:supabase/supabase.dart';

import '../config/supabase_config.dart';
import '../models/usuario.dart';

class UsuarioRepository {
  final SupabaseClient _client = SupabaseConfig.client;
  static const String _tabla = 'lh_usuarios';

  // 1. LEER todos los usuarios
  Future<List<Usuario>> obtenerTodos() async {
    final respuesta = await _client
        .from(_tabla)
        .select()
        .order('id', ascending: true);

    return respuesta.map((fila) => Usuario.fromJson(fila)).toList();
  }

  // 2. CREAR un usuario nuevo
  Future<Usuario> crear(Usuario usuario) async {
    final respuesta = await _client
        .from(_tabla)
        .insert(usuario.toJson())
        .select()
        .single();

    return Usuario.fromJson(respuesta);
  }

  // 3. ACTUALIZAR un usuario existente por su ID
  Future<Usuario> actualizar(int id, Usuario usuario) async {
    final respuesta = await _client
        .from(_tabla)
        .update(usuario.toJson())
        .eq('id', id)
        .select()
        .single();

    return Usuario.fromJson(respuesta);
  }

  // 4. BORRAR un usuario por su ID
  Future<void> eliminar(int id) async {
    await _client.from(_tabla).delete().eq('id', id);
  }
}
