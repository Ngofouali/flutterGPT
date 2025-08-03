// lib/screens/chat_screen.dart

import 'package:flutter/material.dart';
import '../api_service.dart'; // On importe notre communicateur API.

// C'est un simple modèle de données pour rendre notre code plus clair.
// Chaque objet ChatMessage représentera une bulle dans le chat.
class ChatMessage {
  final String text;
  final bool isUser; // Vrai si le message vient de l'utilisateur, faux si c'est le bot.

  ChatMessage({required this.text, required this.isUser});
}

// L'écran de chat est un "StatefulWidget" car son contenu (la liste de messages)
// va changer au fil du temps.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // Un contrôleur pour le champ de texte, pour lire et effacer son contenu.
  final TextEditingController _controller = TextEditingController();

  // La liste qui stockera toute notre conversation.
  final List<ChatMessage> _messages = [];

  // Une instance de notre service API pour envoyer des messages.
  final ApiService _apiService = ApiService();

  // Un booléen pour savoir si on est en train d'attendre une réponse de l'IA.
  bool _isLoading = false;

  // La fonction qui est appelée lorsque l'utilisateur appuie sur le bouton "Envoyer".
  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return; // Ne rien faire si le message est vide.

    // Efface le champ de texte.
    _controller.clear();

    // Met à jour l'interface pour afficher immédiatement le message de l'utilisateur.
    setState(() {
      _messages.insert(0, ChatMessage(text: text, isUser: true));
      _isLoading = true; // Affiche l'indicateur de chargement.
    });

    try {
      // Envoie le message à l'API et attend la réponse.
      final response = await _apiService.sendMessage(text);

      // Met à jour l'interface avec la réponse du bot.
      setState(() {
        _messages.insert(0, ChatMessage(text: response, isUser: false));
      });
    } catch (e) {
      // En cas d'erreur (gérée dans ApiService), on affiche un message d'erreur.
      setState(() {
        _messages.insert(0, ChatMessage(text: 'Erreur: Impossible de recevoir une réponse.', isUser: false));
      });
    } finally {
      // Ce bloc s'exécute toujours, que la requête ait réussi ou échoué.
      setState(() {
        _isLoading = false; // Cache l'indicateur de chargement.
      });
    }
  }

  // La méthode build qui dessine l'interface de l'écran.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FlutterGPT'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // La liste des messages prend toute la place disponible.
          Expanded(
            child: ListView.builder(
              reverse: true, // Affiche la liste en partant du bas, comme un chat.
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _buildMessageBubble(message);
              },
            ),
          ),

          // Affiche l'indicateur de chargement si _isLoading est vrai.
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),

          // La zone de saisie en bas de l'écran.
          _buildInputArea(),
        ],
      ),
    );
  }

  // Un widget pour construire la zone de saisie.
  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration.collapsed(
                hintText: 'Envoyer un message...',
              ),
              // Permet aussi d'envoyer en appuyant sur "Entrée" sur un clavier physique.
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: _sendMessage, // Appelle notre fonction d'envoi.
          ),
        ],
      ),
    );
  }

  // Un widget pour construire chaque bulle de message.
  Widget _buildMessageBubble(ChatMessage message) {
    // Aligne la bulle à droite si c'est l'utilisateur, à gauche si c'est le bot.
    final alignment = message.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final color = message.isUser ? Colors.blue[100] : Colors.grey[200];

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Text(message.text),
          ),
        ],
      ),
    );
  }
}