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
module org_allbinary_game_layer_waypoint_Waypoint2LogHelper;

import jall;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_WaypointBehaviorBase;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayList;

class Waypoint2LogHelper : JObjectBase
{
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private static __gshared Waypoint2LogHelper jcell_instance;
    private static ref Waypoint2LogHelper instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new Waypoint2LogHelper();
}
    

    static Waypoint2LogHelper getInstance()
    {
        return Waypoint2LogHelper.instance;
    }
    

    void initRange(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int closeRange, int sensorRange)
    {
    }
    

    void processPossibleTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface layerInterface, int anotherTargetDistance, bool isShorterThanCurrentTargetDistance, bool isCurrentTargetDestroyed)
    {
    }
    

    void processSetTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface layerInterface, int anotherTargetDistance)
    {
    }
    

    void processPossibleTargetCloser(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface layerInterface, int anotherTargetDistance)
    {
    }
    

    void setTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface layerInterface, int anotherTargetDistance)
    {
    }
    

    void setTargetPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void setTargetPathIgnoreNewPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2)
    {
    }
    

    void processWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface targetLayer, int size)
    {
    }
    

    void processWaypointTracked(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2)
    {
    }
    

    void processWaypointTrackedVisit(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition geographicMapCellPosition)
    {
    }
    

    void processWaypointTrackedWithoutProgress(PathFindingLayerInterface associatedAdvancedRTSGameLayer, string reason)
    {
    }
    

    void wander(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void targetDestroyed(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void processTargeting(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy)
    {
    }
    

    void processTargetingNonWayPoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy)
    {
    }
    

    void removeWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface waypointLayer, string reason)
    {
    }
    

    void removeWaypointList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, BasicArrayList list)
    {
    }
    

    void removeWaypointClear(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void clearTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void addWaypointFromUser(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer)
    {
    }
    

    void targetMovedSoRetarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
}

