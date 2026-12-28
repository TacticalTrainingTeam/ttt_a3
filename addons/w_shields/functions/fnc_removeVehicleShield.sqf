#include "..\script_component.hpp"
/*
* Author: Andx
*
* Description:
* Removes a vehicle shield previously added by ttt_w_shields_fnc_addVehicleShield. Only future damage stops
* being capped - damage already taken before removal is not reverted.
*
* Guards on the locally stored HandleDamage handler index rather than the hasVHS flag: this runs on every
* machine (see XEH_postInit.sqf), and only the handler THIS machine added can be removed here.
*
* Arguments:
* 0: Target vehicle <OBJECT>
*
* Return Value:
* Whether a shield was actually removed <BOOLEAN>
*
* Public: No
*/
params [
    ["_target", objNull, [objNull]]
];

if (isNull _target) exitWith {false};

// Cleared before the index check, so an add from the same frame (handler not added yet) is cancelled too
_target setVariable [QGVAR(hasVHS), false];

private _ehIndex = _target getVariable [QGVAR(vhsEHIndex), -1];
if (_ehIndex == -1) exitWith {false};

_target removeEventHandler ["HandleDamage", _ehIndex];
_target setVariable [QGVAR(vhsEHIndex), -1];

true
