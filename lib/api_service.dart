import 'dart:convert'; // Pour encoder/décoder le format JSON.
import 'package:flutter_dotenv/flutter_dotenv.dart'; // Pour accéder à notre clé d'API.
import 'package:http/http.dart' as http; // Pour faire des requêtes sur Internet.

class ApiService {
  // L'URL de base pour l'API de chat d'OpenAI.
  static const String _apiUrl = 'https://api.openai.com/v1/chat/completions';

  // Récupère la clé d'API depuis les variables d'environnement chargées au démarrage.
  // Le '!' à la fin signifie : "Je suis certain que cette valeur n'est pas nulle".
  final String _apiKey = dotenv.env['OPENAI_API_KEY']!;

  // La fonction principale de cette classe.
  // Elle est "async" car une requête réseau prend du temps.
  // Elle prend le message de l'utilisateur en entrée et promet de retourner
  // la réponse de l'IA sous forme de String.
  Future<String> sendMessage(String message) async {
    try {
      // On prépare la requête HTTP de type POST.
      final response = await http.post(
        Uri.parse(_apiUrl), // L'adresse du destinataire.

        // Les "headers" sont des métadonnées sur notre requête.
        // C'est ici qu'on prouve notre identité.
        headers: {
          'Content-Type': 'application/json', // On précise qu'on envoie du JSON.
          'Authorization': 'Bearer $_apiKey', // C'est notre laissez-passer, la clé d'API.
        },

        // Le "body" est le contenu de notre message.
        // On le transforme en une chaîne de caractères au format JSON.
        body: jsonEncode({
          'model': 'gpt-3.5-turbo', // Le modèle d'IA qu'on veut utiliser.
          'messages': [
            {'role': 'user', 'content': message}, // On envoie le message de l'utilisateur.
          ],
          'temperature': 0.7, // Contrôle le degré de "créativité" de la réponse.
        }),
      );

      // On vérifie si la requête a réussi.
      // Un code de statut 200 signifie "OK".
      if (response.statusCode == 200) {
        // La réponse de l'API est aussi en JSON, il faut la décoder.
        // On utilise utf8.decode pour bien gérer les caractères spéciaux (accents, etc.).
        final jsonResponse = jsonDecode(utf8.decode(response.bodyBytes));

        // On navigue dans la structure de la réponse pour extraire le texte.
        // Le chemin est : choices -> le premier élément ([0]) -> message -> content.
        return jsonResponse['choices'][0]['message']['content'].trim();
      } else {
        // Si le statut n'est pas 200, c'est qu'il y a eu une erreur.
        // On affiche les détails de l'erreur dans la console pour le débogage.
        print('Erreur API: ${response.statusCode}');
        print('Détails: ${response.body}');
        return 'Désolé, une erreur est survenue (Code: ${response.statusCode}).';
      }
    } catch (e) {
      // Ce bloc "catch" attrape les erreurs qui ne sont pas des erreurs API,
      // comme un problème de connexion Internet.
      print('Erreur de connexion: $e');
      return 'Impossible de se connecter au service. Vérifiez votre connexion internet.';
    }
  }
}