import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'services/gemini_service.dart';
import 'viewmodels/detective_provider.dart';
import 'views/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();

  final geminiService = GeminiService(dotenv.env['GEMINI_API_KEY']!);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DetectiveProvider(geminiService)),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Detective",
        home: HomeScreen(),
      ),
    ),
  );
}
