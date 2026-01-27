import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import 'materials_list_screen.dart';
import 'quiz_start_screen.dart';
import 'focus_mode_screen.dart';
import 'profile_screen.dart';
// import '../models/material_item.dart';
// import '../models/quiz.dart';
import '../widgets/focus_timer_bubble.dart';
import '../widgets/statistics_widget.dart';


class DashboardScreen extends StatefulWidget {
  static const routeName = '/dashboard';
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
  }


  @override
Widget build(BuildContext context) {
  final appState = Provider.of<AppState>(context);
  final materials = appState.materials;
  final quizzes = appState.quizzes;

  return Scaffold(
    appBar: AppBar(
      title: Text("EduLite"),
      actions: [
        IconButton(
          icon: Icon(Icons.person),
          onPressed: () => Navigator.pushNamed(context, ProfileScreen.routeName),
        )
      ],
    ),

    body: Stack(
      children: [
        // ===== ISI DASHBOARD =====
        Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Halo, selamat belajar!",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),

                // ✨ NEW: Statistics Widget
                StatisticsWidget(
                  totalMaterials: materials.length,
                  totalQuizzes: quizzes.length,
                  progressValue: 0.45,
                ),

                SizedBox(height: 16),

                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 3 / 2,
                  children: [
                    _MenuCard(
                      title: "Materi",
                      icon: Icons.menu_book,
                      onTap: () => Navigator.pushNamed(
                          context, MaterialsListScreen.routeName),
                    ),
                    _MenuCard(
                      title: "Kuis",
                      icon: Icons.quiz,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          QuizStartScreen.routeName,
                        );
                      },
                    ),
                    _MenuCard(
                      title: "Mode Fokus",
                      icon: Icons.timer,
                      onTap: () => Navigator.pushNamed(
                          context, FocusModeScreen.routeName),
                    ),
                    _MenuCard(
                      title: "Profil",
                      icon: Icons.person,
                      onTap: () => Navigator.pushNamed(
                          context, ProfileScreen.routeName),
                    ),
                  ],
                ),

                SizedBox(height: 12),

                Text("Rekomendasi",
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),

                SizedBox(
                  height: 120,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: materials.length,
                    separatorBuilder: (_, __) => SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      final m = materials[i];
                      return GestureDetector(
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/material_detail',
                          arguments: {'id': m.id},
                        ),
                        child: SizedBox(
                          width: 220,
                          child: Card(
                            child: Padding(
                              padding: EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(m.title,
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(height: 6),
                                  Expanded(
                                    child: Text(
                                      m.content,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 80), // jarak biar ga ketutup bubble
              ],
            ),
          ),
        ),

        // ===== BUBBLE TIMER =====
        Positioned(
          bottom: 16,
          right: 16,
          child: FocusTimerBubble(),
      ),

      ],
    ),
  );
}
}

class _MenuCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  const _MenuCard({required this.title, required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        child: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 36, color: Colors.blue),
            SizedBox(height: 8),
            Text(title),
          ]),
        ),
      ),
    );
  }
}
