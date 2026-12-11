# Common

Enthält Funktionen und Assets für die TTT-Mod.

## addIntel

`fnc_addIntel` läuft auf jedem Client (`initPlayerLocal.sqf`) und fügt dort lokal eine Aktion hinzu. Die ID dieser Aktion wird lokal am Objekt gespeichert (`ttt_common_intelActionId`), da Action-IDs pro Maschine unterschiedlich sein können.

Beim Aufheben wird genau ein CBA-Event ausgelöst (`ttt_common_intelFound`, `CBA_fnc_globalEvent`). Der Handler `fnc_intelFound` läuft auf allen Maschinen:

- Maschinen mit Interface: Tagebucheintrag anlegen, Hint anzeigen, lokale Aktion entfernen. Das gilt damit auch für Spectator/Zeus, nicht nur für Spielereinheiten.
- Server: `hideObjectGlobal` (funktioniert nur dort), falls das Objekt ausgeblendet werden soll.

Das Event ist bewusst nicht JIP-fähig: Spätere Spieler erhalten den Eintrag über die öffentliche Variable `ttt_infoShared`, die in `fnc_addIntel` geprüft wird. Ein JIP-Event würde den Eintrag doppelt anlegen.

Einschränkungen:

- **Nur ein `addIntel`-Aufruf pro Objekt.** Sowohl `ttt_common_intelActionId` als auch `ttt_infoShared` sind einzelne Variablen am Objekt. Bei einem zweiten Aufruf überschreibt die neue Action-ID die alte, sodass das Aufheben des ersten Intels die Aktion des zweiten entfernt und das erste erneut aufhebbar bleibt. Außerdem setzt das Aufheben eines Intels `ttt_infoShared` für das ganze Objekt, wodurch JIP-Spieler auch noch nicht gefundene Intel desselben Objekts erhalten.
- **Gleichzeitiges Aufheben durch zwei Spieler** erzeugt doppelte Tagebucheinträge: Beide lösen das Event aus, bevor es bei ihnen ankommt und die Aktion entfernt wird. Das war bereits mit `remoteExec` so und wird bewusst nicht abgefangen, da es in der Praxis selten auftritt.

## Sitz sperren

`ttt_common_lockSeat` und `ttt_common_unlockSeat` (CBA-Events, Funktionen `fnc_lockSeat`, `fnc_unlockSeat`) sperren bzw. entsperren einen Turm-Sitz für den Spieler, der sich auf einen Nachbarsitz bewegt hat (z.B. Kommandant, der höher steigt). Der gesperrte Sitz wird am Spieler gespeichert (`ttt_common_lockedSeat`). Er wird automatisch entsperrt, wenn der Spieler aussteigt (`GetOutMan`) oder gelöscht wird (`Deleted`). Genutzt von `compat_rnt`.

## Rucksack aus dem Laderaum entfernen

`ttt_common_removeBackpackCargo` (CBA-Event, Argumente: Fahrzeug, Rucksackklasse) entfernt einen Rucksack aus dem Laderaum auf dem Rechner, auf dem das Fahrzeug lokal ist. Der Laderaum lässt sich nur dort ändern. Genutzt vom TOW-Nachladen in `compat_rnt`.

## Karten-Aktion

`ttt_common_fnc_initMapActions` fügt einem Fahrzeug die Aktion "Karte auf dem Fahrzeug ablegen" hinzu (benötigt Metis Enhanced ab Version 1.10.2, die Funktion prüft zusätzlich, ob Metis Enhanced geladen ist). Die Fahrzeuge werden über Config-Attribute angemeldet:

| Attribut | Bedeutung |
| --- | --- |
| `ttt_common_mapActionPosition[]` | Position der Karte relativ zum Fahrzeug |
| `ttt_common_mapActionOrientation[]` | Richtungs- und Hochvektor der Karte |
| `ttt_common_mapActionAnimation` | optional: Animationsquelle, die für die Aktion einen bestimmten Wert haben muss |
| `ttt_common_mapActionAnimationPhase` | Wert dieser Animationsquelle (Standard 0) |

