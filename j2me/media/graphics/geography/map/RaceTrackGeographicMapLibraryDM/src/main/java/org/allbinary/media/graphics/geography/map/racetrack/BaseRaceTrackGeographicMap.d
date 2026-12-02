/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;

class BaseRaceTrackGeographicMap : org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterface.RaceTrackGeographicMapInterface
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPositionBaseFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory.GeographicMapCellPositionBaseFactory;
    alias GeographicMapCellPositionFactoryInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias RaceTrackGeographicMapInterface = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterface.RaceTrackGeographicMapInterface;
    alias RaceTrackInfo = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo.RaceTrackInfo;
    alias RaceTrackData = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData.RaceTrackData;
    LogUtil logUtil;
    private RaceTrackInfo raceTrackInfo;
    private RaceTrackData raceTrackData;
    private BasicGeographicMap miniGeographicMap;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BaseRaceTrackGeographicMap()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getId") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getId").length > 0) alias getId = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap.getId;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getName") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getName").length > 0) alias getName = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap.getName;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "reset") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "reset").length > 0) alias reset = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap.reset;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getAllBinaryTiledLayer") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getAllBinaryTiledLayer").length > 0) alias getAllBinaryTiledLayer = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap.getAllBinaryTiledLayer;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getCellTypeFromMapCellTypeInt") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getCellTypeFromMapCellTypeInt").length > 0) alias getCellTypeFromMapCellTypeInt = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap.getCellTypeFromMapCellTypeInt;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getCellTypeAt") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getCellTypeAt").length > 0) alias getCellTypeAt = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap.getCellTypeAt;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getForegroundBasicColor") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getForegroundBasicColor").length > 0) alias getForegroundBasicColor = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap.getForegroundBasicColor;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getBackgroundBasicColor") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap, "getBackgroundBasicColor").length > 0) alias getBackgroundBasicColor = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap.getBackgroundBasicColor;
    

    this(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData, AllBinaryTiledLayer tiledLayer, BasicGeographicMap miniGeographicMap, GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory)
    {
        super(raceTrackInfo.getId(), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo.getForegroundBasicColor(), raceTrackInfo.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        this.jfields_BaseRaceTrackGeographicMap();
        this.raceTrackInfo = raceTrackInfo;
        this.raceTrackData = raceTrackData;
        this.miniGeographicMap = miniGeographicMap;
        AllBinaryTiledLayer miniTiledLayer = this.miniGeographicMap.getAllBinaryTiledLayer();
        if (miniTiledLayer.getColumns() != this.getGeographicMapCellPositionFactory().getColumns()) {
            string error = jstr(new StringMaker().append("RaceTrackMap has incorrect Mini Map columns: ").appendint(miniTiledLayer.getColumns()).append(" != ").appendint(this.getGeographicMapCellPositionFactory().getColumns()));
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            throw jthrowable(new JException(error));
        }
        if (miniTiledLayer.getRows() != this.getGeographicMapCellPositionFactory().getRows()) {
            string error = "RaceTrackMap has incorrect Mini Map rows";
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            throw jthrowable(new JException(error));
        }
    }
    

    RaceTrackInfo getRaceTrackInfo()
    {
        return this.raceTrackInfo;
    }
    

    void setRaceTrackInfo(RaceTrackInfo aRaceTrackInfo)
    {
        this.raceTrackInfo = aRaceTrackInfo;
    }
    

    void setMiniBasicGeographicMap(BasicGeographicMap miniBasicGeographicMap)
    {
        this.miniGeographicMap = miniBasicGeographicMap;
    }
    

    BasicGeographicMap getMiniBasicGeographicMap()
    {
        return this.miniGeographicMap;
    }
    

    RaceTrackData getRaceTrackData()
    {
        return this.raceTrackData;
    }
    

    void setRaceTrackData(RaceTrackData raceTrackData)
    {
        this.raceTrackData = raceTrackData;
    }
    

    override Integer getId()
    {
        return super.getId();
    }
    

    override string getName()
    {
        return super.getName();
    }
    

    override void reset()
    {
        super.reset();
    }
    

    override AllBinaryTiledLayer getAllBinaryTiledLayer()
    {
        return super.getAllBinaryTiledLayer();
    }
    

    override int getCellTypeFromMapCellTypeInt(int cellTypeId)
    {
        return super.getCellTypeFromMapCellTypeInt(cellTypeId);
    }
    

    override GeographicMapCellType getCellTypeAt(GeographicMapCellPosition cellPosition)
    {
        return super.getCellTypeAt(cellPosition);
    }
    

    override BasicColor getForegroundBasicColor()
    {
        return super.getForegroundBasicColor();
    }
    

    override BasicColor getBackgroundBasicColor()
    {
        return super.getBackgroundBasicColor();
    }
}

