import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'models/material_item.dart';
import 'models/quiz.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/materials_list_screen.dart';
import 'screens/material_detail_screen.dart';
import 'screens/quiz_start_screen.dart';
import 'screens/quiz_question_screen.dart';
import 'screens/quiz_result_screen.dart';
import 'screens/focus_mode_screen.dart';
import 'screens/profile_screen.dart';
import 'utils/constants.dart';
import 'providers/focus_timer_provider.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(EduliteApp());
}

class AppState extends ChangeNotifier {
  List<MaterialItem> materials = [];
  List<Quiz> quizzes = [];

  // Load JSON dengan logging error supaya tidak silent fail (yang bikin loading muter)
  Future<void> loadInitialData() async {
    try {
      final s = await rootBundle.loadString(AppConstants.materialsPath);
      final list = json.decode(s) as List;
      materials = list.map((e) => MaterialItem.fromJson(e)).toList();
      print("📦 MATERIALS COUNT: ${materials.length}");
    } catch (e) {
      print("❌ ERROR LOAD MATERIALS: $e");
    }

    try {
      final s = await rootBundle.loadString(AppConstants.quizzesPath);
      final list = json.decode(s) as List;
      quizzes = list.map((e) => Quiz.fromJson(e)).toList();
      print("📦 QUIZZES COUNT: ${quizzes.length}");
    } catch (e) {
      print("❌ ERROR LOAD QUIZZES: $e");
    }

    notifyListeners();
  }


  MaterialItem getMaterialById(int id) =>
      materials.firstWhere((m) => m.id == id, orElse: () => materials.first);

  Quiz getQuizById(int id) =>
      quizzes.firstWhere((q) => q.id == id, orElse: () => quizzes.first);
}

class EduliteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => FocusTimerProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppConstants.appName,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: Color(0xFFF3F4F6),
        ),

        // layar pertama
        initialRoute: SplashScreen.routeName,

        // route dasar
        routes: {
          SplashScreen.routeName: (_) => SplashScreen(),
          LoginScreen.routeName: (_) => LoginScreen(),
          DashboardScreen.routeName: (_) => DashboardScreen(),
          MaterialsListScreen.routeName: (_) => MaterialsListScreen(),
        },

        // route yang butuh arguments
        onGenerateRoute: (settings) {
          if (settings.name == MaterialDetailScreen.routeName) {
            final args = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (_) => MaterialDetailScreen(materialId: args['id']),
            );
          }

          if (settings.name == QuizStartScreen.routeName) {
            final args = settings.arguments as Map<String, dynamic>?;
            return MaterialPageRoute(
              builder: (_) => QuizStartScreen(quizId: args?['id']),
            );
          }

          if (settings.name == QuizQuestionScreen.routeName) {
            final args = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (_) => QuizQuestionScreen(quizId: args['id'] ?? args['quizId']),
            );
          }

          if (settings.name == QuizResultScreen.routeName) {
            final args = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (_) => QuizResultScreen(
                score: args['score'],
                total: args['total'],
              ),
            );
          }

          if (settings.name == FocusModeScreen.routeName) {
            return MaterialPageRoute(builder: (_) => FocusModeScreen());
          }

          if (settings.name == ProfileScreen.routeName) {
            return MaterialPageRoute(builder: (_) => ProfileScreen());
          }

          return null;
        },
      ),
    );
  }
}
