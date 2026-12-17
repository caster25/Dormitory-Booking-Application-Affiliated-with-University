import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:flutter/foundation.dart';

mixin NameCacheMixin on BaseViewModel {
  final Map<String, String?> _names = {};
  final Set<String> _requested = {};

  @protected
  Future<String?> fetchName(String id);

  bool isNameLoaded(String? id) =>
      id == null || id.isEmpty || _names.containsKey(id);

  String? nameOf(String? id) {
    if (id == null || id.isEmpty) return null;
    if (_names.containsKey(id)) return _names[id];
    if (_requested.add(id)) {
      fetchName(id).then((name) {
        _names[id] = name;
        notifyListeners();
      }).catchError((Object e) {
        debugPrint('$runtimeType.nameOf($id): $e');
        _names[id] = null;
        notifyListeners();
      });
    }
    return null;
  }
}