Mit der Variable `ttt_common_showMapAction` (`false`) lässt sich die Aktion pro Fahrzeug ausblenden. Verwendet von `compat_rnt` (Marder, Fuchs, Wolf) und `compat_bwa3` (Puma). Das Init-Event der Fahrzeugbasisklasse, das die Aktion anmeldet, liegt in den Addons `compat_rnt_map` und `compat_bwa3_map`. Diese benötigen das Addon `mts_map` von Metis Enhanced und werden ohne dieses übersprungen.

## Herkunft

Teile dieses Addons stammen aus dem Mod PzGrenBtl402 (<https://github.com/PzGrenBtl-402/PzGrenBtl402>, Stand: Commit `e4d9ec8`). Sie wurden mit Erlaubnis eines Maintainers übernommen und für dieses Repository angepasst. Der Mod steht unter der Arma Public License No Derivatives. Eine Kopie der Lizenz liegt als `LICENSE.PzGrenBtl402` im Hauptordner des Addons; sie gilt nur für die übernommenen Dateien, alles andere steht unter der Lizenz dieses Repositorys. Die Herkunft jeder Funktion steht im Header der Datei (`Source:`), ganze übernommene Config-Dateien tragen einen entsprechenden Kommentar am Anfang. Im Header steht als Autor der Autor des Originals. Pfade in der Tabelle beziehen sich auf `addons/` im Original.


| Datei | Original | Änderung |
| --- | --- | --- |
| `functions/fnc_lockSeat.sqf`, `fnc_unlockSeat.sqf`, Events in `XEH_preInit.sqf` | `Common/functions/fnc_lockSeat.sqf`, `fnc_unlockSeat.sqf`, `Common/XEH_postInit.sqf` | an dieses Repository angepasst (Events in `preInit`) |
| `functions/fnc_initMapActions.sqf` | `Redd_Marder/functions/fnc_initMapActions.sqf` (außerdem `Redd_Fuchs`, `Redd_Wolf`, `BwMod_Puma`) | für alle Fahrzeuge verallgemeinert, Position und Bedingung kommen aus der Fahrzeug-Config |

Autor laut Original: Timi007 (Sitze), Mishkar und Timi007 (Karten-Aktion).

## Flakfeuer (`doFlakFire` / `stopFlakFire`)

`doFlakFire` erzeugt pro Flak eine `Logic`-Einheit in einer eigenen `sideLogic`-Gruppe als Ziel und versetzt sie in einem CBA-PFH (Intervall 6-15 s) zufällig über die Flak, auf die dann `doSuppressiveFire` befohlen wird. Ein `Reloaded`-EH füllt die Munition auf.

`doSuppressiveFire` und `setVehicleAmmo` brauchen ein lokales Argument, und `Reloaded` feuert nur, wo die Flak lokal ist. Da alles auf dem Server läuft, setzt `doFlakFire` `acex_headless_blacklist` auf die Gruppe des Richtschützen und holt sie per `setGroupOwner 2` zurück, falls ACE Headless sie schon abgegeben hat. Die Sperre bleibt nach `stopFlakFire` bestehen, weil die Gruppe sonst mitten in der Mission den Rechner wechseln würde.

Der Zustand `[pfhHandle, target, reloadedEhId]` liegt serverseitig in `ttt_common_flakFire` auf der Flak. Darüber verhindert `doFlakFire` doppelte Starts, und `stopFlakFire` räumt PFH, EH und Ziel auf. Der PFH ruft `stopFlakFire` selbst auf, sobald Flak oder Richtschütze tot sind. Wird die Flak gelöscht, entfernt er nur sich und das Ziel (Variable und EH verschwinden mit dem Objekt).

Die Gruppe wird mit `deleteGroupWhenEmpty` erzeugt: Ein direktes `deleteGroup` nach `deleteVehicle` schlägt fehl, weil die Einheit ihre Gruppe erst am Frame-Ende verlässt.

Altmissionen, die den Handle noch per `CBA_fnc_removePerFrameHandler` entfernen, stoppen zwar das Feuer, hinterlassen aber Ziel und EH. Neue Missionen sollten `stopFlakFire` nutzen.

## Maintainer

- Andx
- EinStein
