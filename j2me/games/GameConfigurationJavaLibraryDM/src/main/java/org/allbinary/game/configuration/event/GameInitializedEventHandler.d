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
module org_allbinary_game_configuration_event_GameInitializedEventHandler;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_game_configuration_event_GameInitializedListenerInterface;
static import org_allbinary_game_configuration_event_GameInitializedEvent;

class GameInitializedEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias GameInitializedListenerInterface = org_allbinary_game_configuration_event_GameInitializedListenerInterface.GameInitializedListenerInterface;
    alias GameInitializedEvent = org_allbinary_game_configuration_event_GameInitializedEvent.GameInitializedEvent;
    private static __gshared GameInitializedEventHandler jcell_gameKeyEventHandler;
    private static ref GameInitializedEventHandler gameKeyEventHandler() { jclinit(); return jcell_gameKeyEventHandler; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_gameKeyEventHandler = new GameInitializedEventHandler();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    this()
    {
    }
    

    static GameInitializedEventHandler getInstance()
    {
        return GameInitializedEventHandler.gameKeyEventHandler;
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        GameInitializedListenerInterface gameInitializedListenerInterface = (jcast!(GameInitializedListenerInterface)(eventListenerInterface));
        gameInitializedListenerInterface.onGameInitialized(jcast!(GameInitializedEvent)(eventObject));
    }
}

