import 'package:flutter/material.dart';

/// Widget untuk menampilkan statistik belajar
class StatisticsWidget extends StatelessWidget {
  final int totalMaterials;
  final int totalQuizzes;
  final double progressValue; // 0.0 - 1.0

  const StatisticsWidget({
    required this.totalMaterials,
    required this.totalQuizzes,
    this.progressValue = 0.4,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(Icons.bar_chart, color: Colors.blue, size: 24),
                SizedBox(width: 12),
                Text(
                  "Statistik Belajar",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),

            // Statistics Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                StatisticItem(
                  icon: Icons.menu_book,
                  label: "Materi",
                  value: totalMaterials.toString(),
                  color: Colors.blue,
                ),
                StatisticItem(
                  icon: Icons.quiz,
                  label: "Kuis",
                  value: totalQuizzes.toString(),
                  color: Colors.orange,
                ),
                StatisticItem(
                  icon: Icons.trending_up,
                  label: "Score",
                  value: "${(progressValue * 100).toStringAsFixed(0)}%",
                  color: Colors.green,
                ),
              ],
            ),

            SizedBox(height: 16),

            // Progress
            Text(
              "Progress Pembelajaran",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progressValue,
                minHeight: 8,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
              ),
            ),
            SizedBox(height: 8),
            Text(
              "${(progressValue * 100).toStringAsFixed(1)}% Selesai",
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget item untuk menampilkan statistik individual
class StatisticItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const StatisticItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 28, color: color),
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
