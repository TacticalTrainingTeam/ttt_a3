class Cfg3DEN {
    class Object {
        class AttributeCategories {
            class GVAR(attributes) {
                displayName = "Gruppe W - Framework";
                collapsed = 1;

                class Attributes {
                    class GVAR(addVehicleShield) {
                        displayName = CSTRING(vehicleShieldAttribute_displayName);
                        tooltip = CSTRING(vehicleShieldAttribute_tooltip);
                        property = QGVAR(addVehicleShield);
                        control = "Checkbox";

                        // The expression runs wherever the object initializes, so only the server dispatches: one JIP event
                        // per vehicle, dropped from the JIP queue once the vehicle is deleted (object as JIP ID)
                        expression = QUOTE(
                            if (_value && {isServer} && {!is3DEN}) then {
                                [ARR_3(QQGVAR(addVehicleShield),[_this],_this)] call CBA_fnc_globalEventJIP;
                            });
                        defaultValue = 0;

                        unique = 0;
                        condition = "objectVehicle";
                        typeName = "BOOL";
                    };
                    class GVAR(addBuildingShield) {
                        displayName = CSTRING(buildingShieldAttribute_displayName);
                        tooltip = CSTRING(buildingShieldAttribute_tooltip);
                        property = QGVAR(addBuildingShield);
                        control = "Checkbox";

                        expression = QUOTE(
                            if (_value) then {
                                [_this] call FUNC(buildingShield);
                            } else {
                                [_this] call FUNC(removeBuildingShield);
                            });
                        defaultValue = 0;

                        unique = 0;
                        condition = "objectDestructable - objectHasInventoryCargo - objectBrain - objectAgent - logicModule";
                        typeName = "BOOL";
                    };
                    class GVAR(popWindows) {
                        displayName = CSTRING(popWindowsAttribute_displayName);
                        tooltip = CSTRING(popWindowsAttribute_tooltip);
                        property = QGVAR(windowpop);
                        control = "Checkbox";

                        // Runs for every matching object at scenario start, even with the default value -
                        // only repair (false) inside 3DEN, where unchecking has to undo a previous break.
                        expression = QUOTE(
                            if (_value || {is3DEN}) then {
                                [ARR_2(_this,_value)] call FUNC(setWindowGlass);
                            });
                        defaultValue = 0;

                        unique = 0;
                        condition = "objectDestructable - objectHasInventoryCargo - objectBrain - objectAgent - logicModule";
                        typeName = "BOOL";
                    };
                };
            };
        };
    };
};
