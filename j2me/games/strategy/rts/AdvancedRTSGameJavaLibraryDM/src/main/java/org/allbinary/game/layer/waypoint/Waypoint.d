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
module org_allbinary_game_layer_waypoint_Waypoint;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_RTSLayerEvent;
static import org_allbinary_game_layer_building_event_BuildingEventListenerInterface;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_unit_UnitWaypointBehavior;
static import org_allbinary_game_media_graphics_geography_map_racetrack_PathFindingInfoFactory;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGenerator;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;
static import org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathsCacheFactory;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_media_graphics_geography_pathfinding_PathGenerator;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_layer_waypoint_WaypointBase;

class Waypoint : org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, org_allbinary_game_layer_building_event_BuildingEventListenerInterface.BuildingEventListenerInterface
{
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias RTSLayerEvent = org_allbinary_game_layer_RTSLayerEvent.RTSLayerEvent;
    alias BuildingEventListenerInterface = org_allbinary_game_layer_building_event_BuildingEventListenerInterface.BuildingEventListenerInterface;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias UnitWaypointBehavior = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior;
    alias PathFindingInfoFactory = org_allbinary_game_media_graphics_geography_map_racetrack_PathFindingInfoFactory.PathFindingInfoFactory;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias CustomMapGenerator = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGenerator.CustomMapGenerator;
    alias RaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap;
    alias BasicGeographicMapExtractedPathsCacheFactory = org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathsCacheFactory.BasicGeographicMapExtractedPathsCacheFactory;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias PathGenerator = org_allbinary_media_graphics_geography_pathfinding_PathGenerator.PathGenerator;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias WaypointBase = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase;
    LogUtil logUtil;
    BasicArrayListUtil basicArrayListUtil;
    PathFindingLayerInterface ownerLayer;
    private BasicArrayList endList;
    private BasicArrayList[][] paths;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Waypoint()
{
    this.logUtil = LogUtil.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    this.endList = this.basicArrayListUtil.getImmutableInstance();
    this.paths = this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "getPathsListFromCacheOnly") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "getPathsListFromCacheOnly").length > 0) alias getPathsListFromCacheOnly = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.getPathsListFromCacheOnly;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "getPathsListRunnable") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "getPathsListRunnable").length > 0) alias getPathsListRunnable = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.getPathsListRunnable;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "onEvent") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "onEvent").length > 0) alias onEvent = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.onEvent;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "reset") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "reset").length > 0) alias reset = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.reset;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "visit") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase, "visit").length > 0) alias visit = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase.visit;
    

    this(PathFindingLayerInterface ownerLayer, Sound sound)
    {
        super(sound);
        this.jfields_Waypoint();
        this.ownerLayer = ownerLayer;
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(allBinaryGameLayerManager);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        if (this.paths !is this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY) {
            throw jthrowable(new JRuntimeException());
        }
        this.endList = this.ownerLayer.getEndGeographicMapCellPositionList();
        this.paths = new BasicArrayList[][](tiledLayer.getColumns(), tiledLayer.getRows());
        this.clearPaths();
    }
    

    void releaseCachedPaths()
    {
        for (int columnIndex = cast(int) this.paths.length; --columnIndex >= 0; ) {
            for (int rowIndex = cast(int) this.paths.length; --rowIndex >= 0; ) {
                BasicArrayList pathsList = this.paths[columnIndex][rowIndex];
                if (pathsList !is this.basicArrayListUtil.getImmutableInstance()) {
                    BasicGeographicMapExtractedPathsCacheFactory.getInstance().release(pathsList);
                }
            }
        }
    }
    

    override BasicArrayList getPathsListFromCacheOnly(GeographicMapCellPosition geographicMapCellPosition)
    {
        return this.paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()];
    }
    

    override BasicArrayList getPathsListRunnable(GeographicMapCellPosition geographicMapCellPosition)
    {
        BasicArrayList pathsList = this.paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()];
        if (pathsList is this.basicArrayListUtil.getImmutableInstance()) {
            pathsList = this.createPaths(geographicMapCellPosition);
            this.paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()] = pathsList;
        }
        return pathsList;
    }
    

    GeographicMapCellPosition getEndGeographicMapCellPosition(GeographicMapCellPosition startGeographicMapCellPosition)
    {
        GeographicMapCellPosition endGeographicMapCellPosition = jcast!(GeographicMapCellPosition)(this.basicArrayListUtil.getRandom(this.endList));
        if (startGeographicMapCellPosition is endGeographicMapCellPosition) {
            for (int index = this.endList.size() - 1; index >= 0; index--) {
                endGeographicMapCellPosition = jcast!(GeographicMapCellPosition)(this.endList.get(index));
                if (startGeographicMapCellPosition !is endGeographicMapCellPosition) {
                    break;
                }
            }
        }
        return endGeographicMapCellPosition;
    }
    

    private BasicArrayList createPaths(GeographicMapCellPosition startGeographicMapCellPosition)
    {
        if (this.endList.size() == 0) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        GeographicMapCellPosition endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition is null) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        if (startGeographicMapCellPosition is endGeographicMapCellPosition) {
            if (this.ownerLayer.shouldHandleStartSameAsEnd()) {
                return this.basicArrayListUtil.getImmutableInstance();
            } else {
                throw jthrowable(new JException("Start should not be End: " ~ jstr(this.endList.size())));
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
        BasicArrayList list = PathGenerator.getInstance().getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2);
        if (list.size() < 1) {
            throw jthrowable(new JException("Path may have been cleared by clearing caching"));
        }
        return list;
    }
    

    override void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onBuildingEvent(RTSLayerEvent event)
    {
        this.clearPaths();
    }
    

    private void clearPaths()
    {
        for (int columnIndex = cast(int) this.paths.length; --columnIndex >= 0; ) {
            for (int rowIndex = cast(int) this.paths.length; --rowIndex >= 0; ) {
                this.paths[columnIndex][rowIndex] = this.basicArrayListUtil.getImmutableInstance();
            }
        }
    }
    

    override void reset()
    {
        this.getConnectedWaypointList().clear();
        this.releaseCachedPaths();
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

