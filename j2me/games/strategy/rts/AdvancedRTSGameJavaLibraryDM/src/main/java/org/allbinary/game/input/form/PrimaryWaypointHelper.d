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
module org_allbinary_game_input_form_PrimaryWaypointHelper;

import jall;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_waypoint_WaypointLayer;

class PrimaryWaypointHelper : JObjectBase
{
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias WaypointLayer = org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer;
    private PathFindingLayerInterface waypointLayer;
    private static __gshared PrimaryWaypointHelper jcell_instance;
    private static ref PrimaryWaypointHelper instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PrimaryWaypointHelper();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PrimaryWaypointHelper()
{
    this.waypointLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
}
    

    static PrimaryWaypointHelper getInstance()
    {
        return PrimaryWaypointHelper.instance;
    }
    

    this()
    {
        this.jfields_PrimaryWaypointHelper();
    }
    

    PathFindingLayerInterface getWaypointLayer()
    {
        return this.waypointLayer;
    }
    

    void setWaypointLayer(WaypointLayer waypointLayer)
    {
        this.waypointLayer = waypointLayer;
    }
}

