/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory;

import jall;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_waypoint_event_WaypointEventHandler;

class WaypointEventHandlerFactory : JObjectBase
{
    alias Group = org_allbinary_game_identification_Group.Group;
    alias WaypointEventHandler = org_allbinary_game_layer_waypoint_event_WaypointEventHandler.WaypointEventHandler;
    private static __gshared WaypointEventHandler[] jcell_eventHandlerArray;
    private static ref WaypointEventHandler[] eventHandlerArray() { jclinit(); return jcell_eventHandlerArray; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_eventHandlerArray = jtyped(cast(WaypointEventHandler[])[new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler()]);
}
    

    static WaypointEventHandler getInstance(Group groupInterface)
    {
        int groupId = cast(int) (groupInterface.getGroupId());
        return WaypointEventHandlerFactory.eventHandlerArray[groupId];
    }
    

    static void removeAll()
    {
        for (int index = cast(int) WaypointEventHandlerFactory.eventHandlerArray.length - 1; index >= 0; index--) {
            WaypointEventHandlerFactory.eventHandlerArray[index].removeAllListeners();
        }
    }
}

