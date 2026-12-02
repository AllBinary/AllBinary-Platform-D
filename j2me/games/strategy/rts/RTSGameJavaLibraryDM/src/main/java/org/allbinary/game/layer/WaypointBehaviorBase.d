/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_WaypointBehaviorBase;

import jall;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_waypoint_WaypointBase;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_tick_TickableInterface;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_game_layer_PathFindingLayerInterface;

class WaypointBehaviorBase : JObjectBase, org_allbinary_game_tick_TickableInterface.TickableInterface
{
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias WaypointBase = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias TickableInterface = org_allbinary_game_tick_TickableInterface.TickableInterface;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    private BasicArrayList ownedWaypointList;
    bool waypointOverridesAttacking = true;
    private WaypointBase waypoint;
    private BasicArrayList steeringVisitorList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WaypointBehaviorBase()
{
    this.waypoint = WaypointBase.NULL_WAYPOINT_BASE;
    this.steeringVisitorList = new BasicArrayListD();
}
    

    this()
    {
        this.jfields_WaypointBehaviorBase();
        this.ownedWaypointList = new BasicArrayListS(1);
    }
    

    string getName()
    {
        return jclassName(this);
    }
    

    bool isRunning()
    {
        return false;
    }
    

    void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
    }
    

    BasicArrayList getOwnedWaypointList()
    {
        return this.ownedWaypointList;
    }
    

    WaypointBase getWaypoint()
    {
        return this.waypoint;
    }
    

    void setWaypoint(WaypointBase waypoint)
    {
        this.waypoint = waypoint;
    }
    

    BasicArrayList getSteeringVisitorList()
    {
        return this.steeringVisitorList;
    }
    

    string getMovementLogicAsString()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isInSensorRange(CollidableDestroyableDamageableLayer layerInterface, int targetDistance)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string getCurrentTargetingStateString()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isTrackingWaypoint()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellPosition getCurrentPathGeographicMapCellPosition()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellHistory getCurrentGeographicMapCellHistory()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isWaypointOverridesAttacking()
    {
        return this.waypointOverridesAttacking;
    }
    

    GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool needToMove()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setWaypointPathsList(BasicArrayList waypointPathsList)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getWaypointPathsList()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setTarget(PathFindingLayerInterface layerInterface)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setTargetWithDistance(PathFindingLayerInterface layerInterface, int anotherTargetDistance)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void clearTarget()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void updatePathOnTargetMove(string reason)
    {
    }
}

