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
module org_allbinary_game_layer_waypoint_WaypointInfoHudPaintableSingleton;

import jall;
static import org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable;

class WaypointInfoHudPaintableSingleton : JObjectBase
{
    alias WaypointInfoHudPaintable = org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable;
    private static __gshared WaypointInfoHudPaintable jcell_instance;
    private static ref WaypointInfoHudPaintable instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new WaypointInfoHudPaintable();
}
    

    static WaypointInfoHudPaintable getInstance()
    {
        return WaypointInfoHudPaintableSingleton.instance;
    }
}

