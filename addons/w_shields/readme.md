# W Buildingshield / W Vehicle Shield

Zur Verfügung gestellt von [W] Miller - <https://gitlab.gruppe-w.de/Missionsbau/Framework/-/tree/master/addons/shield?ref_type=heads>

Fahrzeuge und Gebäude können über ein 3DEN-Attribut, ein Zeus-Modul oder - bei geladenem [ZEN](https://zen-mod.github.io/ZEN/) - über ein ZEN Kontextmenü mit einem Schild versehen werden.

Das Fahrzeugschild wird auf jeder Maschine einzeln hinzugefügt (`HandleDamage` feuert nur dort, wo das Fahrzeug lokal ist, und die Lokalität kann wechseln). Verteilt wird es über `fnc_shieldVehicle`, die ein `QGVAR(addVehicleShield)`-JIP-Event mit fester ID pro Fahrzeug (`ttt_w_shields_vehicleShield:<netId>`) auslöst; beim 3DEN-Attribut ruft sie nur der Server auf. Mit fester ID überschreibt ein zweites Hinzufügen den Eintrag in der JIP-Queue, statt einen weiteren anzulegen, und das Entfernen kann ihn wieder löschen. Ein Objekt als JIP-ID würde bei jedem Aufruf eine neue ID erzeugen. Mit dem Fahrzeug wird der Eintrag ebenfalls gelöscht. Die Variablen in `fnc_addVehicleShield` werden nur lokal gesetzt; `hasVHS` dient dort zugleich als Schutz gegen doppeltes Hinzufügen.

## Maintainer

- Andx
