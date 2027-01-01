![Fury's Character Toolset](docs/images/banner.png)

# Fury's Character Toolset

Früher Fury's Character Tracker. Der Ordner in AddOns heißt weiterhin `FurysCharacterTracker`.

[English](README.md) | **Deutsch** | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Website:** Anleitungen, Videos und Neuigkeiten. [toolset.furyous.me](https://toolset.furyous.me/addons/character.html) (Englisch)

*Maschinelle Übersetzung des englischen README. Bei Abweichungen gilt das englische Original. Das Addon zeigt seine Texte in der Sprache deines Spielclients.*

**KI-Hinweis:** Der Code dieses Addons wurde mit Hilfe von KI geschrieben, nach meinen Entwürfen und Vorgaben. Ich teste jede Version im Spiel mit meinen eigenen Charakteren, bevor sie erscheint, und pflege es selbst.

<!-- md-only -->
**Jeder Charakter auf all deinen Accounts, an einem Ort.**
<!-- /md-only -->

Dieses Addon bringt alle deine Charaktere auf eine große Tafel. Du siehst, wer heute noch Schriebe zu erledigen hat, wessen Analyse fertig ist, wie viel Gold jeder hat, welche Fertigkeitslinien maximal sind, und vieles mehr. Du musst dich nicht auf jedem Charakter einloggen, um nachzusehen. Es liest alles direkt aus dem Spiel, von selbst.

**Video-Anleitung:** Sieh in meinem Video, wie alles funktioniert. [Auf YouTube ansehen](https://youtube.com/live/-1_m0ytWAD0) (Englisch).

## Was du brauchst

Du brauchst drei kleine Bibliotheken. Sie sind kostenlos, und ohne sie lädt das Addon nicht. Suche in Minion nach jeder einzelnen und installiere sie.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (Version 43 oder neuer). Sie erstellt die Einstellungsseite.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.29.08 oder neuer). Sie enthält das Aussehen, die Pop-ups und die Einstellungsfenster, die alle Fury-Addons teilen.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 oder neuer), von votan, Sharlikran und Dack. Sie verteilt die Arbeit des Addons, damit dein Spiel flüssig bleibt.

Das Addon ist für Tastatur und Maus gemacht. Für den Gamepad-Modus ist es weder gebaut noch getestet.

## Deine ersten fünf Minuten

1. Installiere das Addon und die drei Bibliotheken, dann starte das Spiel.
2. Logge dich auf einem deiner Charaktere ein.
3. Gib `/fct` im Chat ein und drücke Enter. Die Tafel öffnet sich.
4. Beim ersten Mal öffnet sich auch die Anleitung **Hier starten**. Folge ihr. Sie dauert etwa zwei Minuten.
5. Logge dich jetzt einmal auf jedem deiner anderen Charaktere ein. Ein paar Sekunden auf jedem reichen. Sie erscheinen auf der Tafel.

Das ist alles. Ab jetzt aktualisiert sich die Tafel von selbst, während du spielst.

## Die Anleitung „Hier starten“

Hier starten ist eine kurze Anleitung mit den echten Schaltern des Addons. Was du in der Anleitung einstellst, ist wirklich eingestellt. Sie hat 6 Schritte und dauert etwa 2 Minuten.

- Sie öffnet sich von selbst, wenn du die Tafel zum ersten Mal öffnest.
- **Zurück**, **Weiter** und **Überspringen** sind unten. **Überspringen** schließt die Anleitung für immer, das X nur für jetzt. Klicke einen Punkt an, um zu einem Schritt zu springen.
- Nichts schaltet sich von selbst ein. Manche Schalter sind als **(empfohlen)** markiert, als guter erster Versuch, aber jeder bleibt aus, bis du ihn anklickst.
- Der letzte Schritt zeigt, was an und was aus ist.
- Der erste und der letzte Schritt haben einen Knopf für das Einführungsvideo.
- Noch einmal? Klicke **Hier starten** in der Titelleiste der Tafel, oder gib `/fct start` ein.

Die 6 Schritte:

1. **Willkommen bei Fury's Character Toolset**: Alle deine Charaktere auf einer Tafel. Sieh, wer noch Schriebe offen hat und wessen Analyse fertig ist.
2. **Öffnen und füllen**: Die Tafel ist das Fenster mit allen deinen Charakteren.
3. **Was ist heute noch zu tun?**: Das beantwortet der Reiter Täglich. Jede Zeile ist ein Charakter.
4. **Lesen, sortieren, anpassen**: Farben sagen dir, was fertig ist. Mit ein, zwei Klicks findest du, was du brauchst.
5. **Lass es dir Bescheid sagen**: Das Addon kann eine Chatzeile schreiben, wenn etwas fertig ist.
6. **Alles bereit**: Gut gemacht. Das hast du eingeschaltet.

## So öffnest du die Tafel

- Gib `/fct` ein und drücke Enter.
- Oder lege eine Taste fest: Drücke Esc, klicke **Steuerung**, dann **Fury's Addons**. Unter **Fury's Character Toolset** klicke das leere Feld neben der Tafel und drücke eine Taste. Dort kannst du auch Tasten für die Prahlkarte und die Analysetimer festlegen.
- Gib `/fct` gefolgt von einem Reiternamen ein, um diesen Reiter direkt zu öffnen, zum Beispiel `/fct daily` oder `/fct wallet`.

## So liest du die Tafel

Jede Zeile ist ein Charakter. Jeder Reiter oben ist ein anderes Thema.

- **Violette Kachel**: maximal. Dort gibt es nichts mehr zu tun.
- **Balken hinter einer Zahl**: wie weit es ist. Ein langer Balken heißt fast fertig.
- **Blasser Strich**: noch nicht begonnen.
- **Blau**: etwas, das du selbst gewählt hast, wie eine Rolle.
- **Bernstein**: etwas wartet auf dich, wie eine fertige Analyse.

Was du noch tun kannst:

- Halte die Maus über eine Zelle, einen Spaltentitel, einen Reiter oder einen Knopf. Ein kleines Feld erscheint und erklärt es.
- Klicke einen Spaltentitel, um danach zu sortieren. Klicke erneut, um die Reihenfolge umzukehren. Ein dritter Klick stellt deine eigene Reihenfolge wieder her.
- Klicke den Namen eines Charakters, um alles zu sehen, was über ihn gespeichert ist.
- Rechtsklicke eine Zeile für ihr Menü: Details, nach oben oder nach unten, eine Notiz hinzufügen, für Discord kopieren oder entfernen.
- Die unterste Zeile zählt, wie viele Charaktere jede Spalte maximiert haben. Auf Geldbörse & CP und Fortschritt zählt sie alles zusammen.
- Blasse Zeilen unten sind Charaktere, die noch nicht gelesen wurden. Logge dich einmal auf ihnen ein.
- Tippe in das Feld **Suchen** unter der Tafel, um nur die passenden Zeilen zu zeigen: ein Name oder irgendetwas, das eine Spalte auf diesem Reiter zeigt.
- Ziehe am Rand der Tafel, um sie größer oder kleiner zu machen.

## Was jeder Reiter zeigt

- **Übersicht**: der schnelle Blick. Wie viele Fertigkeitslinien jeder Art maximal sind, dazu Fertigkeitspunkte, Analyse, Gefährten, Reiten, Errungenschaftspunkte und gespielte Stunden.
- **Klasse**: Stufe, Rasse, Allianz und die drei Klassenfertigkeitslinien, die jeder Charakter nutzt. Wenn du Subklassen nutzt, zeigt es das auch. Halte die Maus über eine Linie, um zu sehen, aus welcher Klasse sie stammt. **Build** sagt Rein oder Subklasse. Ein reiner Klassenbuild bekommt die Klassenmeisterschaft. Subklassen geben sie auf.
- **Waffen, Rüstung, Gilden & AvA, Welt, Handwerk**: der Rang jeder Fertigkeitslinie.
- **Analyse**: bekannte Handwerkseigenschaften für Schmiedekunst, Schneiderei, Schreinerei und Schmuckhandwerk, belegte Analyseplätze und die Zeit, bis die nächste Analyse fertig ist. Halte die Maus über ein Handwerk, um zu sehen, was analysiert wird und welche Eigenschaften noch fehlen. Die Timer laufen für jeden Charakter, nicht nur für den, auf dem du bist.
- **Täglich**: was jeder Charakter heute noch tun kann. Handwerksschriebe (angenommen, bereit zur Abgabe oder erledigt), die nächste Reitstunde, freie Analyseplätze, und das erste Zufallsverlies, Schlachtfeld und die erste Partie Ruhmesgeschichten des Tages (diese geben einen großen Bonus). Die Zeile über der Tafel zeigt deine täglichen und wöchentlichen Bestrebungen. Schriebe werden in jeder Spielsprache erkannt.
- **Wöchentlich**: die wöchentlichen Bestenlisten. Zuerst die Prüfung dieser Woche (in manchen Wochen eine Gruppenarena) und die Arena dieser Woche, so benannt, wie das Spiel sie nennt. Dann das Endlose Archiv (solo und Duo), Schlachtfelder und die Belohnungsstufe in deiner Cyrodiil-Heimatkampagne. Jede Zeile zeigt, wer diese Woche was gelaufen ist. Die unterste Zeile ist die beste Punktzahl und Platzierung deines Accounts. Eine Bestenliste behält eine Punktzahl pro Account, und Belohnungen gehen an die Top 500. **Bernstein** heißt eine Punktzahl außerhalb der Top 500, damit du weißt, welchen Lauf du wiederholen solltest. Die Zeile darüber zählt bis zum wöchentlichen Zurücksetzen herunter. Alles leert sich von selbst, wenn eine neue Woche beginnt.
- **Sammlungen**: Rezepte, Einrichtungspläne, Stile, Schriftlehre, Reiten, Gefährten und Spielzeit.
- **Fertigkeitspunkte**: wo deine fehlenden Fertigkeitspunkte sind. Himmelsscherben (halte die Maus darüber, um zu sehen, in welchen Zonen noch welche sind), Gruppenereignisse in öffentlichen Verliesen und der Allianzkriegsrang.
- **Geldbörse & CP**: Gold, Tel'Var, Allianzpunkte, Schriebscheine und Taschenplatz pro Charakter, mit Summen. Außerdem die in jedem Baum ausgegebenen Championpunkte. Die Zeile darüber zeigt deine Bank und was der ganze Account teilt, wie Transmutationskristalle, Unerschrockenen-Schlüssel, Siegel der Bestrebung und Kronenedelsteine.
- **Fortschritt**: was jeder Charakter in den letzten 7 und 30 Tagen dazugewonnen hat: Gold, gespielte Stunden, Fertigkeitspunkte, Errungenschaftspunkte und Eigenschaften. Das Addon speichert eine Zeile für jeden Tag, an dem du einen Charakter spielst, also erscheinen Zahlen ab deinem zweiten Tag.
- **Rollen & Ausrüstung**: Klicke eine blaue Zelle, um eine Rolle zu wählen (Tank, Heiler, DPS, zwei davon oder alle drei), die Art der Ausrüstung für DPS und für Tank oder Heiler (Prüfungsset, Handwerksset, Überlandset, Gemischt, Keine) und eine geplante Rasse. **Trägt** zeigt die Sets, die der Charakter trug, als er zuletzt gelesen wurde (halte die Maus darüber, um jeden Platz zu sehen). **Notiz** ist für alles, woran du dich erinnern willst.

## Die Knöpfe unter der Tafel

- **Analysetimer** (`/fct timers`, oder eine Taste): jede laufende Analyse, je eine Zeile, die nächste zuerst. Fertige Analysen und freie Plätze stehen oben in Bernstein.
- **Prahlkarte** (`/fct brag`, oder eine Taste): deine besten Zahlen auf einem Bildschirm, gemacht für einen Screenshot. Gespielte Stunden, Championpunkte, Fertigkeitspunkte, maximale Fertigkeitslinien, analysierte Eigenschaften, Großmeister-Handwerker, Schriftlehre, Gefährten, Reiten, Set-Gegenstände, Monturstile und die Rollen, die du in jeder Klasse spielst.
- **Für Discord kopieren**: der Reiter, den du gerade ansiehst, als Text. Er öffnet sich schon markiert. Drücke Strg+C und füge ihn dann irgendwo ein. Für nur einen Charakter rechtsklicke seine Zeile.
- **Nach Excel exportieren** (`/fct export`): siehe Windows-Tools unten.
- **Diesen Charakter lesen** (`/fct scan`): liest den Charakter, auf dem du bist, jetzt sofort erneut.

## Deine anderen Accounts

Die Auswahlliste unten links auf der Tafel, unter den Zeilen, wählt, welchen Account und Server du ansiehst. Jeder Account, der auf diesem PC spielt, speichert in dieselbe Datei, also erscheint jeder, nachdem er sich einmal mit dem Addon eingeloggt hat. Ein anderer Account zeigt, was er beim letzten Abmelden gespeichert hat.

**Spielst du mit zwei Spielfenstern gleichzeitig?** Das Spiel behält eine Speicherdatei pro Addon für den ganzen PC. Jedes Spielfenster liest sie beim Einloggen und schreibt sie beim Abmelden, also gewinnt das Fenster, das zuletzt speichert. Der Fortschritt des anderen Fensters seit seinem Einloggen geht verloren. Das gilt für jedes Addon, das über Accounts hinweg speichert. Lass ein Fenster sich abmelden, bevor sich das andere einloggt.

## Meldungen

Das Addon kann dir im Chat sagen, wenn eine Analyse fertig ist oder eine Reitstunde bereit ist, auf jedem Charakter auf jedem Account auf diesem PC. Es kann dir auch beim Einloggen eine Zeile mit allem geben, was fertig wurde, während du weg warst. Diese sind anfangs aus. Schalte sie in der Anleitung Hier starten oder in den Einstellungen ein. `/fct alerts on` und `/fct alerts off` schalten beide Meldungen zusammen. Mit mehr als einem Account kannst du in den Einstellungen auch wählen, welche Accounts die Zeilen enthalten.

## Einstellungen

Öffne sie mit dem Zahnrad oben auf der Tafel, unter Einstellungen > Erweiterungen > Fury's Character Toolset oder mit `/fct settings`. Jede Funktion hat ihren eigenen Kasten. Klicke einen Kasten, um ihn zu öffnen.

- **Meldungen beim Spielen**: die Forschungs- und Reitmeldungen, die Zusammenfassung beim Einloggen, und wie gesprächig sie sind. Bei mehr als einem Account auf diesem PC ein Kästchen pro Account: Ein Account, den du abwählst, bleibt aus den Meldungen und der Zusammenfassung heraus und bleibt auf der Tafel.
- **Tafel**: die Tafel bei jedem Einloggen öffnen, und jedes Fenster zurück in die Mitte des Bildschirms setzen.
- **Zu erfassende Reiter**: Entferne das Häkchen bei einem Reiter, den du nie nutzt. Er verschwindet von der Tafel, und nach einem Neuladen hört das Addon auf zu lesen, was nur dieser Reiter braucht. Jeder Reiter ist anfangs an.
- **Zu erfassende Charaktere**: Entferne das Häkchen bei einem Charakter, den du nicht auf der Tafel willst. Er wird nicht gelesen, wenn du dich auf ihm einloggst. Jeder Charakter ist anfangs an.
- **Windows-Tools**: die Tools holen, nach Excel exportieren, und wie der Offline-Viewer funktioniert.
- **Chatnachrichten**: wie viele Chatzeilen Fury-Addons ausgeben: Alle, Nur wichtige oder Keine.
- **Design**: Fury-Design (Marineblau und Violett) oder ESO-Design (das Aussehen des Spiels). Es gilt für alle Fury-Addons zugleich und zeigt sich nach einem Neuladen.
- **Command-Center-Kacheln**: nur mit installiertem Fury's Command Center. Hier steht, wo die Kacheln dieses Addons geschaltet werden.

## Windows-Tools (optional, separater Download)

Der Offline-Viewer und der Excel-Export laufen außerhalb des Spiels, deshalb sind sie nicht im Addon-Download. Sie stecken in [Fury's Tools](https://toolset.furyous.me/windows-tools/), einem kostenlosen Windows-Programm für alle Addons von Fury. Für die Tafel brauchst du es nicht.

1. Klicke im Spiel in den Einstellungen auf **Fury's Tools holen**, oder gib `/fct tools` ein. Das Spiel fragt, bevor es deinen Browser öffnet.
2. Starte Fury's Tools und schalte **Character Toolset** ein. Jedes Tool darin ist zuerst aus.
3. Das Spiel speichert nur, wenn du dich abmeldest oder /reloadui eingibst. Tu zuerst eines davon.

**Offline-Viewer.** Klicke in Fury's Tools auf **Open board**. Dieselbe Tafel öffnet sich in deinem Webbrowser, bei geschlossenem Spiel, für jeden Account und Server auf diesem PC. Sie hat jeden Reiter, Hier starten, die Analysetimer, die Prahlkarte, Details und Für Discord kopieren.

**Nach Excel exportieren.** Der einfache Weg: Klicke in Fury's Tools auf **Export to Excel**. Der andere Weg: Schalte dort einmal **Character Toolset Auto Export** ein. Danach klicke auf der Tafel **Nach Excel exportieren**. Die Oberfläche lädt neu, und ein paar Sekunden später liegt `ESO Characters.csv` in Documents\Elder Scrolls Online, eine Zeile pro Charakter für jeden Account.

Auf einem Mac oder ohne die Tools: Die Exportzeilen stehen in der gespeicherten Datendatei, als Zeilen, die mit `FCT|` beginnen, durch Tabs getrennt.

## Befehle

- `/fct` die Tafel öffnen oder schließen
- `/fct start` die Anleitung Hier starten
- `/fct guide` wie die Tafel funktioniert, auf einer Seite
- `/fct daily`, `/fct wallet` und so weiter: diesen Reiter öffnen (`traits` für Analyse, `points` für Fertigkeitspunkte, `sets` für Rollen & Ausrüstung)
- `/fct brag` die Prahlkarte
- `/fct timers` das Fenster mit den Analysetimern
- `/fct research` Analyseplätze und Timer, im Chat
- `/fct unread` Charaktere, die nie gelesen wurden, von einer älteren Version gelesen wurden oder seit 7 Tagen nicht gelesen wurden (`/fct unread 30` für 30 Tage)
- `/fct alerts on` oder `off` die Analyse- und Reitmeldungen
- `/fct scan` diesen Charakter jetzt erneut lesen
- `/fct export` nach Excel exportieren
- `/fct settings` die Einstellungsseite
- `/fct tools` Fury's Tools für Windows holen
- `/fct ids` die eigenen ID-Nummern des Spiels für die erfassten Fertigkeitslinien und Gefährtenquests (für Übersetzer)

## Fragen

**Ein Charakter fehlt.** Logge dich einmal mit dem Addon auf ihm ein. Wenn du ihn vorher entfernt hast, schalte ihn wieder ein unter Character-Toolset-Einstellungen > Zu erfassende Charaktere.

**Die Zahlen sind alt.** Ein Charakter wird nur aktualisiert, wenn du dich auf ihm einloggst. Analyse- und Reittimer laufen für alle weiter.

**Wie werden Fertigkeitspunkte gezählt?** Ausgegebene Punkte, so wie das Spiel sie zählt (Subklassen-Fertigkeiten kosten doppelt), plus noch nicht ausgegebene Punkte. Das Höchste, was du haben kannst, ist 586.

**Meine Vampir- oder Werwolf-Linie ist im Spiel weg, aber noch auf der Tafel.** Das Spiel blendet diese Linien aus, wenn du geheilt bist, also behält die Tafel den besten Rang, den sie je gesehen hat.

**Warum zeigt Allianzkrieg nur eine Linie?** Sie zeigt Sturmangriff. Unterstützung steigt mit. Genauso zeigt Antiquitäten Ausgrabung, und Sondierung steigt mit.

**Wann zählt ein Gefährte?** Der Gefährte wird von deinem ganzen Account geteilt, aber jeder Charakter muss die erste Quest des Gefährten abschließen, um ihn zu nutzen. Er zählt, sobald diese Quest dort erledigt ist, oder sobald du diesen Gefährten auf diesem Charakter gerufen hast. Stufe und Beziehung werden gespeichert, während der Gefährte draußen ist.

**Was zeigt Trägt?** Was der Charakter trug, als er zuletzt gelesen wurde. Das Addon ändert nie deine Ausrüstung.

**Was zählt Prüfungen?** Prüfungsquests, die in den letzten 7 Tagen abgegeben wurden.

**Schriftlehre und Stile?** Schriftlehre zählt bekannte Grimoires und Skripturen. Stile zählt vollständig bekannte Stile, mit der eigenen Zählung des Spiels. Das kann um eins oder zwei von Handwerks-Addons abweichen, die Kapitel von Hand zählen.

**Funktioniert es in meiner Sprache?** Ja. Fertigkeitslinien, Schriebe und Gefährtenquests werden über die eigenen ID-Nummern des Spiels erkannt, also funktioniert es in jeder Spielsprache. Namen auf der Tafel sind auf Englisch.

**Ich habe einen Charakter umbenannt.** Er behält seine Zeile. Um einen gelöschten Charakter zu entfernen, rechtsklicke ihn und wähle Entfernen.

**Verlangsamt es mein Spiel?** Es liest alles einmal nach dem Einloggen, danach nur, was sich geändert hat. Es liest nie im Kampf, und eine Reihe von Änderungen zählt als eine.

## Optional: Fury's Command Center

Mit installiertem [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) zeigt dieses Addon Zahlen auf der Leiste des Command Centers und eine Karte in seinem Fenster. Heute offene Schriebe und übrige tägliche Bestrebungen sind von Anfang an an. **Bereit für dich** (schalte es in den Einstellungen des Command Centers ein) zählt Charaktere mit einem freien Analyseplatz, bereite Reitstunden, wartende tägliche Belohnungen, Charaktere mit Fertigkeitspunkten zum Ausgeben und übrige Wochenaufgaben. Halte die Maus darüber für die Liste. Mit eingeschaltetem Posteingang des Command Centers hinterlassen die Analyse- und Reitmeldungen dort auch eine Zeile.

## Gespeicherte Daten

`SavedVariables\FurysCharacterTracker.lua`. Eine Datei für deinen ganzen PC, getrennt für NA und EU. Nichts verlässt deinen PC.

## Mehr von Fury

- [Fury's Account Sync](https://www.esoui.com/downloads/info5106.html): Bringe deine anderen Konten auf diesem PC auf den Stand deines Hauptkontos: Einstellungen, Tastenbelegung, Addon-Einstellungen und Builds.
- [Fury's Addon Test Bench](https://www.esoui.com/downloads/info5329-FurysAddonTestBench.html) (Alpha): für Addon-Autoren und Neugierige: welches Addon Fehler wirft und welches Zeit kostet.
- [Fury's Armory Toolset](https://www.esoui.com/downloads/info5236-FurysArmory.html): mehr Builds, als die Waffenkammer Plätze hat: unbegrenzt viele Variationen von Fähigkeiten, Leisten, Attributen, Ausrüstung und Championpunkten, geladen mit einer Schritt-für-Schritt-Checkliste.
- [Fury's Command Center](https://www.esoui.com/downloads/info5131.html): eine kleine Leiste mit Live-Zahlen aus all deinen Fury-Addons (Bewerbungen, Bankalarme, Schriebe, Taschenplatz und mehr) und ein Fenster mit einer Karte für jedes.
- [Fury's DPS Toolset](https://www.esoui.com/downloads/info5271-FurysDPSToolset.html) (Beta): für Schadensausteiler: eine Rotationsleiste, die deine nächste Fähigkeit zeigt, eine Wiedergabe deiner Rotation nach jedem Kampf und zwei Blätter, die sagen, was zuerst zu verbessern ist.
- [Fury's Guild Toolset](https://www.esoui.com/downloads/info5063.html): ein Werkzeugkasten für Offiziere: Bankalarme, Mitglieder- und Inaktivitätsberichte, Wochensummen des Händlers, Verlosungen, Event-Anmeldungen und Anwerbung.
- [Fury's Healer Toolset](https://www.esoui.com/downloads/info5265.html) (Beta): für Heiler: Gruppenbuffs auf einen Blick, Alarme für das, was die Gruppe braucht, und eine Auswertung jedes Kampfes und jedes Todes.
- [Fury's Inventory Toolset](https://www.esoui.com/downloads/info5099.html): jeder Gegenstand, den du besitzt, in einer Liste, über alle deine Charaktere, die Bank und deine Häuser, mit Export nach Excel.
- [Fury's Quality of Life](https://www.esoui.com/downloads/info5115.html): ein Addon voller kleiner Helfer: Arbeiten, die dir abgenommen werden, Alarme zur rechten Zeit, weniger Pop-ups, eigene Leisten und Fenster und ein Chat mit Gedächtnis.
- [Fury's Tank Toolset](https://www.esoui.com/downloads/info5134-FurysTankTools.html): für Tanks: eine Warnung, wenn dein Ziel nicht verspottet ist, eine Spottliste mit Timern, eine Anzeige, deine Schadensminderung gegenüber den Obergrenzen und eine vollständige Auswertung jedes gespeicherten Kampfes.

Alle kostenlos auf ESOUI und in Minion.

<!-- md-only -->
## Downloads

- Das Addon: [ESOUI](https://www.esoui.com/downloads/info5078.html) oder Minion.
- Der Offline-Betrachter und der Excel-Export: [Fury's Tools](https://toolset.furyous.me/windows-tools/), ein kostenloses Windows-Programm für alle Fury-Addons.

## Lizenz

Lizenz: kostenlos nutzbar und weitergebbar für nichtkommerzielle Zwecke unter der [PolyForm Noncommercial License 1.0.0](LICENSE). Der Verkauf oder jede andere kommerzielle Nutzung erfordert eine separate Lizenz von mir: Eröffne hier auf GitHub ein Issue oder schick mir eine private Nachricht auf ESOUI.

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
