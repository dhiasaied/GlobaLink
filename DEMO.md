# GlobaLink - Application de Rencontres Multilingue 🌍

## 🎯 Vue d'ensemble

GlobaLink est une application mobile de rencontres et de socialisation multilingue développée entièrement en Flutter. L'application combine la logique de Tinder (swipe, Super Like, Spotlight), l'approche linguistique de HelloTalk (échanges basés sur les langues) et des fonctionnalités de réseau social (amis, fil d'actualité vibe).

## ✨ Fonctionnalités Principales

### 🚀 Parcours Utilisateur
1. **Écran Splash animé** - Logo et slogan avec animations fluides
2. **Authentification Google** - Connexion simplifiée sans formulaire
3. **Géolocalisation** - "Où es-tu ?" pour découvrir des profils à proximité
4. **Navigation principale** - 5 onglets avec interface moderne

### 📱 Interface Utilisateur

#### Onglet Discuter
- Conversations avec filtres par statut (actives, archivées, bloquées)
- Système de favoris
- Recherche dans les conversations
- Module de traduction intégré

#### Onglet Spotlight
- Profils mis en avant avec animations
- Super Likes reçus
- Interface de glisser-déposer
- Système de mise en avant premium

#### Onglet Swipe (Principal)
- Pile de profils avec système de swipe
- Actions : Like, Pass, Super Like
- Profils détaillés avec informations complètes
- Filtres de découverte avancés

#### Onglet Amis
- Demandes d'amitié en attente
- Gestion des amitiés
- Système d'acceptation/refus
- Profils d'amis avec actions

#### Onglet Mon Profil
- Édition complète du profil
- Score de complétude
- Gestion des langues, hobbies, musique
- Liens vers réseaux sociaux
- Paramètres de sécurité et confidentialité

### 🎯 Système de Découverte

#### Filtres de Base (Gratuits)
- Genre recherché (sélection multiple)
- Tranche d'âge via curseur
- Distance ajustable
- Vibe et mode d'échange linguistique
- Langues parlées/apprises

#### Filtres Premium (Payants)
- Tranche d'âge étendue
- Filtrage par pays
- Utilisateurs vérifiés uniquement
- Exclusion de certains pays
- Fonctionnalités avancées

### 💎 Modèle Freemium

#### Spotlight Module
- 1 Super Like gratuit
- Déblocage complet à partir de 100$
- Mise en avant des profils

#### Ad-Free Option
- Suppression des publicités pour 99$
- Expérience utilisateur améliorée

#### Plan Premium Global
- Accès à toutes les fonctionnalités
- Filtres étendus
- Super Likes illimités

### 🔧 Paramètres et Sécurité

#### Gestion du Compte
- Mode invisible ("Me montrer dans les swipes")
- Vérification de compte
- Suspension temporaire
- Déconnexion sécurisée

#### Notifications
- Contrôles des notifications push
- Personnalisation des alertes
- Gestion des préférences

#### Sécurité
- Signalement d'utilisateurs
- Conseils de sécurité
- Protection des données
- Respect de la vie privée

## 🛠️ Architecture Technique

### Technologies Utilisées
- **Flutter** - Framework de développement mobile
- **Google Sign-In** - Authentification utilisateur
- **Geolocator** - Services de géolocalisation
- **Provider** - Gestion d'état
- **Google Fonts** - Typographie moderne
- **Lottie** - Animations avancées
- **Card Swiper** - Interface de swipe

### Structure du Projet
```
lib/
├── constants/          # Constantes et configuration
├── models/            # Modèles de données
├── screens/           # Écrans de l'application
├── widgets/           # Composants réutilisables
├── services/          # Services et API
└── utils/             # Utilitaires
```

### Modèles de Données
- **User** - Profil utilisateur complet
- **Profile** - Informations détaillées
- **Chat** - Conversations et messages
- **Match** - Système de matching
- **Friendship** - Gestion des amitiés
- **DiscoveryFilters** - Filtres de découverte

## 🎨 Design System

### Palette de Couleurs
- **Primary** : Indigo (#6366F1)
- **Secondary** : Pink (#EC4899)
- **Accent** : Emerald (#10B981)
- **Background** : Gris clair (#F8FAFC)
- **Surface** : Blanc (#FFFFFF)

### Typographie
- **Police** : Google Fonts (Inter)
- **Hiérarchie** : Heading1, Heading2, Heading3, Body, Caption
- **Poids** : Normal, Medium, SemiBold, Bold

### Composants
- **Material Design 3** - Composants modernes
- **Animations fluides** - Transitions et micro-interactions
- **Responsive** - Adaptation à toutes les tailles d'écran

## 📱 Exemple de Profil Utilisateur

**Dhia (28 ans)**
- **Score de complétude** : 90%
- **Super Like reçu** ✅
- **Bio multilingue** avec liens TikTok
- **Langues** : Arabe (natif), Anglais (apprentissage)
- **Genres musicaux** : Electronic, Hip-Hop, Jazz, World Music
- **Activités** : Programmation, Voyage, Photographie, Musique
- **Préférences alimentaires** : Méditerranéen, Asiatique, Street Food
- **Réseaux sociaux** : TikTok @Devdhia, Instagram @DhiaEddineSaied

## 🌟 Points Forts

### Innovation
- **Sans base de données** - Aucun stockage local de données sensibles
- **Multilingue** - Support de multiples langues et échanges linguistiques
- **Géolocalisé** - Découverte basée sur la proximité
- **Culture pop** - Intégration des réseaux sociaux et tendances

### Expérience Utilisateur
- **Interface moderne** - Design cohérent et intuitif
- **Animations fluides** - Transitions et micro-interactions
- **Navigation intuitive** - 5 onglets bien organisés
- **Personnalisation** - Profils détaillés et filtres avancés

### Monétisation
- **Modèle freemium** - Fonctionnalités gratuites et premium
- **Spotlight** - Mise en avant des profils
- **Ad-Free** - Suppression des publicités
- **Plan premium** - Accès complet aux fonctionnalités

## 🚀 Déploiement

### Prérequis
- Flutter SDK 3.6.1+
- Android Studio / Xcode
- Compte Google Cloud Platform
- Configuration des services de géolocalisation

### Installation
1. Clonez le repository
2. Installez les dépendances : `flutter pub get`
3. Configurez Google Sign-In
4. Lancez l'application : `flutter run`

### Configuration
- **Android** : Permissions de géolocalisation dans AndroidManifest.xml
- **iOS** : Descriptions d'usage dans Info.plist
- **Google Sign-In** : Configuration des services

## 📈 Roadmap

### Phase 1 (Actuelle)
- ✅ Interface de base avec 5 onglets
- ✅ Système de swipe et matching
- ✅ Profils utilisateur complets
- ✅ Authentification Google

### Phase 2 (Prochaine)
- 🔄 Système de chat en temps réel
- 🔄 Notifications push
- 🔄 Système de paiement
- 🔄 Modération et sécurité

### Phase 3 (Future)
- 🔄 Intelligence artificielle pour matching
- 🔄 Réalité augmentée
- 🔄 Intégration blockchain
- 🔄 Expansion internationale

## 🤝 Contribution

Les contributions sont les bienvenues ! L'application est développée avec Flutter et suit les meilleures pratiques de développement mobile.

### Comment contribuer
1. Fork le projet
2. Créez une branche pour votre fonctionnalité
3. Committez vos changements
4. Poussez vers la branche
5. Ouvrez une Pull Request

## 📞 Support

Pour toute question ou suggestion :
- **Email** : support@globalink.app
- **GitHub** : Issues et Discussions
- **Documentation** : Wiki du projet

---

**Made with ❤ by the GlobaLink team**

*GlobaLink - Connectez-vous au monde* 🌍
