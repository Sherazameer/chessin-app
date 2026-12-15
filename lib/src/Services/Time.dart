// lib/Services/Time.dart
// (was in src/Api/time_control_service.dart — WRONG place — moved here)
import 'dart:async';
import '../models/chess_models.dart';

class Time {
  Timer? _timer;
  int _whiteTime = 0;
  int _blackTime = 0;
  String? _activePlayer;

  void Function(int white, int black)? onUpdate;

  Time({this.onUpdate});

  int get whiteTime => _whiteTime;
  int get blackTime => _blackTime;

  void updateTimeDisplay(
    TimeState? state, {
    String? fallbackActivePlayer,
  }) {
    if (state == null) return;
    _whiteTime = state.whiteTime;
    _blackTime = state.blackTime;
    _activePlayer = state.activePlayer ?? fallbackActivePlayer;
    onUpdate?.call(_whiteTime, _blackTime);
  }

  void startTimeUpdate() {
    _timer?.cancel();
    if (_activePlayer == null) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_activePlayer == 'white') {
        _whiteTime = (_whiteTime - 1).clamp(0, 999999);
      } else if (_activePlayer == 'black') {
        _blackTime = (_blackTime - 1).clamp(0, 999999);
      }
      onUpdate?.call(_whiteTime, _blackTime);
    });
  }

  void stopTimeUpdate() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() => stopTimeUpdate();
}
