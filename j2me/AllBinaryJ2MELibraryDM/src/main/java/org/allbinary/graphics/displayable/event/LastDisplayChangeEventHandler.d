/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_graphics_displayable_event_LastDisplayChangeEventHandler;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventListener;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;

class LastDisplayChangeEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias DisplayChangeEventListener = org_allbinary_graphics_displayable_event_DisplayChangeEventListener.DisplayChangeEventListener;
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    private static __gshared LastDisplayChangeEventHandler jcell_SINGLETON;
    private static ref LastDisplayChangeEventHandler SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new LastDisplayChangeEventHandler();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    static LastDisplayChangeEventHandler getInstance()
    {
        return LastDisplayChangeEventHandler.SINGLETON;
    }
    

    this()
    {
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        DisplayChangeEventListener displayChangeEventListener = (jcast!(DisplayChangeEventListener)(eventListenerInterface));
        displayChangeEventListener.onDisplayChangeEvent(jcast!(DisplayChangeEvent)(eventObject));
    }
}

