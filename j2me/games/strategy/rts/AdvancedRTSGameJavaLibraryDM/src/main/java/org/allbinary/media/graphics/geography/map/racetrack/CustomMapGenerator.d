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
module org_allbinary_media_graphics_geography_map_racetrack_CustomMapGenerator;

import jall;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_waypoint_WaypointLayer;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;

class CustomMapGenerator : org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase
{
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias WaypointLayer = org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias DropCellPositionHistory = org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory.DropCellPositionHistory;
    alias CustomMapGeneratorBase = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase;
    alias RaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap;
    private int[][] customMapArray;
    private RaceTrackGeographicMap raceTrackGeographicMap;
    private GeographicMapCellTypeFactory geographicMapCellTypeFactory;
    private DropCellPositionHistory dropCellPositionHistory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CustomMapGenerator()
{
    this.dropCellPositionHistory = DropCellPositionHistory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase, "copyMapIntoCustomMap") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase, "copyMapIntoCustomMap").length > 0) alias copyMapIntoCustomMap = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase.copyMapIntoCustomMap;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase, "getCustomType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase, "getCustomType").length > 0) alias getCustomType = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase.getCustomType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase, "getCustomMapArray") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase, "getCustomMapArray").length > 0) alias getCustomMapArray = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase.getCustomMapArray;
    

    this(RaceTrackGeographicMap raceTrackGeographicMap)
    {
        this.jfields_CustomMapGenerator();
        this.raceTrackGeographicMap = raceTrackGeographicMap;
        this.geographicMapCellTypeFactory = this.raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        int[][] mapArray = raceTrackGeographicMap.getRaceTrackData().getMapArray();
        int size2 = cast(int) mapArray[0].length;
        this.customMapArray = new int[][](cast(int) mapArray.length, size2);
        if (cast(int) mapArray.length != cast(int) this.customMapArray.length || cast(int) mapArray[0].length != cast(int) this.customMapArray[0].length) {
            throw jthrowable(new JException("Array Incorrect"));
        }
    }
    

    override void copyMapIntoCustomMap()
    {
        int[][] mapArray = this.raceTrackGeographicMap.getRaceTrackData().getMapArray();
        int startIndex2 = cast(int) mapArray[0].length - 1;
        for (int index = cast(int) mapArray.length - 1; index >= 0; index--) {
            for (int index2 = startIndex2; index2 >= 0; index2--) {
                this.customMapArray[index][index2] = this.getCustomType(index2, index, mapArray[index][index2]);
            }
        }
    }
    

    override int getCustomType(int column, int row, int currentType)
    {
        int emptyType = this.geographicMapCellTypeFactory.getEmptyType();
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory();
        CellPosition cellPosition = geographicMapCellPositionFactory.getAt(column, row);
        if (this.dropCellPositionHistory.isCellPositionWithDrop(cellPosition)) {
            AllBinaryLayer layer = this.dropCellPositionHistory.getLayerInterface(cellPosition);
            if (layer is AllBinaryLayer.NULL_ALLBINARY_LAYER) {
                return emptyType;
            }
            AdvancedRTSGameLayer rtsLayer = jcast!(AdvancedRTSGameLayer)(layer);
            if (!(rtsLayer.getType() == WaypointLayer.getStaticType())) {
                return emptyType;
            }
        }
        return currentType;
    }
    

    override int[][] getCustomMapArray()
    {
        return this.customMapArray;
    }
}

