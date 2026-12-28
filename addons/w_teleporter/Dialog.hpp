class RscButton;
class RscCombo;
class RscFrameworkBackground;
class RscListBox;

class RscFrameworkTeleporter {
    idd = -1;
    movingEnable = 0;
    enableSimulation = 1;
    controlsBackground[] = {
        "Background"
    };
    controls[] = {
        "ListPlayers",
        "ComboOptions",
        "ButtonTeleport"
    };

    onLoad = QUOTE(call FUNC(onLoad));

    class Background: RscFrameworkBackground {
        x = QUOTE(MIDX - 7.5 * CELLW);
        y = QUOTE(MIDY - 8 * CELLH);
        w = 15 * CELLW;
        h = 16 * CELLH;
    };

    class ListPlayers: RscListBox {
        idc = 10;
        x = QUOTE(MIDX - 7 * CELLW);
        y = QUOTE(MIDY - 7.5 * CELLH);
        w = 14 * CELLW;
        h = 12 * CELLH;
        sizeEx = SIZEEX;
        rowHeight = CELLH;
        onLBSelChanged = QUOTE(call FUNC(onListPlayersSelChanged));
    };

    class ComboOptions: RscCombo {
        idc = 20;
        x = QUOTE(MIDX - 7 * CELLW);
        y = QUOTE(MIDY + 5 * CELLH);
        w = 14 * CELLW;
        h = 1 * CELLH;
        wholeHeight = 5 * CELLH;
        sizeEx = SIZEEX;
        onLBSelChanged = QUOTE(call FUNC(onListOptionsSelChanged));
    };

    class ButtonTeleport: RscButton {
        idc = 30;
        x = QUOTE(MIDX - 7 * CELLW);
        y = QUOTE(MIDY + 6.5 * CELLH);
        w = 14 * CELLW;
        h = 1 * CELLH;
        shadow = 0;
        sizeEx = SIZEEX;
        text = "Teleportieren";
        onButtonClick = QUOTE(call FUNC(onButtonTeleportClick));
    };
};
