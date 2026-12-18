// lib/Services/Time.dart
import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/chess_models.dart';

class Time {
  Timer? _timer;
  int _whiteBaseTime = 0; // backend se aaya base time (seconds)
  int _blackBaseTime = 0;
  DateTime? _syncTime; // jab sync hua
  String? _activePlayer;

  int _whiteTime = 0;
  int _blackTime = 0;
  int? _lastLoggedElapsedSecond;

  void Function(int white, int black)? onUpdate;

  Time({this.onUpdate});

  int get whiteTime => _whiteTime;
  int get blackTime => _blackTime;

  void updateTimeDisplay(TimeState? state, {String? fallbackActivePlayer}) {
    if (state == null) {
      _log('[clock][frontend] sync skipped: backend time state is null');
      return;
    }
    _whiteBaseTime = state.whiteTime;
    _blackBaseTime = state.blackTime;
    _whiteTime = state.whiteTime;
    _blackTime = state.blackTime;
    _activePlayer = state.activePlayer ?? fallbackActivePlayer;
    _syncTime = DateTime.now();
    _lastLoggedElapsedSecond = null;
    _log(
      '[clock][frontend] synced white=$_whiteBaseTime s black=$_blackBaseTime s '
      'backendActive=${state.activePlayer} fallbackActive=$fallbackActivePlayer '
      'usingActive=$_activePlayer',
    );
    onUpdate?.call(_whiteTime, _blackTime);
  }

  void startTimeUpdate() {
    _timer?.cancel();
    if (_activePlayer == null) {
      _log('[clock][frontend] timer start skipped: no active player');
      return;
    }
    _syncTime ??= DateTime.now();
    _log(
      '[clock][frontend] timer started active=$_activePlayer '
      'baseWhite=$_whiteBaseTime s baseBlack=$_blackBaseTime s',
    );

    _timer = Timer.periodic(const Duration(milliseconds: 250), (_) {
      final elapsedMs = DateTime.now().difference(_syncTime!).inMilliseconds;
      final elapsedSec = elapsedMs ~/ 1000;

      if (_activePlayer == 'white') {
        _whiteTime = (_whiteBaseTime - elapsedSec).clamp(0, 999999);
      } else if (_activePlayer == 'black') {
        _blackTime = (_blackBaseTime - elapsedSec).clamp(0, 999999);
      }
      if (_lastLoggedElapsedSecond != elapsedSec) {
        _lastLoggedElapsedSecond = elapsedSec;
        _log(
          '[clock][frontend] tick elapsed=${elapsedMs}ms active=$_activePlayer '
          'white=$_whiteTime s black=$_blackTime s',
        );
      }
      onUpdate?.call(_whiteTime, _blackTime);
    });
  }

  void stopTimeUpdate() {
    final wasActive = _timer?.isActive ?? false;
    final elapsed = _syncTime == null
        ? null
        : DateTime.now().difference(_syncTime!).inMilliseconds;
    _timer?.cancel();
    _timer = null;
    _log(
      '[clock][frontend] timer stopped wasActive=$wasActive '
      'elapsed=${elapsed}ms active=$_activePlayer '
      'white=$_whiteTime s black=$_blackTime s',
    );
  }

  void dispose() => stopTimeUpdate();

  void _log(String message) {
    if (kDebugMode) debugPrint(message);
  }
}
