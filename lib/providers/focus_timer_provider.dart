import 'dart:async';
import 'package:flutter/material.dart';

class FocusTimerProvider extends ChangeNotifier {
  Timer? _timer;
  int _totalSeconds = 0; // Total duration set by user
  int _remainingSeconds = 0; // Countdown value
  bool _isRunning = false;
  bool _isActive = false; // True when duration is selected

  int get totalSeconds => _totalSeconds;
  int get remainingSeconds => _remainingSeconds;
  bool get isRunning => _isRunning;
  bool get isActive => _isActive; // Has duration been selected?

  String get formattedTime {
    final m = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void startPause() {
    if (!_isActive) return; // Can't start if duration not selected
    
    if (_isRunning) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
          notifyListeners();
          if (_remainingSeconds == 0) {
            _timer?.cancel();
            _isRunning = false;
            notifyListeners();
          }
        }
      });
    }
    _isRunning = !_isRunning;
    notifyListeners();
  }

  void reset() {
    _timer?.cancel();
    _remainingSeconds = _totalSeconds;
    _isRunning = false;
    notifyListeners();
  }

  // Set timer ke jumlah menit tertentu (untuk Pomodoro preset)
  // This ACTIVATES the timer
  void setMinutes(int minutes) {
    _timer?.cancel();
    _totalSeconds = minutes * 60;
    _remainingSeconds = minutes * 60;
    _isRunning = false;
    _isActive = true; // ✨ Timer is now active!
    notifyListeners();
  }

  // Deactivate timer (back to duration selection screen)
  void deactivate() {
    _timer?.cancel();
    _totalSeconds = 0;
    _remainingSeconds = 0;
    _isRunning = false;
    _isActive = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
