/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_layer_NullPathFindingLayer;

import jall;
static import org_allbinary_animation_caption_CaptionAnimationHelperBase;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_waypoint_Waypoint2LogHelper;
static import org_allbinary_game_layer_waypoint_WaypointLogHelper;
static import org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_GeographicMapCellPositionAreaBase;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_game_layer_RTSLayer2LogHelper;
static import org_allbinary_game_layer_WaypointBehaviorBase;

class NullPathFindingLayer : JObjectBase, org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface
{
    alias CaptionAnimationHelperBase = org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias Waypoint2LogHelper = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper;
    alias WaypointLogHelper = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper;
    alias WaypointRunnableLogHelper = org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias GeographicMapCellPositionAreaBase = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias RTSLayer2LogHelper = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    private static __gshared NullPathFindingLayer jcell_NULL_PATH_FINDING_LAYER;
    static ref NullPathFindingLayer NULL_PATH_FINDING_LAYER() { jclinit(); return jcell_NULL_PATH_FINDING_LAYER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PATH_FINDING_LAYER = new NullPathFindingLayer();
}
    

    string getName()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getEndGeographicMapCellPositionList()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool shouldHandleStartSameAsEnd()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    SelectionHudPaintable getHudPaintable()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void handleCost(PathFindingLayerInterface ownerLayer)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    PathFindingLayerInterface getParentLayer()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    RTSLayer2LogHelper getRTSLayer2LogHelper()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setTarget(PathFindingLayerInterface targetGameLayer)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void init_(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setClosestGeographicMapCellHistory(BasicArrayList pathsList)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void teleportTo(GeographicMapCellPosition geographicMapCellPosition)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setLoad(int resource)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getSurroundingGeographicMapCellPositionList()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isSelected()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool shouldAddWaypointFromBuilding()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isShowMoreCaptionStates()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void trackTo(string reason)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void trackToDXY(int dx, int dy)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    TrackingEvent getTrackingEvent()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void allStop()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellPosition getCurrentGeographicMapCellPosition()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellPosition getTopLeftGeographicMapCellPosition()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    CaptionAnimationHelperBase getCaptionAnimationHelper()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    WaypointBehaviorBase getWaypointBehavior()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    WaypointLogHelper getWaypointLogHelper()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    Waypoint2LogHelper getWaypoint2LogHelper()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    WaypointRunnableLogHelper getWaypointRunnableLogHelper()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    Group[] getGroupInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isDestroyed()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getSourceId()
    {
        throw jthrowable(new JRuntimeException());
    }
}

