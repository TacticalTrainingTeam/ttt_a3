#include "..\script_component.hpp"

/*
 * Author: Andx
 * Scans all connected players loadouts at mission start and builds per-category
 * item databases (averaged per group with players in it) used for crate
 * filling. Runs server-only; the result is broadcast to clients via
 * QGVAR(dbUpdated) so fnc_isCrateAvailable can be used from the (client-side)
 * ACE action condition. QGVAR(dbReady) is additionally raised as a local
 * event on the server itself, so mission scripts (e.g. initServer.sqf) can
 * react to the database becoming ready instead of guessing a fixed delay
 * before calling spawnCrate directly.
 *
 * Populated globals:
 *   GVAR(db) - HashMap, crate type -> [classname, count] array:
 *     "ammo"       - rifle / pistol magazines
 *     "grenades"   - hand grenades, smoke, flares
 *     "at"         - launcher ammunition (rockets / missiles), plus the
 *                    launcher weapons themselves (see below)
 *     "explosives" - mines, demo charges, satchels
 *     "support"    - misc inventory items, excluding ACE medical items
 *                    (those belong in the dedicated medical crates instead)
 *
 * Some AT launchers (e.g. mods implementing CBA's disposable-launcher
 * framework) are truly single-use: the whole weapon is spent and lost on
 * firing rather than reloaded from a separate magazine. Stocking a crate
 * with only the magazine classname would be useless for those, since
 * there's no launcher left to load it into - so "weapons" carried by
 * players are scanned in addition to magazines/items, and any weapon
 * registered as a disposable launcher (see fnc_resolveDisposableLauncher)
 * is added to the "at" category alongside its ammo. Launchers that are just
 * carried with one magazine by convention (e.g. vanilla NLAW) but remain
 * reloadable at the engine level are deliberately excluded here - only
 * their ammo needs resupplying, not the launcher itself.
 *
 * Re-running replaces the database; the previous one stays in place until
 * the new scan finished, so crates can still be spawned in the meantime.
 * See fnc_rebuildDatabase for the public entry point.
 *
 * Arguments:
 * 0: Delay before scanning in seconds, lets the initial player wave finish
 *    loading <NUMBER> (default: 5)
 *
 * Return Value:
 * None
 *
 * Example:
 * [] call ttt_resupply_fnc_scanLoadouts;
 *
 * Public: No
 */

params [["_delay", 5, [0]]];

if (!isServer) exitWith {};

// GVAR(db) / GVAR(db_init) are initialised in XEH_preInit and deliberately
// not reset here, so a rebuild doesn't make spawnCrate fail while it runs.

