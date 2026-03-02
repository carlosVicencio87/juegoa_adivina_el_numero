import 'package:app_pruebas_inicio/models/nivel_configuracion.dart';
import 'package:app_pruebas_inicio/screens/game_screen.dart';
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ciclo de Vida App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      initialRoute: '/',
      routes: {
        '/':(context)=> const SplashScreen(),
        '/home':(context)=> const HomeScreen(),
           '/game': (context) {
      final config =
          ModalRoute.of(context)!.settings.arguments as GameConfig;
      return GameScreen(config: config);
    },
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    print("📌 initState → El widget fue creado");
}

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    print("📱 Estado de la app cambió → $state");


    switch (state) {
      case AppLifecycleState.resumed:
        print("▶️ APP EN PRIMER PLANO (resumed)");
        break;

      case AppLifecycleState.inactive:
        print("⏸ APP INACTIVA (inactive)");
        break;

      case AppLifecycleState.paused:
        print("🔙 APP EN SEGUNDO PLANO (paused)");
        break;

      case AppLifecycleState.detached:
        print("❌ APP DESCONECTADA (detached)");
        break;

      default:
        print("❓ Estado desconocido");
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    print("🧹 dispose → El widget se destruyó");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("🎨 build → Dibujando la interfaz");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ciclo de Vida App"),
      ),
      body: const Center(
        child: Text(
          "Observando ciclo de vida...\n"
          "Revisa la consola!",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
