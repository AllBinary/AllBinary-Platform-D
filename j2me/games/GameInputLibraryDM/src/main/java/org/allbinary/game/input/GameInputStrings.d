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
module org_allbinary_game_input_GameInputStrings;

import jall;

class GameInputStrings : JObjectBase
{
    string PROCESS_INPUT = "processInput";
    string KEY_PRESSED = "keyPressed";
    string KEY_RELEASED = "keyReleased";
    string KEY_REPEATED = "keyRepeated";
    string ON_PRESS_GAME_KEY = "onPressGameKeyEvent";
    string ON_DOWN_GAME_KEY = "onDownGameKeyEvent";
    string ON_UP_GAME_KEY = "onUpGameKeyEvent";
    string NO_KEY = "Key Code Not Mapped For Game: ";
    string ADD_KEY_EVENT = "addGameKeyEvent";
    string REMOVE_KEY_EVENT = "removeGameKeyEvent";
    string STRAFE_LEFT = "strafeLeft";
    string STRAFE_RIGHT = "strafeRight";
    string PROCESS_MOTION_INPUT = "processMotionInput";
    string UDPATE_CURRENT_TOUCH_INPUT_FACTORY = "updateCurrentTouchInputFactory";
    string ENABLE_PLAYER_GAME_INPUTS = "Enabling PlayerGameInputs: ";
    string ENABLE_PLAYER_GAME_INPUT = "Enabling PlayerGameInput: ";
    private static __gshared GameInputStrings jcell_instance;
    private static ref GameInputStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameInputStrings();
}
    

    static GameInputStrings getInstance()
    {
        return GameInputStrings.instance;
    }
}

