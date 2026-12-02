/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_building_event_LocalPlayerBuildingEventHandler;

import jall;
static import org_allbinary_game_layer_RTSLayerEvent;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_game_layer_building_event_BuildingEventListenerInterface;

class LocalPlayerBuildingEventHandler : org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler
{
    alias RTSLayerEvent = org_allbinary_game_layer_RTSLayerEvent.RTSLayerEvent;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias BuildingEventListenerInterface = org_allbinary_game_layer_building_event_BuildingEventListenerInterface.BuildingEventListenerInterface;
    private static __gshared LocalPlayerBuildingEventHandler jcell_eventHandler;
    private static ref LocalPlayerBuildingEventHandler eventHandler() { jclinit(); return jcell_eventHandler; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_eventHandler = new LocalPlayerBuildingEventHandler();
}
    static if (__traits(hasMember, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process") && __traits(getOverloads, org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler, "process").length > 0) alias process = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler.process;
    

    this()
    {
    }
    

    static LocalPlayerBuildingEventHandler getInstance()
    {
        return LocalPlayerBuildingEventHandler.eventHandler;
    }
    

    override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
    {
        BuildingEventListenerInterface buildingEventListenerInterface = (jcast!(BuildingEventListenerInterface)(eventListenerInterface));
        buildingEventListenerInterface.onBuildingEvent(jcast!(RTSLayerEvent)(eventObject));
    }
}

