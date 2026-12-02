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
module org_allbinary_game_layer_waypoint_WaypointLayerInterface;

import jall;
static import org_allbinary_animation_caption_CaptionAnimationHelperBase;
static import org_allbinary_game_layer_WaypointBehaviorBase;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_waypoint_WaypointLogHelper;
static import org_allbinary_game_layer_waypoint_Waypoint2LogHelper;
static import org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper;

interface WaypointLayerInterface : JObject
{
    alias CaptionAnimationHelperBase = org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias WaypointLogHelper = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper;
    alias Waypoint2LogHelper = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper;
    alias WaypointRunnableLogHelper = org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper;
    void init_(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList);
    BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition);
    void setClosestGeographicMapCellHistory(BasicArrayList pathsList);
    void teleportTo(GeographicMapCellPosition geographicMapCellPosition);
    void setLoad(int resource);
    BasicArrayList getSurroundingGeographicMapCellPositionList();
    bool isSelected();
    bool shouldAddWaypointFromBuilding();
    bool isShowMoreCaptionStates();
    void trackTo(string reason);
    void trackToDXY(int dx, int dy);
    bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition);
    TrackingEvent getTrackingEvent();
    void allStop();
    bool isWaypointListEmptyOrOnlyTargets();
    GeographicMapCellPosition getCurrentGeographicMapCellPosition();
    GeographicMapCellPosition getTopLeftGeographicMapCellPosition();
    CaptionAnimationHelperBase getCaptionAnimationHelper();
    WaypointBehaviorBase getWaypointBehavior();
    WaypointLogHelper getWaypointLogHelper();
    Waypoint2LogHelper getWaypoint2LogHelper();
    WaypointRunnableLogHelper getWaypointRunnableLogHelper();
}

