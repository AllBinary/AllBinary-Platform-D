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
module org_allbinary_game_layer_waypoint_MultipassNoCacheWaypoint;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_RTSLayerEvent;
static import org_allbinary_game_layer_building_event_BuildingEventListenerInterface;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_unit_UnitWaypointBehavior;
static import org_allbinary_game_media_graphics_geography_map_racetrack_PathFindingInfoFactory;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGenerator;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;
static import org_allbinary_media_graphics_geography_pathfinding_MultipassState;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_media_graphics_geography_pathfinding_PathGenerator;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_layer_waypoint_WaypointBase;

class MultipassNoCacheWaypoint : org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, org_allbinary_game_layer_building_event_BuildingEventListenerInterface.BuildingEventListenerInterface
{
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias RTSLayerEvent = org_allbinary_game_layer_RTSLayerEvent.RTSLayerEvent;
    alias BuildingEventListenerInterface = org_allbinary_game_layer_building_event_BuildingEventListenerInterface.BuildingEventListenerInterface;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias UnitWaypointBehavior = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior;
    alias PathFindingInfoFactory = org_allbinary_game_media_graphics_geography_map_racetrack_PathFindingInfoFactory.PathFindingInfoFactory;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias CustomMapGenerator = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGenerator.CustomMapGenerator;
    alias RaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap;
    alias MultipassState = org_allbinary_media_graphics_geography_pathfinding_MultipassState.MultipassState;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias PathGenerator = org_allbinary_media_graphics_geography_pathfinding_PathGenerator.PathGenerator;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias WaypointBase = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase;
    LogUtil logUtil;
    PathFindingLayerInterface ownerLayer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MultipassNoCacheWaypoint()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "getPathFindingInfo") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "getPathFindingInfo").length > 0) alias getPathFindingInfo = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.getPathFindingInfo;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "getPathsList") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "getPathsList").length > 0) alias getPathsList = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.getPathsList;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "onEvent") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "onEvent").length > 0) alias onEvent = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.onEvent;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "reset") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "reset").length > 0) alias reset = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.reset;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "visit") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "visit").length > 0) alias visit = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.visit;
    

    this(PathFindingLayerInterface ownerLayer, Sound sound)
    {
        super(sound);
        this.jfields_MultipassNoCacheWaypoint();
        this.ownerLayer = ownerLayer;
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    }
    

    void releaseCachedPaths()
    {
    }
    

    override PathFindingInfo getPathFindingInfo(GeographicMapCellPosition geographicMapCellPosition)
    {
        GeographicMapCellPosition startGeographicMapCellPosition = geographicMapCellPosition;
        GeographicMapCellPosition endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition is null) {
            return PathFindingInfo.NULL_PATH_FINDING_INFO;
        }
        if (startGeographicMapCellPosition is endGeographicMapCellPosition) {
            if (this.ownerLayer.shouldHandleStartSameAsEnd()) {
                return PathFindingInfo.NULL_PATH_FINDING_INFO;
            } else {
                throw jthrowable(new JException("Start should not be End: " ~ jstr(endGeographicMapCellPosition)));
            }
        }
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.allBinaryGameLayerManagerP);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        RaceTrackGeographicMap raceTrackGeographicMap = jcast!(RaceTrackGeographicMap)(geographicMapInterface);
        GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        CustomMapGenerator customMapGenerator = jcast!(CustomMapGenerator)(raceTrackGeographicMap.getCustomMapGenerator());
        customMapGenerator.copyMapIntoCustomMap();
        int[][] customMapArray = customMapGenerator.getCustomMapArray();
        customMapArray[startGeographicMapCellPosition.getRow()][startGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getStartType();
        customMapArray[endGeographicMapCellPosition.getRow()][endGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getEndType();
        PathFindingInfo pathFindingInfo = PathFindingInfoFactory.getInstance().getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray);
        return pathFindingInfo;
    }
    

    override BasicArrayList getPathsList(GeographicMapCellPosition geographicMapCellPosition, PathFindingInfo pathFindingInfo, MultipassState multipassState)
    {
        try {
            if (pathFindingInfo is null) {
                this.logUtil.putF("pathFindingInfo: " ~ jstr(pathFindingInfo), this, "getPathsList");
                return BasicArrayListUtil.getInstance().getImmutableInstance();
            }
            GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.allBinaryGameLayerManagerP);
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            BasicArrayList list = PathGenerator.getInstance().createN(geographicMapInterface, pathFindingInfo, 2, multipassState);
            if (list !is null && list !is BasicArrayListUtil.getInstance().getImmutableInstance()) {
                if (list.size() < 1) {
                    throw jthrowable(new JException("Path may have been cleared by clearing caching"));
                }
                return list;
            }
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "getPathsList", e);
            return BasicArrayListUtil.getInstance().getImmutableInstance();
        }
        return null;
    }
    

    GeographicMapCellPosition getEndGeographicMapCellPosition(GeographicMapCellPosition startGeographicMapCellPosition)
    {
        BasicArrayList endList = this.ownerLayer.getEndGeographicMapCellPositionList();
        GeographicMapCellPosition endGeographicMapCellPosition = jcast!(GeographicMapCellPosition)(BasicArrayListUtil.getInstance().getRandom(endList));
        if (startGeographicMapCellPosition is endGeographicMapCellPosition) {
            for (int index = endList.size() - 1; index >= 0; index--) {
                endGeographicMapCellPosition = jcast!(GeographicMapCellPosition)(endList.get(index));
                if (startGeographicMapCellPosition !is endGeographicMapCellPosition) {
                    break;
                }
            }
        }
        return endGeographicMapCellPosition;
    }
    

    override void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onBuildingEvent(RTSLayerEvent event)
    {
    }
    

    override void reset()
    {
        this.getConnectedWaypointList().clear();
    }
    

    override void visit(PathFindingLayerInterface unitLayer)
    {
        if (unitLayer.getGroupInterface()[0] != this.ownerLayer.getGroupInterface()[0]) {
            return;
        }
        int size = this.getConnectedWaypointList().size();
        if (size > 0) {
            UnitWaypointBehavior unitWaypointBehavior = jcast!(UnitWaypointBehavior)(unitLayer.getWaypointBehavior());
            while (this.getConnectedWaypointList().size() > 0) {
                CollidableDestroyableDamageableLayer rtsLayer = jcast!(CollidableDestroyableDamageableLayer)(this.getConnectedWaypointList().get(0));
                if (rtsLayer.isDestroyed()) {
                    this.getConnectedWaypointList().remove(rtsLayer);
                } else {
                    unitLayer.handleCost(this.ownerLayer);
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                    break;
                }
            }
        }
    }
}

