import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductService {
  final supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getProducts() async {
    final res = await supabase.from('productos').select().order('nombre');
    return List<Map<String, dynamic>>.from(res);
  }

  Future<bool> createProduct(Map<String, dynamic> data) async {
    try {
      await supabase.from('productos').insert(data);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateProduct(int id, Map<String, dynamic> data) async {
    try {
      await supabase.from('productos').update(data).eq('id', id);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteProduct(int id) async {
    try {
      await supabase.from('productos').delete().eq('id', id);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String?> uploadProductImage(File file) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';

      final storageResponse = await supabase.storage
          .from('productos')
          .upload(fileName, file);

      if (storageResponse.isNotEmpty) {
        return supabase.storage.from('productos').getPublicUrl(fileName);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
