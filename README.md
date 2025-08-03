<h1>Application ChatBot avec Flutter et ChatGPT</h1>
Ce projet est une application mobile de chatbot simple, développée avec le framework Flutter. Elle interagit directement avec l'API d'OpenAI pour fournir des réponses générées par le modèle GPT-3.5-Turbo. C'est un projet de base destiné à démontrer l'intégration d'une API externe dans une application Flutter et à servir de point de départ pour des fonctionnalités plus avancées.
<br/>
Ce projet a été réalisé dans le cadre du module de cours sur le développement mobile à l'ENSET-Maroc.
<br/>
<h2>📸 Ecran de chat</h2>
<img src="captures/ecran-chat2.png">
<br/>
<h2>✨ Fonctionnalités</h2>
<ul>
<li>Interface de chat simple et intuitive.</li>
<li>Interface de chat simple et intuitive.</li>
<li>Envoi de messages utilisateur à l'API d'OpenAI.</li>
<li>Réception et affichage des réponses de ChatGPT en temps réel.</li>
<li>Indicateur de chargement visuel pendant l'attente de la réponse de l'IA.</li>
<li>Gestion basique des erreurs de connexion ou d'API.</li>
</ul>
<br/>
<h2>🛠️ Outils et Technologies</h2>
<ul>
<li>Framework : Flutter</li>
<li>Langage : Dart</li>
<li>API : OpenAI API (modèle gpt-3.5-turbo)</li>
<li>Packages Flutter :
<ul>
<li>http: Pour effectuer les requêtes réseau vers l'API.</li>
<li>flutter_dotenv: Pour la gestion sécurisée des clés d'API via des variables d'environnement.</li>
</ul>
</li>
</ul>
<br/>
<h2>🚀 Mise en Route</h2>
Pour obtenir une copie du projet fonctionnelle sur votre machine locale à des fins de développement et de test.
<br/>
<h3>Prérequis</h3>
Avant de commencer, assurez-vous d'avoir les outils suivants installés :
<br/>
<ul>
<li>Flutter SDK (version 3.x.x ou supérieure)</li>
<li>Un éditeur de code comme VS Code ou Android Studio.</li>
<li>Une clé d'API OpenAI. A obtenir sur la plateforme OpenAI.</li>
</ul>
<h3>Installation</h3>
<ol>
<li>le dépôt</li>
<img src="captures/ecran-chat.png">
<img src="captures/clone-git.png">
<li>Installez les dépendances</li>
<img src="captures/dependance-install.png">
<li>Configurez votre clé d'API
<ul>
<li>À la racine du projet, créez un fichier nommé .env.</li>
<li>Ajoutez la ligne suivante dans ce fichier en remplaçant les pointillées par votre clé secrète OpenAI :</li>
<img src="captures/OPENAI_API.png">
</ul>
</li>
<li>Lancez l'application</li>
Connectez un appareil ou lancez un émulateur, puis exécutez la commande suivante :
<img src="captures/flutter-run.png">
</ol>
<h2>📂 Structure du Projet</h2>
<img src="captures/structure.png">

