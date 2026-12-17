import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoriteDormsViewModel extends BaseViewModel {
  FavoriteDormsViewModel({FirebaseServiceDorm? dormService, FirebaseAuth? auth})
      : _dorms = dormService ?? FirebaseServiceDorm(),
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseServiceDorm _dorms;
  final FirebaseAuth _auth;

  List<DormDoc> dorms = const [];
  int _generation = 0;

  @override
  Future<void> onInit() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    subscribe<List<String>>(_dorms.watchFavorites(uid), _reload);
  }

  Future<void> _reload(List<String> ids) async {
    final generation = ++_generation;
    if (dorms.isEmpty) setLoading(true);
    try {
      final docs = await _dorms.getByIds(ids);
      if (generation != _generation) return;
      final order = {for (var i = 0; i < ids.length; i++) ids[i]: i};
      dorms = docs..sort((a, b) => order[a.id]!.compareTo(order[b.id]!));
      setLoading(false);
    } catch (e) {
      if (generation != _generation) return;
      setLoading(false);
      setError(e);
    }
  }

  Future<void> removeFavorite(String dormId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    await _dorms.toggleFavorite(uid, dormId);
  }
}
