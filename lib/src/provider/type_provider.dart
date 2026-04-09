import 'package:flutter/material.dart';
import 'package:link/src/repository/type_repository.dart';
import '../models/type_model.dart';

class TypeProvider with ChangeNotifier {
  final TypeRepository _repo = TypeRepository();

  List<TypeModel> _types = [];
  bool _isLoading = false;
  String? _error;

  List<TypeModel> get types => _types;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Safe derived list (always synced, no duplication bugs)
  List<String> get typeNames => _types.map((t) => t.name).toList();

  // ---------------- FETCH TYPES ----------------
  Future<void> fetchTypes() async {
    _setLoading(true);
    _error = null;

    try {
      final result = await _repo.getTypes();
      _types = result;
    } catch (e) {
      _types = [];
      _error = e.toString();
      debugPrint("fetchTypes failed: $e");
    }

    _setLoading(false);
  }

  // ---------------- ADD TYPE ----------------
  Future<void> addType(String name) async {
    try {
      final newType = await _repo.addType(name);
      _types.add(newType);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      debugPrint("addType failed: $e");
      notifyListeners();
    }
  }

  // ---------------- UPDATE TYPE ----------------
  Future<void> updateType(int id, String name) async {
    try {
      await _repo.updateType(id, name);

      final index = _types.indexWhere((t) => t.id == id);
      if (index != -1) {
        _types[index] = TypeModel(id: id, name: name);
      }

      notifyListeners();
    } catch (e) {
      _error = e.toString();
      debugPrint("updateType failed: $e");
      notifyListeners();
    }
  }

  // ---------------- DELETE TYPE ----------------
  Future<void> deleteType(int id) async {
    try {
      await _repo.deleteType(id);
      _types.removeWhere((t) => t.id == id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      debugPrint("deleteType failed: $e");
      notifyListeners();
    }
  }

  // ---------------- INTERNAL LOADING ----------------
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // ---------------- CLEAR STATE ----------------
  void clear() {
    _types = [];
    _error = null;
    _isLoading = false;
    notifyListeners();
  }
}