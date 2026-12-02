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
module org_allbinary_media_graphics_geography_map_CachingGeographicMapCellPositionFactory;

import jall;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;

class CachingGeographicMapCellPositionFactory : org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory
{
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactory.GeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory, "createInstance") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory, "createInstance").length > 0) alias createInstance = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory.createInstance;
    

    this(BasicGeographicMap geographicMapInterface)
    {
        super(geographicMapInterface);
    }
    

    override GeographicMapCellPosition createInstance(int i_column, int i_row, int width, int height)
    {
        ABHashtable hashtable = GeographicMapCellPositionFactory.getHashtable();
        string cellPositionKey = CellPosition.toStringColRow(i_column, i_row);
        JObject cellPositionCanBeNull = hashtable.get(cellPositionKey);
        if (cellPositionCanBeNull is null) {
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance(this.geographicMapInterface, i_column, i_row, this.getColumns(), this.getRows(), width, height);
            this.geographicMapCellPositionArray[i_row][i_column] = jcast!(GeographicMapCellPosition)(cellPositionCanBeNull);
            hashtable.put(cellPositionKey, cellPositionCanBeNull);
        }
        return jcast!(GeographicMapCellPosition)(cellPositionCanBeNull);
    }
}

