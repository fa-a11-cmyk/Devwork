# DevWork

Une application mobile Flutter pour la recherche d'emploi avec backend Laravel.

## Description

DevWork est une plateforme mobile qui connecte les candidats et les entreprises pour faciliter la recherche d'emploi et le recrutement.

## Structure du projet

- **Frontend** : Application Flutter (interface mobile)
- **Backend** : API Laravel (dans le dossier `dev_work_back/devwork`)

## Fonctionnalités

- Authentification utilisateur
- Profils candidats et entreprises
- Publication et recherche d'offres d'emploi
- Système de notifications
- Chat intégré
- Interface d'administration

## Installation

### Frontend Flutter
```bash
flutter pub get
flutter run
```

### Backend Laravel
```bash
cd dev_work_back/devwork
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan serve
```