// Wait for initial player wave to finish loading
[{
    // allPlayers also returns virtual entities (Zeus, spectator, headless client). They carry
    // nothing but sit in their own groups, so they would only inflate the group divisor below.
    // HeadlessClient_F is checked on its own in case a mod doesn't inherit it from VirtualMan_F.
    private _players = allPlayers select {
        !(_x isKindOf "VirtualMan_F") && {!(_x isKindOf "HeadlessClient_F")}
    };
    private _playerCount = count _players;

    if (_playerCount == 0) exitWith {
        INFO("No players found during loadout scan");
        GVAR(db) = createHashMap;
        GVAR(db_init) = true;
        [QGVAR(dbUpdated), [[]], QGVAR(dbUpdated)] call CBA_fnc_globalEventJIP;
        [QGVAR(dbReady), []] call CBA_fnc_localEvent;
    };

    // Accumulators: classname -> total count across all players
    private _magAcc  = createHashMap;
    private _itemAcc = createHashMap;
    private _wpnAcc  = createHashMap;
    private _groups  = [];

    {
        private _grp = group _x;
        _groups pushBackUnique _grp;

        // magazinesAmmoFull lists every magazine once, including the ones loaded into a weapon
        // (magazines leaves those out). A magazine loaded into a disposable launcher is skipped:
        // the launcher is stocked as a whole weapon below and already comes with it.
        {
            _x params ["_magazineClass", "", "_loaded", "", "_location"];
            if (!_loaded || {[_location] call FUNC(resolveDisposableLauncher) isEqualTo ""}) then {
                _magAcc set [_magazineClass, (_magAcc getOrDefault [_magazineClass, 0]) + 1];
            };
        } forEach (magazinesAmmoFull _x);

        // Medical items are excluded here - they already have their own
        // dedicated crates (medical_alpha/bravo/charlie), so counting them
        // into support too would just duplicate them across two crate types
        {
            if (getNumber (configFile >> "CfgWeapons" >> _x >> "ACE_isMedicalItem") != 1) then {
                _itemAcc set [_x, (_itemAcc getOrDefault [_x, 0]) + 1];
            };
        } forEach (items _x);

        // Truly single-use launchers are carried/lost as a whole weapon
        // rather than a reloadable magazine - track those separately from
        // the magazine scan above so they can be resupplied as a weapon.
        // Accumulate under the resolved crate-safe classname, since the one
        // actually carried can be any of the launcher's 3 registered states
        {
            private _crateClass = [_x] call FUNC(resolveDisposableLauncher);
            if (_crateClass != "") then {
                _wpnAcc set [_crateClass, (_wpnAcc getOrDefault [_crateClass, 0]) + 1];
            };
        } forEach (weapons _x);
    } forEach _players;

    private _groupCount  = count _groups;
    private _multiplier  = GVAR(quantityMultiplier);
    private _db_ammo       = [];
    private _db_grenades   = [];
    private _db_at         = [];
    private _db_explosives = [];
    private _db_support    = [];

    // Classify and average magazines into their categories
    {
        private _avg = round ((_magAcc get _x) / _groupCount * _multiplier);
        if (_avg > 0) then {
            switch ([_x] call FUNC(classifyMag)) do {
                case "ammo":       { _db_ammo       pushBack [_x, _avg] };
                case "grenades":   { _db_grenades   pushBack [_x, _avg] };
                case "at":         { _db_at         pushBack [_x, _avg] };
                case "explosives": { _db_explosives pushBack [_x, _avg] };
            };
        };
    } forEach (keys _magAcc);

    // All inventory items go to support
    {
        private _avg = round ((_itemAcc get _x) / _groupCount * _multiplier);
        if (_avg > 0) then {
            _db_support pushBack [_x, _avg];
        };
    } forEach (keys _itemAcc);

    // Registered single-use launcher weapons go alongside their ammo in "at"
    {
        private _avg = round ((_wpnAcc get _x) / _groupCount * _multiplier);
        if (_avg > 0) then {
            _db_at pushBack [_x, _avg];
        };
    } forEach (keys _wpnAcc);

    GVAR(db) = createHashMapFromArray [
        ["ammo", _db_ammo],
        ["grenades", _db_grenades],
        ["at", _db_at],
        ["explosives", _db_explosives],
        ["support", _db_support]
    ];

    LOG_5("Scan complete. ammo=%1 grenades=%2 at=%3 explosives=%4 support=%5",
        count _db_ammo,count _db_grenades,count _db_at,count _db_explosives,count _db_support);

    GVAR(db_init) = true;

    // The database only exists on the server otherwise - clients need their
    // own copy so the ACE action's condition can hide crate types with
    // nothing to fill them without a round trip to the server. HashMaps
    // aren't natively network-transparent, so it's flattened to an array of
    // [key, value] pairs and rebuilt with createHashMapFromArray on the client.
    // JIP with a fixed ID: late joiners get the database too, and a rebuild replaces
    // the queued copy instead of adding another one.
    [QGVAR(dbUpdated), [GVAR(db) toArray false], QGVAR(dbUpdated)] call CBA_fnc_globalEventJIP;

    // Local, server-only signal for mission scripts that want to call
    // spawnCrate as soon as it's safe to do so, without listening to the
    // full (client-facing) dbUpdated payload.
    [QGVAR(dbReady), []] call CBA_fnc_localEvent;
}, [], _delay] call CBA_fnc_waitAndExecute;
