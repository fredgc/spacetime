---
title: Gestion des Fichiers
---

Le tiroir de gauche (accessible via l'icône Menu) propose les options de
fichiers et de presse-papiers :

## 1. Options de Fichier

-   **Nouveau** : Efface la scène actuelle pour repartir d'un canevas vide.

-   **Ouvrir** : Charge un dessin depuis **Récents** (y compris **Importer un
    fichier** et **Charger depuis le presse-papiers**), **Données locales** ou
    **Google Drive**.

-   **Enregistrer / Enregistrer sous** : Sauvegarde le dessin localement, dans
    le presse-papiers, par téléchargement ou sur Google Drive.

## 2. Intégration du Presse-papiers

-   **Copier dans le presse-papiers** : Copie la scène en JSON brut ou sous
    forme d'URL partageable contenant les données JSON encodées.

-   **Coller depuis le presse-papiers** : Charge une chaîne JSON ou une URL
    partageable depuis le presse-papiers.

## 3. Partager des Diagrammes & Liens pour la Classe {#sharing-links}

Les enseignants et étudiants peuvent partager des diagrammes directement dans
un syllabus, une plateforme de cours (LMS) ou un e-mail sans rien installer :

-   **URL partageables autonomes (Recommandé en classe)** : Après avoir créé
    un diagramme, choisissez **Menu -> Fichier -> Enregistrer -> Copier
    l'URL** (ou **Enregistrer sous -> Copier l'URL**). Cela copie un lien
    direct `https://spacetime.gchouse.org/#/scene?json=...` contenant tout le
    diagramme. Les destinataires l'ouvrent immédiatement sans connexion ni
    autorisation Google Drive.

-   **Partage via Google Drive** : Enregistrez un fichier `.spacetime` sur
    Google Drive et partagez-le (par ex. *Tous les utilisateurs disposant du
    lien*). Les étudiants doivent l'ouvrir dans [Google
    Drive](https://drive.google.com) via **Ouvrir avec -> Spacetime Drawing
    Tool** pour accorder l'accès à l'application.

-   **Tutoriels intégrés** : Pour des leçons guidées (simultanéité, dilatation
    du temps, contraction des longueurs, paradoxe des jumeaux), dirigez les
    étudiants vers **Menu -> Tutoriels**.

## 4. Importer / Télécharger

-   **Importer** : Via **Fichier -> Ouvrir -> Récents -> Importer un
    fichier**.

-   **Télécharger** : Via **Fichier -> Enregistrer sous -> Récents**.

## 5. Google Drive et Anciens Fichiers {#google-drive-setup}

La version 6 utilise l'autorisation limitée par fichier (`drive.file`).
Spacetime n'accède qu'aux fichiers créés par cette version ou ouverts
explicitement via **Google Drive -> Ouvrir avec -> Spacetime Drawing Tool**.

### Dépannage de l'Autorisation (avant 6.4) {#troubleshooting}

En cas de problème, déconnectez l'application dans **Google Drive ->
Paramètres -> Gérer les applications**, reconnectez **Spacetime Drawing Tool**
et reconnectez-vous. Si deux icônes apparaissent, utilisez celle à fond violet
et texte vert.

### Anciens Fichiers (Version 5 et antérieures) {#version-5-files}

Les fichiers de la version 5 sont convertis automatiquement au chargement. Si
les objets paraissent trop petits, ouvrez le menu droit, sélectionnez **Vue**
et cliquez sur **Ajuster la scène**.
