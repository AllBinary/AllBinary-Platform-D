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
module org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper;

import jall;
static import org_allbinary_game_layer_PathFindingLayerInterface;

class WaypointRunnableLogHelper : JObjectBase
{
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    private static __gshared WaypointRunnableLogHelper jcell_instance;
    private static ref WaypointRunnableLogHelper instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new WaypointRunnableLogHelper();
}
    

    static WaypointRunnableLogHelper getInstance()
    {
        return WaypointRunnableLogHelper.instance;
    }
    

    void start(PathFindingLayerInterface pathFindingLayerInterface)
    {
    }
    

    void end(PathFindingLayerInterface pathFindingLayerInterface)
    {
    }
}

