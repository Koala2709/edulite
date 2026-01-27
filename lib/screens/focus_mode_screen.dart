import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/focus_timer_provider.dart';

class FocusModeScreen extends StatelessWidget {
  static const routeName = '/focus';

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Mode Fokus")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),

              // ✨ NEW: Pomodoro Preset Buttons
              Text(
                "Pilih Durasi Fokus",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _PresetButton(
                      minutes: 5,
                      label: "5 min",
                      onTap: () => timer.setMinutes(5),
                    ),
                    SizedBox(width: 12),
                    _PresetButton(
                      minutes: 15,
                      label: "15 min",
                      onTap: () => timer.setMinutes(15),
                    ),
                    SizedBox(width: 12),
                    _PresetButton(
                      minutes: 25,
                      label: "25 min\n(Pomodoro)",
                      onTap: () => timer.setMinutes(25),
                      isHighlight: true,
                    ),
                    SizedBox(width: 12),
                    _PresetButton(
                      minutes: 45,
                      label: "45 min",
                      onTap: () => timer.setMinutes(45),
                    ),
                    SizedBox(width: 12),
                    _PresetButton(
                      minutes: 60,
                      label: "60 min",
                      onTap: () => timer.setMinutes(60),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              // Timer Display
              Container(
                padding: EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "⏱️ Waktu Fokus",
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    SizedBox(height: 12),
                    Text(
                      timer.formattedTime,
                      style: TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              // Control Buttons - Only show if duration selected
              if (timer.isActive)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: timer.startPause,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        backgroundColor: timer.isRunning ? Colors.orange : Colors.green,
                      ),
                      icon: Icon(timer.isRunning ? Icons.pause : Icons.play_arrow),
                      label: Text(
                        timer.isRunning ? "Pause" : "Start",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: timer.reset,
                      icon: Icon(Icons.refresh),
                      label: Text("Reset"),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                    ),
                  ],
                )
              else
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.amber[300]!),
                  ),
                  child: Text(
                    "👆 Pilih durasi fokus untuk memulai",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ),

              SizedBox(height: 30),

              // Info
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "💡 Tips Fokus",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "• Matikan notifikasi dari HP\n"
                      "• Tutup aplikasi yang tidak perlu\n"
                      "• Minum air putih sebelum fokus\n"
                      "• Gunakan teknik Pomodoro (25 menit fokus)",
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ✨ NEW: Preset Button Widget
class _PresetButton extends StatelessWidget {
  final int minutes;
  final String label;
  final VoidCallback onTap;
  final bool isHighlight;

  const _PresetButton({
    required this.minutes,
    required this.label,
    required this.onTap,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isHighlight ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isHighlight ? Colors.blue : Colors.grey[300]!,
            width: isHighlight ? 2 : 1,
          ),
          boxShadow: isHighlight
              ? [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Column(
          children: [
            Text(
              "$minutes",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isHighlight ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                color: isHighlight ? Colors.white : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
