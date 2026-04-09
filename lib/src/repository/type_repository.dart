import '../models/type_model.dart';
import '../services/type_service.dart';

class TypeRepository {
  final TypeService _service = TypeService();

  Future<List<TypeModel>> getTypes() async {
    final data = await _service.fetchTypes();
    return data.map((e) => TypeModel.fromJson(e)).toList();
  }

  Future<TypeModel> addType(String name) async {
    final data = await _service.createType(name);
    return TypeModel.fromJson(data);
  }

  Future<void> updateType(int id, String name) async {
    await _service.updateType(id, name);
  }

  Future<void> deleteType(int id) async {
    await _service.deleteType(id);
  }
}