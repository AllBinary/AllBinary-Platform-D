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
module org_allbinary_game_layer_waypoint_WorkWaypoint;

import jall;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPosition;
static import org_allbinary_game_layer_geological_resources_GeologicalResource;
static import org_allbinary_game_layer_unit_UnitLayer;
static import org_allbinary_game_layer_unit_UnitWaypointBehavior;
static import org_allbinary_media_audio_WorkSound;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_game_layer_waypoint_Waypoint;
static import org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable;

class WorkWaypoint : org_allbinary_game_layer_waypoint_Waypoint.Waypoint
{
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias GeologicalGeographicMapCellPosition = org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPosition.GeologicalGeographicMapCellPosition;
    alias GeologicalResource = org_allbinary_game_layer_geological_resources_GeologicalResource.GeologicalResource;
    alias UnitLayer = org_allbinary_game_layer_unit_UnitLayer.UnitLayer;
    alias UnitWaypointBehavior = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior;
    alias WorkSound = org_allbinary_media_audio_WorkSound.WorkSound;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias Waypoint = org_allbinary_game_layer_waypoint_Waypoint.Waypoint;
    alias WaypointInfoHudPaintable = org_allbinary_game_layer_waypoint_WaypointInfoHudPaintable.WaypointInfoHudPaintable;
    private static __gshared Integer jcell_ID;
    static ref Integer ID() { jclinit(); return jcell_ID; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_ID = SmallIntegerSingletonFactory.getInstance().getAt(25);
}
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint.Waypoint, "visit") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint.Waypoint, "visit").length > 0) alias visit = org_allbinary_game_layer_waypoint_Waypoint.Waypoint.visit;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint.Waypoint, "getType") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint.Waypoint, "getType").length > 0) alias getType = org_allbinary_game_layer_waypoint_Waypoint.Waypoint.getType;
    

    this(PathFindingLayerInterface ownerLayer)
    {
        super(ownerLayer, WorkSound.getInstance());
    }
    

    void visit(UnitLayer unitLayer)
    {
        if (unitLayer.getGroupInterface()[0] != this.ownerLayer.getGroupInterface()[0]) {
            return;
        }
        int size = this.getConnectedWaypointList().size();
        if (size > 0) {
            BasicArrayList occupyList = this.ownerLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList();
            bool outOfResources = true;
            GeologicalGeographicMapCellPosition geologicalGeographicMapCellPosition;
            GeologicalResource geologicalResource;
            for (int index = occupyList.size(); --index >= 0; ) {
                geologicalGeographicMapCellPosition = jcast!(GeologicalGeographicMapCellPosition)(occupyList.get(index));
                geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource();
                if (geologicalResource.getTotal() >= 1) {
                    outOfResources = false;
                    int maxResourceLoad = cast(int) (unitLayer.getMaxResourceLoad());
                    geologicalResource.remove(maxResourceLoad);
                    unitLayer.setLoad(maxResourceLoad);
                }
            }
            WaypointInfoHudPaintable waypointInfoHudPaintable = jcast!(WaypointInfoHudPaintable)(this.ownerLayer.getHudPaintable());
            if (this.ownerLayer is waypointInfoHudPaintable.getRtsLayer()) {
                waypointInfoHudPaintable.updateSelectionInfo();
            }
            if (!outOfResources) {
                UnitWaypointBehavior unitWaypointBehavior = jcast!(UnitWaypointBehavior)(unitLayer.getWaypointBehavior());
                RTSLayer rtsLayer;
                while (this.getConnectedWaypointList().size() > 0) {
                    rtsLayer = jcast!(RTSLayer)(this.getConnectedWaypointList().get(0));
                    if (rtsLayer.isDestroyed()) {
                        this.getConnectedWaypointList().remove(rtsLayer);
                    } else {
                        unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                        break;
                    }
                }
            }
        }
    }
    

    override int getType()
    {
        return 2;
    }
}

