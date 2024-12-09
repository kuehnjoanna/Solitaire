<!--- [![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/lf0EMZwr) --->
# Braid Solitaire

**Braid Solitaire** ist ein einzigartiges Kartenspiel, das klassische Solitaire-Mechanik mit flüssigen Kartentransitionen und modernen Animationen vereint. Der integrierte Spiel-Timer und umfassende Statistiken sorgen für den zusätzlichen Wettbewerb und zeigen persönliche Fortschritte. Dank der klaren, interaktiven Anleitung ist das Spiel auch für Einsteiger bestens geeignet – ideal für eine entspannte, aber dennoch spannende Solo-Kartenerfahrung.


## Design

<p>
  <img src="./img/screen1.png" width="400">
  <img src="./img/screen2.png" width="400">
</p>


## Features

- [x] Braid Solitaire Spiel
- [x] Undo und Restart
- [x] Local Notifications
- [x] End Animation
- [x] Beim jede spiel neue Card Background
- [x] Angenehmes UI 
- [x] Background Gradient Animation
- [x] Best Scores Board
- [x] Timer
- [x] Instructions


## Technischer Aufbau

#### Projektaufbau
MVVM Architektur mit GameViewModel fur spiel logic, NotificationViewModel fur local notifications sowohl auch ApiViewModel und Api Repository mit API anschlusserung.

#### Datenspeicherung
SwiftData um sowohl Zeit wie Schritte und somit beste Ergebnisse zu Speicher. User Defaults um progress nicht zu verlieren fall die App schliesst oder Handy leer geht. Bis auf Hintergrunde die von Api kommen braucht die app keine Internet Verbindung, somit ist sie jederzeit spielbar und nur Gerat Akku abhangig.  

#### API Calls
www.pixabay.com


## Ausblick
Ich habe vor die App in Kurze in AppStore zu veröffentlichen. Bevor das passiert werden folgende Themen in Betracht genommen. 

- [ ] Sounds/Musik hinzufügen
- [ ] UI anpassungen
