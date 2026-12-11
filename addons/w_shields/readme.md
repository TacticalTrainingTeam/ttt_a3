# W Buildingshield / W Vehicle Shield

Zur Verfügung gestellt von [W] Miller - <https://gitlab.gruppe-w.de/Missionsbau/Framework/-/tree/master/addons/shield?ref_type=heads>

Fahrzeuge und Gebäude können über ein 3DEN-Attribut, ein Zeus-Modul oder - bei geladenem [ZEN](https://zen-mod.github.io/ZEN/) - über ein ZEN Kontextmenü mit einem Schild versehen werden.

Das Fahrzeugschild wird auf jeder Maschine einzeln hinzugefügt (`HandleDamage` feuert nur dort, wo das Fahrzeug lokal ist, und die Lokalität kann wechseln). Verteilt wird es über ein einziges `QGVAR(addVehicleShield)`-JIP-Event pro Fahrzeug, das beim 3DEN-Attribut nur der Server auslöst. Das Fahrzeug selbst dient als JIP-ID, damit der Eintrag mit dem Fahrzeug gelöscht wird. Die Variablen in `fnc_addVehicleShield` werden deshalb nur lokal gesetzt.

## Maintainer

- Andx
