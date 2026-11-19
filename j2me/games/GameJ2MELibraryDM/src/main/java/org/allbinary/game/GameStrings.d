/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_game_GameStrings;

import jall;

class GameStrings : JObjectBase
{
    string PROCESS_TICK = "processTick";
    string ON_GAME_INITIALIZED = "onGameInitialized";
    string UPDATESURFACE = "updateSurface";
    string ON_SET_DISPLAYABLE = "onSetDisplayable";
    string UNPAUSE = "unPause";
    string TOGGLE_MENU = "toggleMenu";
    string SET_GAME_OVER = "setGameOver";
    string GAME_STATE = "Game State: ";
    string SET_GAME_STATE = "setGameState";
    string STOP_GAME_CANVAS_RUNNABLE_INTERFACE = "stopGameCanvasRunnableInterface";
    private static __gshared GameStrings jcell_instance;
    private static ref GameStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameStrings();
}
    

    static GameStrings getInstance()
    {
        return GameStrings.instance;
    }
}

