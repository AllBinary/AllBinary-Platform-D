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
module org_allbinary_media_graphics_geography_map_platform_BasicPlatormGeographicMapCellTypeFactory;

import jall;
static import java_util_Enumeration;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_EnumerationUtil;
static import org_allbinary_media_graphics_geography_map_platform_BasicPlatormGeographicMapCellType;

class BasicPlatormGeographicMapCellTypeFactory : org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory
{
    alias Enumeration = java_util_Enumeration.Enumeration;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias EnumerationUtil = org_allbinary_util_EnumerationUtil.EnumerationUtil;
    alias BasicPlatormGeographicMapCellType = org_allbinary_media_graphics_geography_map_platform_BasicPlatormGeographicMapCellType.BasicPlatormGeographicMapCellType;
    private EnumerationUtil enumerationUtil;
    BasicPlatormGeographicMapCellType BLOCK_CELL_TYPE;
    BasicPlatormGeographicMapCellType JUMP_THRU_CELL_TYPE;
    BasicPlatormGeographicMapCellType LADDER_CELL_TYPE;
    private int maxTileId;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicPlatormGeographicMapCellTypeFactory()
{
    this.enumerationUtil = EnumerationUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getStartType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getStartType").length > 0) alias getStartType = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getStartType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEndType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEndType").length > 0) alias getEndType = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getEndType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEmptyType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEmptyType").length > 0) alias getEmptyType = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getEmptyType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "isPath") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "isPath").length > 0) alias isPath = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.isPath;
    

    this(ABHashtable tileTypeToTileIdsMap, int maxTileId)
    {
        this.jfields_BasicPlatormGeographicMapCellTypeFactory();
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT);
        this.maxTileId = maxTileId;
        new GeographicMapCellType(0, 0);
        BasicPlatormGeographicMapCellType BLOCK_CELL_TYPE = BasicPlatormGeographicMapCellType.createType(1);
        BasicPlatormGeographicMapCellType JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicPlatormGeographicMapCellType LADDER_CELL_TYPE = BLOCK_CELL_TYPE;
        string PLATFORM = "Platform";
        string JUMP_TRHU = "JumpThru";
        string LADDER = "Ladder";
        Enumeration enumeration = tileTypeToTileIdsMap.keys();
        BasicArrayList idsWithTypeList;
        string key;
        BasicPlatormGeographicMapCellType basicPlatormGeographicMapCellType;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            key = jstringOf(this.enumerationUtil.nextElement(enumeration));
            this.logUtil.putF(key, this, commonStrings.INIT);
            idsWithTypeList = jcast!(BasicArrayList)(tileTypeToTileIdsMap.get(key));
            basicPlatormGeographicMapCellType = new BasicPlatormGeographicMapCellType(idsWithTypeList);
            if (jstring_equals(key, PLATFORM)) {
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if (jstring_equals(key, JUMP_TRHU)) {
                JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if (jstring_equals(key, LADDER)) {
                LADDER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE;
        this.LADDER_CELL_TYPE = LADDER_CELL_TYPE;
        new GeographicMapCellType(this.maxTileId - 1, 0);
        new GeographicMapCellType(this.maxTileId - 2, 0);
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
        return 0;
    }
    

    override bool isPath(GeographicMapCellType cellType)
    {
        if (cellType.getType() == 0) {
            return true;
        }
        return false;
    }
}

