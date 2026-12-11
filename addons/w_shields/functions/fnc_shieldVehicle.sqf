#include "..\script_component.hpp"
/*
* Author: Andx
*
* Description:
* Adds or removes a vehicle shield on every machine, including players who join later. Can be called from any
* machine. The shield itself has to exist on every machine because HandleDamage only fires where the vehicle is
* local, and that can change during the mission (see ttt_w_shields_fnc_addVehicleShield).
*
* Arguments:
* 0: Target vehicle <OBJECT>
* 1: Add (true) or remove (false) the shield <BOOL> (default: true)
*
* Return Value:
* Whether the shield was dispatched <BOOL>
*
* Example:
* [myVehicle] call ttt_w_shields_fnc_shieldVehicle
* [myVehicle, false] call ttt_w_shields_fnc_shieldVehicle
*
* Public: Yes
*/

params [
    ["_target", objNull, [objNull]],
    ["_add", true, [true]]
];

if (isNull _target) exitWith {false};

// Fixed JIP ID per vehicle: adding twice overwrites the queued event instead of stacking a second one, and
// removing can take it out of the queue again. Passing the object as JIP ID would generate a new ID per call.
// netId is the same on every machine, and works in singleplayer since 2.18
private _jipId = [QGVAR(vehicleShield), netId _target] joinString ":";

if (_add) then {
    [QGVAR(addVehicleShield), [_target], _jipId] call CBA_fnc_globalEventJIP;
    // Drop the queued event together with the vehicle
    [_jipId, _target] call CBA_fnc_removeGlobalEventJIP;
} else {
    [_jipId] call CBA_fnc_removeGlobalEventJIP;
    [QGVAR(removeVehicleShield), [_target]] call CBA_fnc_globalEvent;
};

true
