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
module org_allbinary_layer_event_ScrollMapEventHandler;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_layer_event_ScrollMapEventListenerInterface;
static import org_allbinary_layer_event_ScrollMapEvent;

class ScrollMapEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias ScrollMapEventListenerInterface = org_allbinary_layer_event_ScrollMapEventListenerInterface.ScrollMapEventListenerInterface;
    alias ScrollMapEvent = org_allbinary_layer_event_ScrollMapEvent.ScrollMapEvent;
    private static __gshared ScrollMapEventHandler jcell_SINGLETON;
    private static ref ScrollMapEventHandler SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new ScrollMapEventHandler();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    this()
    {
    }
    

    static ScrollMapEventHandler getInstance()
    {
        return ScrollMapEventHandler.SINGLETON;
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        ScrollMapEventListenerInterface scrollMapEventListenerInterface = (jcast!(ScrollMapEventListenerInterface)(eventListenerInterface));
        scrollMapEventListenerInterface.onMoveEvent(jcast!(ScrollMapEvent)(eventObject));
    }
}

