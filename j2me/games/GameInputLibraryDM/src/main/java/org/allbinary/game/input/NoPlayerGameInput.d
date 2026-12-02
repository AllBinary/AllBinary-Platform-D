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
module org_allbinary_game_input_NoPlayerGameInput;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_input_PlayerGameInput;

class NoPlayerGameInput : org_allbinary_game_input_PlayerGameInput.PlayerGameInput
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    private static __gshared NoPlayerGameInput jcell_SINGLETON;
    private static ref NoPlayerGameInput SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NoPlayerGameInput();
}
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onDownGameKeyEvent") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onDownGameKeyEvent").length > 0) alias onDownGameKeyEvent = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.onDownGameKeyEvent;
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onUpGameKeyEvent") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onUpGameKeyEvent").length > 0) alias onUpGameKeyEvent = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.onUpGameKeyEvent;
    

    static NoPlayerGameInput getInstance()
    {
        return NoPlayerGameInput.SINGLETON;
    }
    

    this()
    {
        super(new BasicArrayListD(), new BasicArrayListD(), -1);
    }
    

    override void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }
    

    override void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
    }
}

