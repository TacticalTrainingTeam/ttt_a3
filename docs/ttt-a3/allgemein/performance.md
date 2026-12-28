---
title: Performance
description: Verbessert die Leistung auf den Rechnern der Spieler, ohne das Verhalten der KI zu ändern.
published: true
tags:
  - arma3
  - ttt-mod
  - missionsbauer
  - referenz
editor: markdown
dateCreated: '2026-12-21T12:00:00.000Z'
---

::block-infobox{name="Performance"}
```yaml
Ansprechpartner: "Andx (Discord: andx)"
Kompatibilität: "Arma 3 ✅ · Reforger ❌"
```
::

Verbessert die Leistung auf den Rechnern der Spieler, ohne dass sich das Verhalten der KI ändert. Läuft automatisch, Missionsbauer können es pro Mission abschalten.

# Benutzung

Normalerweise berechnet jeder Spielerrechner zusätzlich, was **jede** KI-Einheit in der Mission sehen kann – auch die KI, die gar nicht von ihm gesteuert wird. Diese Ergebnisse werden nie gebraucht, denn was die KI tatsächlich weiß und tut, entscheidet allein der Rechner, auf dem sie läuft:

- In **Zeus-Missionen** ist das der Rechner des Zeus.
- In **gescripteten Missionen** ist das der Server.

Die Spielerrechner lassen diese überflüssige Arbeit weg. Je mehr KI in der Mission ist, desto größer ist die Ersparnis. Der Zeus und der Server rechnen für ihre eigene KI wie gewohnt weiter.

> [!WARNING] Hinweis für Missionsbauer
>
> Skripte, die abfragen, was die KI über einen Spieler weiß (z.B. `knowsAbout` in einer Schleich-Mission), müssen auf dem **Server** laufen (bzw. beim Zeus für Zeus-KI) – nicht in `initPlayerLocal.sqf` oder anderen Skripten auf dem Spielerrechner. Dort liefern sie sonst veraltete Werte. Alternativ die Funktion für die Mission abschalten (siehe unten).

# Einstellungen

Zu finden unter **Addon-Optionen > Tactical Training Team > Performance**.

| Einstellung | Standard | Beschreibung |
| --- | --- | --- |
| `ttt_performance_disableRemoteSensors` | `true` | Spielerrechner überspringen die Sichtberechnung für KI, die nicht bei ihnen läuft |

Beispiel für die `cba_settings.sqf`, um die Funktion abzuschalten:

```sqf
force ttt_performance_disableRemoteSensors = false;
```
