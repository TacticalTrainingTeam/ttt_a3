---
title: W-Shields
description: >-
  Macht Gebäude und Fahrzeuge unzerstörbar, Fenster und einzelne Fahrzeugteile
  bleiben zerstörbar.
published: true
tags:
  - arma3
  - missionsbauer
  - referenz
  - ttt-mod
editor: markdown
dateCreated: '2026-11-06T15:01:29.000Z'
---

::block-infobox{name="W-Shields"}
```yaml
Ansprechpartner: "Andx (Discord: andx)"
Kompatibilität: "Arma 3 ✅ · Reforger ❌"
```
::

Macht Gebäude und Fahrzeuge unzerstörbar. Fenster und einzelne Fahrzeugteile bleiben zerstörbar.

# Benutzung

## Gebäudeschild

| Wo | Wie |
| --- | --- |
| Gebäude der Karte (3DEN) | Modul **Buildingshield** (Kategorie **W-Framework**) auf das Gebäude setzen, es rastet am nächsten Gebäude ein |
| Selbst platzierte Gebäude (3DEN) | In den Attributen des Gebäudes unter **Gruppe W - Framework** das Häkchen **Gebäudeschild** setzen |
| Während der Mission (Zeus) | Rechtsklick auf das Gebäude, **TTT - W-Shields > Gebäudeschild hinzufügen** |

Attribute des Moduls:

| Attribut | Standard | Beschreibung |
| --- | --- | --- |
| Variablenname | leer | Globaler Variablenname für das Gebäude |
| Buildingshield | an | Gebäude wird unzerstörbar |
| Fenster entglasen | aus | Zerstört alle Fenster |
| Door 1 bis Door 8 | Geschlossen | Zustand der einzelnen Türen: Geschlossen, Verriegelt oder Offen |

Bei selbst platzierten Gebäuden gibt es das Attribut **Fenster entglasen** ebenfalls. Wird das Häkchen wieder entfernt, sind die Fenster wieder heil.

Das Modul wirkt nur beim Missionsstart und löscht sich danach selbst.

## Fahrzeugschild

Haupt- und Heckrotor bleiben heil, und der Motor fällt aus, wenn die Hülle das Schadenslimit erreicht.

| Wo | Wie |
| --- | --- |
| 3DEN | In den Attributen des Fahrzeugs unter **Gruppe W - Framework** das Häkchen **Fahrzeugschild** setzen |
| Zeus-Modul | Modul **Fahrzeugschild hinzufügen** (Kategorie **W-Framework**) auf das Fahrzeug ziehen |
| Zeus-Kontextmenü | Rechtsklick auf das Fahrzeug, **TTT - W-Shields > Fahrzeugschild hinzufügen** |

Das Zeus-Kontextmenü braucht Zeus Enhanced.

# Funktionen

## `ttt_w_shields_fnc_shieldVehicle`

Gibt einem Fahrzeug ein Fahrzeugschild oder nimmt es wieder weg – für alle Spieler, auch für die, die später beitreten. Kann auf jedem Rechner aufgerufen werden.

```sqf
[meinFahrzeug] call ttt_w_shields_fnc_shieldVehicle;        // Schild hinzufügen
[meinFahrzeug, false] call ttt_w_shields_fnc_shieldVehicle; // Schild entfernen
```

| # | Argument | Typ | Optional | Standard |
| - | --- | --- | --- | --- |
| 0 | Fahrzeug | OBJECT | Nein | - |
| 1 | Schild hinzufügen (`true`) oder entfernen (`false`) | BOOL | Ja | `true` |

Rückgabewert: BOOL, `true` wenn das Fahrzeug gültig war

# Events

| Event | Wann | Parameter | Lokalität |
| --- | --- | --- | --- |
| `ttt_w_shields_API_buildingShieldTriggered` | Das Schild hat Schaden an einem Gebäude verhindert | `_unit, _source, _instigator, _directHit` | lokal |
| `ttt_w_shields_API_vehicleShieldTriggered` | Das Schild hat Schaden an einem Fahrzeug verhindert | `_unit, _source, _instigator` | lokal |
