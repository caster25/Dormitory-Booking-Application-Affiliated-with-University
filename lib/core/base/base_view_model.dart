import 'dart:async';

import 'package:flutter/foundation.dart';

abstract class BaseViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool _isBusy = false;
  Object? _error;
  bool _initialized = false;
  bool _disposed = false;
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  bool get isLoading => _isLoading;
  bool get isBusy => _isBusy;
  Object? get error => _error;
  bool get hasError => _error != null;
  bool get isDisposed => _disposed;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    await onInit();
  }

  @protected
  Future<void> onInit() async {}

  @protected
  void setLoading(bool value) {
    if (_isLoading == value) return;
    _isLoading = value;
    notifyListeners();
  }

  @protected
  void setError(Object? error) {
    _error = error;
    notifyListeners();
  }

  void clearError() {
    if (_error == null) return;
    _error = null;
    notifyListeners();
  }

  @protected
  Future<T?> load<T>(Future<T> Function() action) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      return await action();
    } catch (e, st) {
      debugPrint('$runtimeType.load: $e\n$st');
      _error = e;
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @protected
  Future<T> runBusy<T>(Future<T> Function() action) async {
    _isBusy = true;
    notifyListeners();
    try {
      return await action();
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  @protected
  StreamSubscription<T> subscribe<T>(
    Stream<T> stream,
    void Function(T data) onData, {
    bool showLoading = true,
  }) {
    if (showLoading) _isLoading = true;
    final subscription = stream.listen(
      (data) {
        _isLoading = false;
        _error = null;
        onData(data);
        notifyListeners();
      },
      onError: (Object e) {
        debugPrint('$runtimeType.subscribe: $e');
        _isLoading = false;
        _error = e;
        notifyListeners();
      },
    );
    _subscriptions.add(subscription);
    return subscription;
  }

  @protected
  Future<void> unsubscribe(StreamSubscription<dynamic>? subscription) async {
    if (subscription == null) return;
    _subscriptions.remove(subscription);
    await subscription.cancel();
  }

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();
    super.dispose();
  }
}
