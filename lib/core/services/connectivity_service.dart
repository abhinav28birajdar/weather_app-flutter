import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';

/// Service to monitor network connectivity status
class ConnectivityService {
  final Connectivity _connectivity;
  StreamController<bool>? _controller;

  ConnectivityService({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  /// Stream of connectivity changes
  Stream<bool> get onConnectivityChanged {
    _controller ??= StreamController<bool>.broadcast();
    _connectivity.onConnectivityChanged.listen((results) {
      final isConnected = !results.contains(ConnectivityResult.none);
      _controller?.add(isConnected);
    });
    return _controller!.stream;
  }

  /// Check current connectivity status
  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  void dispose() {
    _controller?.close();
    _controller = null;
  }
}
