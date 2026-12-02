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
module org_allbinary_media_graphics_geography_map_topview_BasicTopViewGeographicMapCellTypeFactory;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_HashtableUtil;
static import org_allbinary_media_graphics_geography_map_topview_BasicTopViewGeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_topview_BasicTopViewGeographicMapStrings;

class BasicTopViewGeographicMapCellTypeFactory : org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias RaceTrackGeographicMapCellType = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias HashtableUtil = org_allbinary_util_HashtableUtil.HashtableUtil;
    alias BasicTopViewGeographicMapCellType = org_allbinary_media_graphics_geography_map_topview_BasicTopViewGeographicMapCellType.BasicTopViewGeographicMapCellType;
    alias BasicTopViewGeographicMapStrings = org_allbinary_media_graphics_geography_map_topview_BasicTopViewGeographicMapStrings.BasicTopViewGeographicMapStrings;
    BasicTopViewGeographicMapCellType BLOCK_CELL_TYPE;
    BasicTopViewGeographicMapCellType OFF_MAP_CELL_TYPE;
    BasicTopViewGeographicMapCellType FLOOR_CELL_TYPE;
    BasicTopViewGeographicMapCellType DOOR_CELL_TYPE;
    BasicTopViewGeographicMapCellType STAIRS_UP_CELL_TYPE;
    BasicTopViewGeographicMapCellType STAIRS_DOWN_CELL_TYPE;
    BasicTopViewGeographicMapCellType OTHER_CELL_TYPE;
    private int maxTileId;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getStartType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getStartType").length > 0) alias getStartType = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getStartType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEndType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEndType").length > 0) alias getEndType = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getEndType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEmptyType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEmptyType").length > 0) alias getEmptyType = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getEmptyType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "isPath") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "isPath").length > 0) alias isPath = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.isPath;
    

    this(ABHashtable tileTypeToTileIdsMap, int maxTileId)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        this.maxTileId = maxTileId;
        BasicTopViewGeographicMapStrings basicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings.getInstance();
        GeographicMapCellTypeFactory geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
        GeographicMapCellType[] geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray();
        int type = 0;
        if (geographicMapCellTypeArray[type] is null) {
            new RaceTrackGeographicMapCellType(CommonStrings.getInstance().UNKNOWN, type, 999, 0);
        } else {
        }
        BasicTopViewGeographicMapCellType BLOCK_CELL_TYPE = BasicTopViewGeographicMapCellType.createType(basicTopViewGeographicMapStrings.DEFAULT, 1, 1);
        BasicTopViewGeographicMapCellType OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType FLOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType DOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType OTHER_CELL_TYPE = BLOCK_CELL_TYPE;
        JObject[] keyArray = HashtableUtil.getInstance().getKeysAsArray(tileTypeToTileIdsMap);
        int size = cast(int) keyArray.length;
        BasicArrayList idsWithTypeList;
        string key;
        BasicTopViewGeographicMapCellType basicPlatormGeographicMapCellType;
        for (int index = 0; index < size; index++) {
            key = jstringOf(keyArray[index]);
            idsWithTypeList = jcast!(BasicArrayList)(tileTypeToTileIdsMap.get(key));
            if (jstring_equals(key, basicTopViewGeographicMapStrings.WALL)) {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000);
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (jstring_equals(key, basicTopViewGeographicMapStrings.OFF_MAP)) {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001);
                OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (jstring_equals(key, basicTopViewGeographicMapStrings.FLOOR)) {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1);
                FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (jstring_equals(key, basicTopViewGeographicMapStrings.DOOR)) {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1);
                DOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (jstring_equals(key, basicTopViewGeographicMapStrings.STAIRS_UP)) {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1);
                STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (jstring_equals(key, basicTopViewGeographicMapStrings.STAIRS_DOWN)) {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1);
                STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (jstring_equals(key, basicTopViewGeographicMapStrings.OTHER)) {
                basicPlatormGeographicMapCellType = new BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1);
                OTHER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE;
        this.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE;
        this.DOOR_CELL_TYPE = DOOR_CELL_TYPE;
        this.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE;
        this.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE;
        this.OTHER_CELL_TYPE = OTHER_CELL_TYPE;
        type = this.maxTileId - 1;
        if (geographicMapCellTypeArray[type] is null) {
            new RaceTrackGeographicMapCellType(commonStrings.START, type, 1, 0);
        } else {
        }
        type = this.maxTileId - 2;
        if (geographicMapCellTypeArray[type] is null) {
            new RaceTrackGeographicMapCellType(commonStrings.START, type, 1, 0);
        } else {
        }
    }
    

    override int getStartType()
    {
        return this.maxTileId - 1;
    }
    

    override int getEndType()
    {
        return this.maxTileId - 2;
    }
    

    override int getEmptyType()
    {
        return this.FLOOR_CELL_TYPE.getTypes()[0];
    }
    

    override bool isPath(GeographicMapCellType cellType)
    {
        if (this.FLOOR_CELL_TYPE.isType(cellType)) {
            return true;
        }
        return false;
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append("key: WALL/BLOCK_CELL_TYPE: ").append(jstr(this.BLOCK_CELL_TYPE)).append("key: FLOOR_CELL_TYPE: ").append(jstr(this.FLOOR_CELL_TYPE)).append("key: OTHER_CELL_TYPE: ").append(jstr(this.OTHER_CELL_TYPE)).append("key: OFF_MAP_CELL_TYPE: ").append(jstr(this.OFF_MAP_CELL_TYPE)).append("key: DOOR_CELL_TYPE: ").append(jstr(this.DOOR_CELL_TYPE)).append("key: STAIRS_DOWN_CELL_TYPE: ").append(jstr(this.STAIRS_DOWN_CELL_TYPE)).append("key: STAIRS_UP_CELL_TYPE: ").append(jstr(this.STAIRS_UP_CELL_TYPE)));
    }
}

