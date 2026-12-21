#include "..\script_component.hpp"
/*
 * Authors: Andx
 * Saves the player's loadout on death, whoever killed them, so the respawn restores what they carried.
 *
 * Arguments:
 * 0: Unit that got killed <OBJECT>
 * 1: Object that Killed Unit <OBJECT>
 * 2: Unit that pulled the trigger <OBJECT>
 *
 * Return Value:
 * <NONE>
 *
 * Example:
 * [player, killer, instigator] call ttt_mpls_fnc_handleKilled
 *
 * Public: No
 */

params ["_unit", "", "", ""];

// The XEH fires for every CAManBase where it is local, AI included; AI has no UID to save under.
// On the player's own machine `player` still points to the body inside the Killed EH.
if (_unit isNotEqualTo player) exitWith {};

[_unit, getPlayerUID _unit] call FUNC(saveLoadout);
