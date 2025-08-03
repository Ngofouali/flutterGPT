import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/chat_screen.dart'; // On importe l'écran de chat qu'on va créer

// La fonction main est le point d'entrée de l'application.
Future<void> main() async {
  // Assure que les widgets Flutter sont bien initialisés avant de faire quoi que ce soit.
  // C'est nécessaire car on utilise "await" avant "runApp".
  WidgetsFlutterBinding.ensureInitialized();

  // Charge les variables d'environnement depuis le fichier .env.
  // "await" met en pause l'exécution jusqu'à ce que le fichier soit lu.
  await dotenv.load(fileName: ".env");

  // Lance l'application en utilisant le widget MyApp.
  runApp(const MyApp());
}

// MyApp est le widget racine (le composant principal) de l'application.
class MyApp extends StatelessWidget {
  // Le constructeur du widget.
  const MyApp({super.key});

  // La méthode build est appelée par Flutter pour dessiner l'interface.
  @override
  Widget build(BuildContext context) {
    // MaterialApp est un widget de base qui configure de nombreux aspects
    // de l'application (navigation, thème, etc.).
    return MaterialApp(
      title: 'flutter_chatbot', // Titre de l'application

      // Thème visuel de l'application.
      theme: ThemeData(
        // On définit une palette de couleurs principales.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true, // Active le design Material 3 (plus moderne)
      ),

      // Cache la petite bannière "DEBUG" en haut à droite.
      debugShowCheckedModeBanner: false,

      // Définit l'écran d'accueil de l'application.
      // Ici, on utilise le widget ChatScreen que l'on va créer juste après.
      home: const ChatScreen(),
    );
  }
}