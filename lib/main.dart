import 'dart:async';
import 'dart:ui'; // ← Necesario para ImageFilter.blur
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Duración configurable del Splash.
/// Recomendado: segundos (p. ej., 3–5 s).
/// Si quieres "unos minutos", cambia a Duration(minutes: 2)
const Duration kSplashDuration = Duration(minutes: 2); // <- opción en minutos

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diseño de aplicaciones móviles',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      // Ruta inicial: Splash
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        MainPage.routeName: (_) => const MainPage(),
      },
    );
  }
}

/// Splash / Home Screen animado con imagen de fondo
class SplashScreen extends StatefulWidget {
  static const routeName = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeIn;
  late final Animation<double> _scaleIn;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Animaciones: Fade + Scale
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _scaleIn = Tween<double>(begin: 0.95, end: 1.0).animate(_controller);

    // Timer para navegar al main
    _timer = Timer(kSplashDuration, () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(MainPage.routeName);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Extiende contenido bajo status bar
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Imagen de fondo original
          Image.asset(
            'assets/images/bg.jpg',
            fit: BoxFit.cover,
          ),

          // Aplicar difuminado (blur)
          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 5.0, // ← intensidad horizontal del blur
              sigmaY: 5.0, // ← intensidad vertical del blur
            ),
            child: Container(
              color: Colors.black.withOpacity(0.2), // oscurece un poco el fondo
            ),
          ),

          // Capa de degradado para mejorar legibilidad del texto
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black45, Colors.transparent, Colors.black45],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Contenido centrado con animación
          FadeTransition(
            opacity: _fadeIn,
            child: ScaleTransition(
              scale: _scaleIn,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Nombre de la app
                      Text(
                        'Diseño de aplicaciones móviles',
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              color: Colors.white, // color negro
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                      ),
                      const SizedBox(height: 12),

                      // Mensaje de bienvenida
                      Text(
                        '¡Bienvenido! Explora los widgets y la UI en Flutter.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                              color: Colors.white70, // color negro suave
                              fontWeight: FontWeight.w500,
                            ),
                      ),

                      const SizedBox(height: 28),

                      // Indicador sutil de progreso
                      const _PillProgress(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Indicador de progreso tipo "pill" (estético)
class _PillProgress extends StatelessWidget {
  const _PillProgress();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.15),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.black26),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 18,
              height: 18,
              child:
                  CircularProgressIndicator(strokeWidth: 2.4, color: Colors.black),
            ),
            SizedBox(width: 10),
            Text('Cargando...',
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

/// Main de la app (pantalla principal)
class MainPage extends StatelessWidget {
  static const routeName = '/main';
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              // Materia
              Text(
                'Materia: Diseño de aplicaciones móviles',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),

              // Unidad o tema
              Text(
                '3.5. Home screen',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 20),

              // Asesora
              Text(
                'Asesora: Lotzy Beatriz Fonseca Chiu',
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 8),

              // Alumno
              Text(
                'Alumno: Eduardo Ceja Robles',
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 8),

              // Fecha
              Text(
                'Fecha: 03/11/2025',
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),
              SizedBox(height: 30),

              // Texto "Hello World"
              Text(
                'Hello World',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}