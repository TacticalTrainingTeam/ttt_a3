#include "..\script_component.hpp"
/*
* Author: EinStein
*
* Description:
* Adds custom Zeus Modules via Zeus Enhanced.
* https://zen-mod.github.io/ZEN/#/
* 
* Arguments:
* None
* 
* Return Value:
* None
*
* Public: No
*/

[CSTRING(category_effects), CSTRING(condensedBreathModule_displayName), {
    // Fixed JIP ID: placing the module again replaces the queued event instead of stacking another one
    [QGVAR(condensedBreathInit), [], QGVAR(condensedBreathInit)] call CBA_fnc_globalEventJIP;
}, "\a3\Modules_F_Curator\Data\portraitSmoke_ca.paa"] call zen_custom_modules_fnc_register;

[CSTRING(category_environment), CSTRING(stormModule_displayName), {
    [
        CSTRING(stormModule_displayName),
        [
            [
                "SLIDER",
                [CSTRING(stormModule_duration_displayName), CSTRING(stormModule_duration_tooltip)],
                [60, 900, 300, 0, [0, 0, 0], [0, 0, 0, 0]]
            ],
            [
                "CHECKBOX",
                [CSTRING(stormModule_effect_displayName), CSTRING(stormModule_effect_tooltip)],
                [false]
            ],
            [
                "TOOLBOX",
                [CSTRING(stormModule_stormType_displayName), CSTRING(stormModule_stormType_tooltip)],
                [0, 1, 2, [CSTRING(stormModule_stormType_sandstorm),CSTRING(stormModule_stormType_snowstorm)]]
            ],
            [
                "CHECKBOX",
                [CSTRING(stormModule_walk_displayName), CSTRING(stormModule_walk_tooltip)],
                [true]
            ],
            [
                "SLIDER",
                [CSTRING(stormModule_direction_displayName), CSTRING(stormModule_direction_tooltip)],
                [0, 360, 45, 0, [0, 0, 0], [0, 0, 0, 0]]
            ]
        ],
        {
            params ["_returnValues"];
            _returnValues params ["_duration", "_effect", "_stormType", "_walk", "_direction"];
            [QGVAR(stormInit), [_duration, _effect, _stormType, _walk, _direction]] call CBA_fnc_serverEvent;
        }
    ] call zen_dialog_fnc_create;
}, "\a3\Modules_F_Curator\Data\portraitWeather_ca.paa"] call zen_custom_modules_fnc_register;
