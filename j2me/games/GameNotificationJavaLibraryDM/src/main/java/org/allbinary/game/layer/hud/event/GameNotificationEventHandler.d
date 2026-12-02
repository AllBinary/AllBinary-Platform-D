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
module org_allbinary_game_layer_hud_event_GameNotificationEventHandler;

import jall;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_NullEventListener;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_hud_event_GameNotificationListenerInterface;
static import org_allbinary_game_layer_hud_event_GameNotificationEvent;

class GameNotificationEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias NullEventListener = org_allbinary_logic_util_event_NullEventListener.NullEventListener;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GameNotificationListenerInterface = org_allbinary_game_layer_hud_event_GameNotificationListenerInterface.GameNotificationListenerInterface;
    alias GameNotificationEvent = org_allbinary_game_layer_hud_event_GameNotificationEvent.GameNotificationEvent;
    bool enabled = true;
    private static __gshared GameNotificationEventHandler jcell_instance;
    private static ref GameNotificationEventHandler instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameNotificationEventHandler();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "removeAllListeners").length > 0) alias removeAllListeners = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.removeAllListeners;
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    this()
    {
    }
    

    override void removeAllListeners()
    {
        EventListenerInterface eventListenerInterface = NullEventListener.NULL_EVENT_LISTENER;
        BasicArrayList list = this.eventListenerInterfaceList;
        if (list.size() > 0) {
            eventListenerInterface = jcast!(EventListenerInterface)(list.objectArray[0]);
        }
        super.removeAllListeners();
        if (eventListenerInterface !is NullEventListener.NULL_EVENT_LISTENER) {
            this.addListenerInterface(eventListenerInterface);
        }
    }
    

    static GameNotificationEventHandler getInstance()
    {
        return GameNotificationEventHandler.instance;
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        if (!this.enabled) {
            return;
        }
        GameNotificationListenerInterface gameNotificationListenerInterface = jcast!(GameNotificationListenerInterface)(eventListenerInterface);
        gameNotificationListenerInterface.onGameNotificationEvent(jcast!(GameNotificationEvent)(eventObject));
    }
}

