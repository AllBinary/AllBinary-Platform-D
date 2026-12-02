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
module org_allbinary_game_midlet_DemoGameMidletEventHandler;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_game_midlet_DemoGameMidletEventListener;
static import org_allbinary_game_midlet_DemoGameMidletEvent;

class DemoGameMidletEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias DemoGameMidletEventListener = org_allbinary_game_midlet_DemoGameMidletEventListener.DemoGameMidletEventListener;
    alias DemoGameMidletEvent = org_allbinary_game_midlet_DemoGameMidletEvent.DemoGameMidletEvent;
    private static __gshared DemoGameMidletEventHandler jcell_gameKeyEventHandler;
    private static ref DemoGameMidletEventHandler gameKeyEventHandler() { jclinit(); return jcell_gameKeyEventHandler; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_gameKeyEventHandler = new DemoGameMidletEventHandler();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    this()
    {
    }
    

    static DemoGameMidletEventHandler getInstance()
    {
        return DemoGameMidletEventHandler.gameKeyEventHandler;
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        DemoGameMidletEventListener demoGameMidletEventListener = jcast!(DemoGameMidletEventListener)(eventListenerInterface);
        demoGameMidletEventListener.onDemoGameMidletEvent(jcast!(DemoGameMidletEvent)(eventObject));
    }
}

