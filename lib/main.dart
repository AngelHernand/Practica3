import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:camera/camera.dart';
import 'providers/app_state.dart';
import 'screens/home_screen.dart';
import 'themes/app_themes.dart';

List<CameraDescription> cameras = [];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    cameras = await availableCameras();
  } catch (e) {
    print('Error al obtener las cámaras: $e');
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
      ],
      child: Consumer<AppState>(
        builder: (context, appState, child) {
          return MaterialApp(
            title: 'Cámara y Audio App',
            debugShowCheckedModeBanner: false,
            theme: appState.isDarkMode 
                ? AppThemes.darkTheme(appState.currentThemeColor)
                : AppThemes.lightTheme(appState.currentThemeColor),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
