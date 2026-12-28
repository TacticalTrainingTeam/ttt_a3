# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [6.4.0] - 2026-12-28

### Added

* Counterari - Add `ttt_counterari_fnc_addFriendlyArtillery` function and `ttt_counterari_addFriendlyArtillery` event to register artillery for counter-battery fire without a module (#703) by Andx667
* Fieldmanual - Add condensed EloKa entry (#704) by Andx667
* Fieldmanual - Add "Feldhandbuch" item (`ttt_fieldmanual_handbook`) that opens the field manual as a book via ACE self-interaction (#705) by Andx667
* Fieldmanual - Add KAM medic (Bravo) and doctor (Charlie) quick guides in a new "Sanitätsdienst" chapter (#706) by Andx667
* Fieldmanual - Add infantry basics (radio, rules of engagement, key bindings) from the pocket card (#707) by Andx667
* Fieldmanual - Add Marder, Puma, Farben und Markierungen, Konvoi, Milan, GraMaWa, MG3-Lafette, Minensperre, Sprengen, Drohnen and Außenlast entries (#710) by Andx667
* Performance - Add `performance` addon with setting `ttt_performance_disableRemoteSensors` (default on) that disables remote sensors on player clients (#662) by Andx667
* W_Shields - Add `ttt_w_shields_fnc_shieldVehicle` to add or remove a vehicle shield on every machine (#713) by Andx667

### Changed

* cTab - Change `ctab_irl_connect_enabled` so clients can override it, e.g. when the DLL is blocked (#711) by Andx667
* Counterari - Change fired artillery rounds to send only the unit and magazine to the server, and skip non-artillery weapons before sending (#703) by Andx667
* Counterari - Change "enemy artillery still busy" warning to log once per fire mission instead of once per round (#703) by Andx667
* Fieldmanual - Change handbook icon to show the TTT logo (#708) by Andx667
* Fieldmanual - Change handbook name to "Feldhandbuch" and reopen it on the last selected page (#709) by Andx667
* Fieldmanual - Change entries to an SOP quick reference with checklists, formats and radio calls, and split the engineer entry into Kampfpionier and EOD (#710) by Andx667
* MPLS - Change loadout saving to joining, every player death and disconnect, the periodic save every 10 minutes is removed (#712) by Andx667
* Screenshot Mode - Change cTab reopen wait to `CBA_fnc_waitUntilAndExecute` (#686) by Andx667

### Deprecated

* Counterari - Deprecate the `ttt_counterari_counterFire` event, use `ttt_counterari_fnc_addFriendlyArtillery` instead (#703) by Andx667

### Fixed

* Compat RNT - Fix MG3 dismantle using an undefined variable (#714) by Andx667
* Counterari - Fix no counter-battery fire when a friendly gun becomes local to a player who joined mid-mission (#703) by Andx667
* Counterari - Fix artillery without ammo not being skipped in a fire mission (#720) by Andx667
* Effects - Fix condensed breath ZEN module stacking JIP events when placed again (#713) by Andx667
* Effects - Fix empty tooltip of the storm type (#720) by Andx667
* Fieldmanual - Fix swapped German airway treatment in Erste Hilfe and the dead wiki link of the helicopter entry (#710) by Andx667
* MPLS - Fix disconnect save never running on a dedicated server (#712) by Andx667
* Resupply - Fix players who join later only seeing medical crates (#713) by Andx667
* Resupply - Fix crates getting too little ammunition when Zeus, spectator or headless client slots are present (#715) by Andx667
* W_Shields - Fix excessive network traffic from the Eden vehicle shield attribute (#713) by Andx667

### Removed

* Compat ACRE - Remove the addon and its Arsenal radio tab; the tab is provided by newer ACRE2 releases (#591) by Andx667

## [6.3.1] - 2026-11-18

### Added

* Compat RNT - Add BWMod MG3 belts (120 round belt box and belt pouch, also with tracers) to the MG3 tripod (#699) by Andx667
* Docs - Add user manuals for MG3 tripod, GMW, Milan and M120 (#696) by Andx667

### Changed

* Compat RNT - Change GMW optic to hide the heading readout (#700) by Andx667
* Compat RNT - Change MG3 tripod mount and disassemble times to fixed values, the CBA settings are removed (#698) by Andx667

### Fixed

* Compat RNT - Fix M120 calling a non-existent disassembly function (#697) by Andx667

## [6.3.0] - 2026-11-18

### Added

* Common - Add seat lock events, a generic map action and an event to remove a backpack from a vehicle cargo (#643) by Andx667
* Compat BWA3 - Add unlimited load capacity to Dingo 2, Eagle IV, Leopard 2, Multi, Panzerhaubitze 2000 and Puma (#692) by Andx667
* Compat BWA3 - Add MK30 AP/HE muzzles, more HE damage, adjusted magazine sizes, 1000 round MG5 belt (loaded by the Puma together with the MELLS Spike LR) and better visible P2A1 flares (#649) by Andx667
* Compat BWA3 - Add Leopard commander optics (Warrior FOV, green TI), reduced optics HUD and driver compass (#647) by Andx667
* Compat BWA3 - Add Puma config: Warrior optics, default HE ammo, reduced optics HUD, driver compass and map action (#648) by Andx667
* Compat BWA3 - Add Puma MUSS with louder warning and turret rotation, rear view cameras, missile direction on the radar and vehicle numbers (#648) by Andx667
* Compat RNT - Add unlimited load capacity to the Marder (#692) by Andx667
* Compat RNT - Add Milan handling to the Marder (assemble, load and unload from the cargo, reload after every shot, 4 tubes in the cargo) and to the dismounted Milan (tripod assembles an empty Milan, tube is loaded as ammunition) (#691) by Andx667
* Compat RNT - Add higher commander and loader seats, TOW/MG3 seat switching, automatic camonet and reduced HUD to Wiesel MK20 and TOW (#644) by Andx667
* Compat RNT - Add Wiesel TOW reloading with Milan tubes by the loader, or by the commander if no loader seat is occupied (#644) by Andx667
* Compat RNT - Add AP/HE muzzles to the Redd MK20 (#644) by Andx667
* Compat RNT - Add Marder rear ramp: vehicle is locked while the ramp is closed, open/close actions, "open ramp" Eden attribute, and exit through the hatches (#645) by Andx667
* Compat RNT - Add higher commander seat, automatic camonet, reduced HUD and Metis Enhanced map action to the Marder (#645) by Andx667
* Compat RNT - Add Metis Enhanced map action to Fuchs and Wolf (#646) by Andx667
* Compat RNT - Add turn out/in shortcut to Luchs (#646) by Andx667
* Compat RNT - Add ACE CSW belt, proxy weapon and magazine groups to the GMW (#646) by Andx667
* Docs - Add user manuals for Marder and Puma (#693) by Andx667
* Smoke Launcher - Add smoke launcher firing by gunner and commander with ammo display for Leopard 2, Puma and Marder, plus a MUSS mode with automatic smoke for the Puma, which is the new default (#690) by Andx667

### Changed

* Compat RNT - Change Wiesel MK20 and Wiesel TOW: turrets are stabilized again, the forced `stabilizedInAxes = 0` is removed (#644) by Andx667
* Compat RNT - Change Marder config: initial zeroing 800 m (#645) by Andx667
* Compat RNT - Change Fuchs: turrets are stabilized again, the forced `stabilizedInAxes = 0` is removed (#646) by Andx667
* General - Change public functions to declare typed params (#688) by Andx667

## [6.2.0] - 2026-11-04

### Added

* Drone Crafting - Add FPV drone crafting addon with Eden module and ZEN actions (#675) by Andx667

### Changed

* Common - Change addIntel to use a CBA global event instead of remoteExec (#626) by Andx667
* Effects - Change storm to send one setSkill event per AI unit (#667) by Andx667
* General - Fix hemtt warnings (#665) by Andx667

### Fixed

* Compat FPV - Fix missing inventory pictures for FPV drone items (#677) by Andx667
* Effects - Fix storm JIP event never being removed (#668) by Andx667
* Effects - Fix storm picking null and dead entities (#670) by Andx667
* RSR - Remove duplicate CfgDigVehicles configuration (#664) by Andx667

## [6.1.0] - 2026-10-20

### Added

* Common - Add TTT Logos in HQ (#641) by Andx667
* Dismantle - Add completion sound effect (#627) by Andx667
* Resupply - Add database rebuild function and ZEN context menu entry (#659) by Andx667

### Changed

* Docs - Fix nav to match addons (#633) by Andx667
* General - Stop stale PFHs, add `stopFlakFire` and narrow M120 remoteExec (#650) by Andx667

### Fixed

* Dismantle - Fix function headers and guard against already-dismantled targets (#627) by Andx667
* Resupply - Fix 3DEN Attribute (#642) by Andx667
* Surrender - Fix DropWeapon module value causing Number/Bool type error (#632) by Andx667
* UAV Link - Fix `isNull` type error spamming the RPT when stopping tracking (#640) by Andx667

### Removed

* Compat XEH - Remove Addon (#610) by Andx667

## [6.0.1] - 2026-10-06

### Fixed

* W Shields - Fix popWindows 3DEN attribute spamming params errors (#630) by Andx667

## [6.0.0] - 2026-09-30

### Added

* Facilty Framework - Add new Component (#599) by Andx667
* MPLS - Add Zeus Enhanced support for loadout management and revert functionality (#601) by Andx667
* Resupply - Add new Component (#575) by Andx667
* UAV Link - Add UAV control function with distance-based connection management (#568) by Andx667

### Changed

* Assets - Refactor class names to use GVAR macros for consistency and maintainability (#598) by Andx667
* Counter Ari - Refactor counter-battery modules for improved functionality and clarity (#593) by Andx667
* Field Manual - Fix and Improve multiple Aspects (#607) by Andx667

### Fixed

* ClearHud - Fix Hotkey (#612) by Andx667
* Effects - Fix and Improve Code (#595) by Andx667
* General - Fix class name casing and group handling in loadout scan (#623) by Andx667
* Surrender - Fix Area and function logic (#594) by Andx667
* W Shields - Fix and improve shields (#600) by Andx667

### Removed

* Compat FPV - Remove component (#624) by Andx667

## [5.4.2] - 2026-08-20

### Changed

* Screenshot Mode - Improve cTab handling (#597) by Andx667
* Settings - Impove settings handling for improved reliability and diagnostics (#596) by Andx667
* ClearHud - Refactor (#590) by Andx667
* Compat USP - Refactor (#592) by Andx667
* General - Combine private declaration and assignment (#589) by Andx667

### Fixed

* Settings - Fix medical preset respecting missions (#603) by Andx667

## [5.4.1] - 2026-08-10

### Changed

* Settings - Improve Settings, Fix Settings call (#586) by Andx667

## [5.4.0] - 2026-08-07

### Added

* Compat USP/ACRE - Add Rightside Panel to arsenal (#579) by Andx667

### Changed

* General - Improve Code (#578) by Andx667
* General - Remove signal, drone, medical tarps (#584) by Andx667

### Fixed

* Compat USP - Fix UBC Errors (#582) by Andx667
* Settings - Improve Medical Settings (#580) by Andx667

## [5.3.0] - 2026-07-19

### Added

* Drone Panel - Add new Component (#571) by Andx667
* Surrender - Add new Component (#569) by Andx667
* Tagging2map - Add new Component (#572) by Andx667

### Changed

* Advanced Slingloading - Remove Addon (#555) by Andx667
* Advanced Towing - Remove Addon (#556) by Andx667
* Field Manual - Cleanup (#566) by Andx667
* Surrender - Improve Code (#570) by Andx667

### Fixed

* Field Manual - Allow Links to TTT Wiki (#564) by Andx667

## [5.2.1] - 2026-06-21

### Changed

* MPLS - Add Loadout Overview to Briefing Screen (#558) by Andx667

### Fixed

* Settings - Fix default (#560) by Andx667

## [5.2.0] - 2026-06-09

### Added

* Field Manual - Add KAM First Aid Guide (#421) by Andx667
* Settings - Add settings addon (#551) by Andx667

### Changed

* Field Manual - Add JTAC,EOD,FO, Logistic Entries (#550) by Andx667
* General - Clean Up Configs (#540) by Andx667

## [5.1.1] - 2026-03-29

### Changed

* Settings - Remove Module (#544) by Andx667

### Fixed

* Effects - Fix Condensed Breath Editor Module (#547) by EinStein501

## [5.1.0] - 2026-02-21

### Added

* Helmets - Add NVG Variants of Pilot Helmets (#531) by Andx667

### Changed

* Backpacks - Update pictures for Medic Backpack (#534) by Andx667
* General - Improve Docs (#535) by Andx667

## [5.0.1] - 2026-02-05

### Changed

* Compat FPV, Compat KAM - Add Skip, Change Name (#527) by Andx667

### Fixed

* Chat Commands - Fix `endmision`/`failmission` and Cleanup Addon (#525) by Andx667
* Settings - Fix Mod overriding settings from Mission (#526) by Andx667

## [5.0.0] - 2026-01-29

### Added

* Common - Add Custom PAK (#520) by Andx667
* New Component - Add CBA Settings Loader and Settings Files (#509) by Andx667
* New Component - Compat FPV (#522) by Andx667
* New Component - KAM Extension (#519) by Andx667

### Changed

* General - Fix warnings in `CfgPatches` by hemtt 1.18.1 (#515) by Andx667

## [4.10.0] - 2026-01-04

### Added

* New Component - Add cTab Message Templates (#502) by Andx667
* New Component - Full Screen Mission Loading (#506) by Andx667

### Changed

* 3CB Compat - Increase Range of Landrover Panama Minedetector to 25m (#511) by Andx667
* Compat USP - Improve various Aspects (#503) by Andx667
* Screenshot Mode - Add cTab comaptibility (#501) by Andx667
* Compat CUP Vehicles - Remove old bug fix (#513) by Andx667
* Compat RHS - Refactor and Improvement (#504) by Andx667
* Docs - Improve Workflow, Fix No Chain Docs (#508) by Andx667

### Fixed

* Compats - Fix `Updating Base Class` Errors (#512) by Andx667

## [4.9.1] - 2025-12-09

### Fixed

* Compat RHS - Fix Error (#497) by Andx667

## [4.9.0] - 2025-12-05

### Added

* Compat RnT/BWA3 - Add `allowFireOnLoad` property to M120 Mortar (#480) by Andx667
* New Component - Add "No Chain" (#491) by Andx667
* New Component - Add Compat USP (#492) by Andx667

### Changed

* Compats - Add missing `addonRootClass` Property (#493) by Andx667

## [4.8.1] - 2025-11-26

### Changed

* MPLS - Improve by applying loadout only in the same slot (#475) by Andx667

### Fixed

* Compat RHS - Fix `No entry 'bin\config.bin/CfgPatches/ttt_compat_rhs_usaf.units' ` (#476) by Andx667

## [4.8.0] - 2025-11-22

### Added

* Compat RHS - Add Balance fix for Uniforms, Vests, Headgear and Backpacks (#464) by Andx667
* General - Add listenable Events to many functions (#456) by Andx667

### Changed

* Discord Rich Presense - Add recursive Update and Improve Information (#463) by Andx667
* MPLS - Fix saving during Spectator (#472) by Andx667
* 3CB Compats - Refactor (#461) by Andx667
* CUP Units Compat - Remove Component (#462) by Andx667
* Chat Commands - skip when missing Metis Enhanced (#459) by Andx667
* Chatcommands - Remove Zeus Command (#460) by Andx667
* Compat RHS - Remove Change Helmet Functions (#465) by Andx667
* General - Improve on hemtt warnings (#468) by Andx667
* Docs - Improve Event and Function Descriptions (#469) by Andx667

### Fixed

* Common - Fix Zeusname in Composition (#471) by Andx667
* MPLS - Refactor (#455) by Andx667
* Signalpanel - Fix Stringtables (#466) by Andx667

## [4.7.0] - 2025-10-09

### Changed

* Building/Vehicle Shield - Add new Version from Gruppe-W (#450) by Andx667
* General - Improve some code (#447) by Andx667
* General - Use ACE Hints instead of of Vanilla (#449) by Andx667
* Docs - Add Function to sort Tables (#445) by Andx667

## [4.6.0] - 2025-09-28

### Changed

* Advanced Towing / Slingloading - Improve config lookup (#434) by Andx667
* Chat Commands - Change `requiredAddons` to load after Metis-Enhanced (#428) by Andx667
* Compat Cup Vehicles - Fix Config Style (#430) by Andx667
* Teleport - Change Spectator from Vanilla to ACE (#426) by Andx667
* common - Remove extra Units (#435) by Andx667
* Advanced Slingload - Improve docs (#436) by Andx667
* Common - Fix `setAISkillLevel`-Function docs (#438) by Andx667

### Fixed

* Advanced Slingloading - Fix double/triple cargo (#440) by Andx667
* Common - Fix `setAiSKillLevel` (#439) by Andx667

## [4.5.0] - 2025-09-13

### Added

* Compat CUP Vehicles - Add MLRS Fix (#422) by Andx667
* Field Manual - Add new component (#400) by Andx667

### Changed

* General - Remove unused external classes (#388) by Andx667
* docs - Fix internal Link (#420) by Andx667

### Fixed

* MPLS - Fix Error when loadout is saved while in Zeus (#424) by Andx667

## [4.4.0] - 2025-08-28

### Changed

* Effects - Update effects.md (#415) by EinStein501
* docs - cleanup and unify (#412) by Andx667
* docs - improve docs (#411) by Andx667

### Fixed

* Common - Improve `ttt_common_fnc_callReinforcements` (#408) by EinStein501
* common - Add medic crates to config.cpp (#414) by Andx667
* medic_backpack - Change Code (#413) by EinStein501

## [4.3.0] - 2025-08-14

### Added

* Backpacks - Add larger Medic Bagpack (#403) by GWagner2021
* Common - Add new Medic Crates (#405) by Andx667

### Changed

* Backpacks - Refactor (#404) by Andx667

## [4.2.0] - 2025-08-01

### Added

* Chat Commands - Add new component (#396) by Andx667
* Common - Add `setAISkillLevel` Function (#394) by Andx667
* Common - Add `setAISkill` Function (#392) by Andx667
* Flags - Add carryable Flags with TTT Logos (#398) by Andx667
* signalpanel - Add Setting for Buildtime (#390) by Andx667

### Changed

* CUP Units Compatibility - Remove `trenches` compat (#348) by Andx667
* Common - Remove unused function `parseCSV` (#395) by Andx667
* Community Factions Project Compatibility - Remove Addon (#347) by Andx667
* MPLS - Increase time after JIP to apply loadout (#393) by Andx667

### Fixed

* Compat_xeh, Compat_tsp - Fixes interact_menu Error, Fixes xeh warning (#397) by Andx667
* MPLS - Improve Timers and Logging, Prevent HC from running it (#402) by Andx667

## [4.1.0] - 2025-06-28

### Changed

* w_buildingshield - Add debug output (#385) by Andx667
* insignias, common - Change for Partner Mod (#386) by Andx667
* main - Update required version (#383) by Andx667

## [4.0.0] - 2025-06-21

### Changed

* Spotlight - Change Spotlight for Arma 2.20 (#268) by Andx667

## [3.9.1] - 2025-06-15

### Added

* Compat BWA3 - Lock Broken NH-90 Seats (#373) by Andx667

### Fixed

* mpls - Fix saveLoadout being called from killed AI (#375) by Andx667

## [3.9.0] - 2025-06-04

### Added

* Common - Add Numbers to ACE Tagging (#367) by Andx667
* New Component - Add Mission-persistent Loadoutsystem (#369) by Andx667
* Screenshot mode - Add new Component (#363) by Andx667

### Changed

* GRAD Screenshotmode - Remove component (#365) by Andx667

## [3.8.0] - 2025-05-17

### Added

* common - Add Funny Pictures (#335) by Andx667
* common - Add `disableCollisionWith` Eventhandler for `ace_unconscious` (#305) by Andx667
* counterAri - Add new Component (#286) by Andx667
* insignias_tagging - Add Memes (#339) by Andx667

### Changed

* compat_bwa3 - Improve Anim Interaction (#349) by Andx667
* Allgemein - clean up all script components (#351) by Andx667
* intel - move `intel` to `common` (#334) by Andx667
* common, couterari - Improve Readme (#341) by Andx667

### Fixed

* common - `ttt_common_fnc_callReinforcements` fix default params (#337) by EinStein501
* dismantle - Fix Condition for action to display (#344) by Andx667

## [3.7.1] - 2025-05-03

### Changed

* general - Improve Code with hemtt pedantic suggestions (#331)

### Fixed

* comon - Fix `callReinforcements` params validation (#333)

## [3.7.0] - 2025-05-03

### Added

* New Component - Add ITC Compat for CUP Vehicles (M270) (#315)
* New Component - Add ITC Compat for BWA3 (PzH2000) (#300)
* New Component - Add ITC Compat for Vanilla (#320)
* common - Add Atmospheric Flak Fire Function (#321)

### Changed

* common - Improve Fortify GM Preset, Add Camping Preset (#319)
* general - Improve every readme (#322)
* compat_xeh - Remove obsolete PBW subaddon (#323)
* general - Remove unused privates (#326)

### Fixed

* common - Fix Parachute Crate being unplacable in zeus (#324)
* common - Fix `#adminVoted` and `#adminLogged` Slots, Remove extra Layer (#329)

## [3.6.0] - 2025-04-17

### Added

* common - Add Composition with HC, Zeus, Spectator, Respawn (#303)
* common - Add Crate with Parachutes and Altimeters (#308)
* compat_rnt - Add new Component (#235)
* compat_3cb_equipment - Add new Component (#311)

### Fixed

* effects - fix breath + colorCorrection (#301)
* rsr - fix function `removeTurretWeapon` (#310)

## [3.5.0] - 2025-04-04

### Added

* common - Add ACE fortify presets (#295)
* common - Add more units (#257)
* effects - Add effects module (#278)

### Changed

* Effects - General Improvements, Add ZEN Module (#292)
* common - Add UAV and Mark Crate (#288)
* uniforms - Improve Config, Add Platin Tropentarn (#291)
* compat_xeh - update compat for new breach version (#289)

### Fixed

* compat_3b_vehicles - Fix Inheritance (#294)
* insignias_tagging - Fix filename (#290)
* rsr - Fix texture path error (#283)

## [3.4.1] - 2025-03-22

### Fixed

* compat_cup_units - fix skip when cup is not loaded (#282)

## [3.4.0] - 2025-03-21

### Added

* compat_3cb_factions - Add new component (#233)
* compat_cup_units - Add new component (#232)
* effects - Add new component (#216)
* insignias_tagging - Add TTT emblems to ace tagging (#275)

### Changed

* general - Improve texture file names (#269)
* insignias - Improve Insignias & Tagging (#280)
* compat_rhs - Change call (#271)

## [3.3.0] - 2025-03-07

### Added

* common - Add TTT supply crates (#256)
* compat_bwa3 - Add ACRE Configs (#234)
* compat_cup_vehicles - Add ACRE Config to Boxer, Leopard 1, Leopard 2 (#236)
* compat_xeh_fix - Add CFP (#250)
* new component - Add clear hud (#249)

### Changed

* Uniforms - Change scope of uniforms to hide them in 3DEN (#253)
* general - Improve author Information (#246)
* Advanced Towing - Fix All Caps Warning in `SA_TOW_SUPPORTED_VEHICLES` (#251)
* clearhud - Change DIK include (#254)
* common - Change crate class name (#261)
* compat_cfp - Change structure (#225)
* compat_rhs - Change structure (#226)
* compat_vanilla - Change structure (#227)

### Fixed

* rsr_retex_cup - Fix snowcamo picture path (#252)

## [3.2.1] - 2025-02-20

### Added

* backpacks - Add previews (#241)
* compat_xeh_fix - Add XEH fix for jbad, RnT 120mm (#237)
* vests - Add previews (#242)

### Changed

* compat_bwa3 - change name (#228)
* general - Changed `_this` from calls that did not need it (#222)
* general - add `VERSION_CONFIG;` to addons (#230)
* general - remove unused stringtables (#245)
* main - minor cleanup (#243)

### Fixed

* compat_xeh - fix subaddons (#218)
* rsr - fix naming of subaddons (#217)
* teleport - Fix wrong `isNil` comparison (#239)

## [3.2.0] - 2025-02-06

### Added

* Neue Helminteraktionen für RHS Helme (Brille auf-/absetzen)
* TTT Silberunifrom in Tropen- und Wüstentarn hinzugefügt
* Funktion `ttt_common_fnc_callReinforcements` hinzugefügt (danke @EinStein501)

### Changed

* Allgemeine Verbesserungen
* Kistenbefüllenskript nach common verschoben - neuer Aufruf über `ttt_common_fnc_crateFiller`
* JIP spawnt automatisch am Respawn
* Betreten der Zuschauerkamera entfernt alle Gegenstände

### Fixed

* Vehicle Shield (Danke @Reimchen)
* Teleporter Übersetzungen

## [3.1.2] - 2025-01-17

### Changed

* Update issue templates (#129) by Andx667
* medic_vehicle, medic_backpack, repair, intel, signalpanel: ReadMe verbesserungen + kleine Fixes (#144) by EinStein501
* readme Verbesserungen (#145) by EinStein501
* tools - Rechtschreibung und Grammatik verbessert in Git Templates (#150) by Andx667
* compats - renamed folders to match Cfg inside (#152) by Andx667
* Allgemein - Update authors (#154) by Andx667

### Fixed

* fix stringtables that were broken from folder rename (#158) by Andx667
* signalpanel - fix default setting (#156) by Andx667
* Signs - Fix TTT signs and Violet flag (#148) by Andx667

## [3.1.1] - 2025-01-08

### Added

* Add repair facility vehicle (#137) by EinStein501

### Changed

* added images to signalpanel, buildingshield, vehicleshield, medic_backpack (#134) by Andx667
* Tools: Add Config Check, Stringtable check and fix errors found with them (#133) by Andx667

## [3.1.0] - 2025-01-06

### Added

* W-Framework Building Shield hinzugefügt - Danke an Miller und Gruppe W fürs zur Verfügung stellen des Skripts (#110) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/w_buildingshield
* W-Framework Vehicle Shield hinzugefügt - Danke an Miller und Gruppe W fürs zur Verfügung stellen des Skripts (#113) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/w_vehicleshield
* Alternative Uniform für Trupp Grün hinzugefügt (#94)
* TTT-Abzeichen als Insignias hinzugefügt (#93) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/insignias
* meta.cpp hinzugefügt (#115)
* Einige Fahrzeuge um sinnvolle Acre-Racks erweitert (#97)
* r_crate als Funktion hinzugefügt (#86) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/main
* GRAD_ScreenShotMode hinzugefügt - Danke Gruppe Adler fürs zu Verfügung stellen des Skripts (#120) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/grad_screenshotmode
* Signalplane hinzugefügt (#121) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/signalpanel
* medic_Backpack hinzugefügt (ehem. stein_MedicBackpack) (#72) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/medic_backpack
* medic_Vehicle hinzugefügt (ehem. stein_MedicVehicle) (#72) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/medic_vehicle
* dismantle hinzugefügt (ehem. andx_deconstruct) (#127) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/dismantle
* intel hinzugefügt (ehem. stein_intel) (#128) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/intel

### Changed

* Leuchtkraft von UGL und Mörserflares erhöht - danke an Gruppe Adler für die Configvorlage (#109)
* TTT-Teleporter Schaden deaktiviert (#91) https://github.com/TacticalTrainingTeam/ttt_a3/tree/master/addons/teleport
* Einstellung hinzugefügt um Discord Rich Presence/Aktivität abzuschalten (#61)
* Editor-Vorschaubilder für alle Fahrzeuge hinzugefügt (#98)

### Fixed

* Anzeigenamen für Fennek Aufklärung gefixt (#106)
* Editorsymbole für TTT Schilder und Fahnen repariert (#107)
* W_Vehicelshield Dev Nachricht entfernt, Dokumentation korrigiert (#131)

## [3.0.0] - 2024-12-30

### Added

* Übersetzung ins englische für alle TTT-Gegenstände und RSR-Fahrzeuge
* TTT-Helme als platzierbare Objekte im Editor
* Compat für CUP (Abnehmbare Gegenstände an einigen Fahrzeugen)
* Compat für CFP (Drahschneiderrucksäcke)
* Compat für 3CB-Factions (Abnehmbare Gegenstände an einigen Landrover)
* Compat für BWMod (Abnehmbare Rucksäcke am Eagle IV)
* Unterstützung für Discord Rich Presence
* Unterstützung für GRAD_Trenches zu RSR-Bergepanzer hinzugefügt
* Fennek (Aufklärung) in Bundeswehr-Tarnfarben, basierend auf ITC

### Changed

* Build-Prozess auf `hemtt` umgestellt
* Config-Dateien vereinfacht und bereinigt
* neuer W-Teleporter
* Spotlight
* Fahrzeuginventar bei RSR
* Umfangreiche Nutzung von Macros für besseren Code
* Konsolidiert auf eine TTT-Mod statt drei

### Removed

* fix_ai

### Fixed

* TTT Teleporter-Logik

## [2.1.0] - 2018-07-24

### Added

* Uniform Orange für BW Fraktionen
* Helme 7+8 in Flecktarn, Tropentarn, Desert, Woodland

### Removed

* TTT Einheiten
* TTT Gruppen
* TTT Fahrzeuge

## [2.0.2] - 2018-07-01

### Changed

* Improved usage of required addons to build correctly via MakePbo
* Use vanilla jet (instead of already removed EuroFighter or F-16)

### Fixed

* Classname errors (Launcher vs Luncher, Medic crate was Launcher)

## [2.0.1] - 2018-05-27

### Fixed

* Fixed Bug, which are caused by the structure change and update of the Repo or other mods

## [2.0.0] - 2018-01-12

### Changed

* Reworked TTT Mod
