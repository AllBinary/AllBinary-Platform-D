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
module org_allbinary_media_graphics_geography_map_racetrack_NullRaceTrackGeographicMap;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_layer_Layer;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;

class NullRaceTrackGeographicMap : JObjectBase, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterface.RaceTrackGeographicMapInterface
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellPositionFactoryInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias RaceTrackGeographicMapInterface = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterface.RaceTrackGeographicMapInterface;
    alias RaceTrackInfo = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo.RaceTrackInfo;
    alias RaceTrackData = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData.RaceTrackData;
    private static __gshared NullRaceTrackGeographicMap jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP;
    static ref NullRaceTrackGeographicMap NULL_RACE_TRACK_GEOGRAPHIC_MAP() { jclinit(); return jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP = new NullRaceTrackGeographicMap();
}
    

    Integer getId()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    string getName()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void reset()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    AllBinaryTiledLayer getAllBinaryTiledLayer()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool getCellPositionsAt(Layer layer, GeographicMapCellPosition[][] currentCellPositionArray, GeographicMapCellPosition[][] cellPositionArray)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellPosition getCellPositionAtXY(int x, int y)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getCellTypeFromMapCellTypeInt(int cellTypeId)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellType getCellTypeAtXY(int x, int y)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellType getCellTypeAt(GeographicMapCellPosition geographicMapCellPosition)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellPositionFactoryInterface getGeographicMapCellPositionFactoryInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicColor getForegroundBasicColor()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicColor getBackgroundBasicColor()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    RaceTrackInfo getRaceTrackInfo()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setRaceTrackInfo(RaceTrackInfo aRaceTrackInfo)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    RaceTrackData getRaceTrackData()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setRaceTrackData(RaceTrackData raceTrackData)
    {
        throw jthrowable(new JRuntimeException());
    }
}

