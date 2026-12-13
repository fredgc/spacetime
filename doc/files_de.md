---
title: Dateiverwaltung
---

Das linke Seitenmenü (über das Menü-Symbol) bietet Datei- und
Zwischenablageoptionen:

## 1. Dateioptionen

-   **Neu**: Leert die aktuelle Szene für eine leere Zeichenfläche.

-   **Öffnen**: Lädt eine Zeichnung aus **Zuletzt verwendet** (inkl.
    **Datei hochladen** und **Aus Zwischenablage laden**), **Lokale Daten**
    oder **Google Drive**.

-   **Speichern / Speichern unter**: Speichert die aktuelle Zeichnung lokal,
    in der Zwischenablage, als Download oder in Google Drive.

## 2. Zwischenablage

-   **In Zwischenablage kopieren**: Kopiert die Szene als JSON-Text oder als
    teilbare URL mit eingebetteten JSON-Daten.

-   **Aus Zwischenablage einfügen**: Lädt eine kopierte JSON-Zeichenkette oder
    eine teilbare URL aus der Zwischenablage.

## 3. Diagramme teilen & Links für den Unterricht {#sharing-links}

Lehrkräfte und Lernende können Diagramme direkt in Lehrplänen, Lernplattformen
(LMS) oder E-Mails teilen, ohne dass etwas installiert werden muss:

-   **Eigenständige teilbare URLs (Empfohlen für den Unterricht)**: Wählen Sie
    nach dem Erstellen eines Diagramms **Menü -> Datei -> Speichern -> URL
    kopieren** (oder **Speichern unter -> URL kopieren**). Dadurch wird ein
    direkter Link im Format `https://spacetime.gchouse.org/#/scene?json=...`
    kopiert, der das gesamte Diagramm enthält. Empfänger öffnen ihn sofort
    ohne Anmeldung oder Google-Drive-Berechtigung.

-   **Über Google Drive teilen**: Speichern Sie eine `.spacetime`-Datei in
    Google Drive und teilen Sie sie (z. B. *Jeder mit dem Link darf ansehen*).
    Öffnen Sie die Datei in [Google Drive](https://drive.google.com) per
    **Öffnen mit -> Spacetime Drawing Tool**, um Lesezugriff zu gewähren.

-   **Integrierte Tutorials**: Für geführte Lektionen (Gleichzeitigkeit,
    Zeitdilatation, Längenkontraktion, Zwillingsparadoxon) nutzen Sie **Menü
    -> Tutorials**.

## 4. Hochladen / Herunterladen

-   **Hochladen**: Über **Datei -> Öffnen -> Zuletzt verwendet -> Datei
    hochladen**.

-   **Herunterladen**: Über **Datei -> Speichern unter -> Zuletzt verwendet**.

## 5. Google Drive & ältere Dateien {#google-drive-setup}

Version 6 nutzt die eingeschränkte Google-Drive-Berechtigung (`drive.file`).
Spacetime hat nur Zugriff auf Dateien, die mit dieser Version erstellt oder
explizit über **Google Drive -> Öffnen mit -> Spacetime Drawing Tool**
geöffnet wurden.

### Probleme bei der Autorisierung (vor 6.4) {#troubleshooting}

Trennen Sie bei Problemen die alte App in **Google Drive -> Einstellungen ->
Apps verwalten**, verbinden Sie **Spacetime Drawing Tool** erneut und melden
Sie sich neu an. Bei zwei Einträgen wählen Sie das Symbol mit violettem
Hintergrund und grünem Text.

### Ältere Dateien laden (Version 5 und früher) {#version-5-files}

Dateien aus Version 5 werden beim Laden automatisch in das Version-6-Format
konvertiert. Falls Objekte zu klein erscheinen, öffnen Sie das rechte Menü,
wählen Sie **Ansicht** und klicken Sie auf **Szene einpassen**.
