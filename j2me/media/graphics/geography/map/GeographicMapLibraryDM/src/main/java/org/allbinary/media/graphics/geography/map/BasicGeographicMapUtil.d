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
module org_allbinary_media_graphics_geography_map_BasicGeographicMapUtil;

import jall;
static import org_allbinary_layer_Layer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;

class BasicGeographicMapUtil : JObjectBase
{
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    LogUtil logUtil;
    private static __gshared BasicGeographicMapUtil jcell_instance;
    private static ref BasicGeographicMapUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicGeographicMapUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicGeographicMapUtil()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_BasicGeographicMapUtil();
}
    

    static BasicGeographicMapUtil getInstance()
    {
        return BasicGeographicMapUtil.instance;
    }
    

    int getBorderingRow(int direction, GeographicMapCellPosition oldGeographicMapCellPosition)
    {
        int LOCATION_CHANGE = 1;
        switch (direction) {
        case 0: {
                return oldGeographicMapCellPosition.getRow();
        }
        case 1: {
                return oldGeographicMapCellPosition.getRow();
        }
        case 2: {
                return oldGeographicMapCellPosition.getRow() + LOCATION_CHANGE;
        }
        case 3: {
                return oldGeographicMapCellPosition.getRow() - LOCATION_CHANGE;
        }
        default: {
                throw jthrowable(new JException("Only Four Directions"));
        }
        }
        return 0;
    }
    

    int getBorderingColumn(int direction, GeographicMapCellPosition oldGeographicMapCellPosition)
    {
        int LOCATION_CHANGE = 1;
        switch (direction) {
        case 0: {
                return oldGeographicMapCellPosition.getColumn() - LOCATION_CHANGE;
        }
        case 1: {
                return oldGeographicMapCellPosition.getColumn() + LOCATION_CHANGE;
        }
        case 2: {
                return oldGeographicMapCellPosition.getColumn();
        }
        case 3: {
                return oldGeographicMapCellPosition.getColumn();
        }
        default: {
                throw jthrowable(new JException("Only Four Directions"));
        }
        }
        return 0;
    }
    

    bool isSameCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        if (fromColumn == goColumn && fromRow == goRow) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    Layer[] createAllBinaryTiledLayerArray(BasicGeographicMap[] geographicMapInterfaceArray)
    {
        Layer[] tiledLayerArray = new Layer[](cast(int) geographicMapInterfaceArray.length);
        return this.getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, 0);
    }
    

    Layer[] getAllBinaryTiledLayerArray(BasicGeographicMap[] geographicMapInterfaceArray, Layer[] tiledLayerArray, int startIndex)
    {
        BasicGeographicMap geographicMapInterface;
        int size = cast(int) geographicMapInterfaceArray.length;
        int count = 0;
        for (int index = size + startIndex; --index >= startIndex; ) {
            geographicMapInterface = geographicMapInterfaceArray[index];
            tiledLayerArray[count++] = geographicMapInterface.getAllBinaryTiledLayer();
        }
        return tiledLayerArray;
    }
    

    void move(BasicGeographicMap[] geographicMapInterfaceArray, int dx, int dy)
    {
        BasicGeographicMap geographicMapInterface;
        int size = cast(int) geographicMapInterfaceArray.length;
        for (int index = size; --index >= 0; ) {
            geographicMapInterface = geographicMapInterfaceArray[index];
            geographicMapInterface.getAllBinaryTiledLayer().moveDXY(dx, dy);
        }
    }
    

    void setPosition(BasicGeographicMap[] geographicMapInterfaceArray, int x, int y)
    {
        BasicGeographicMap geographicMapInterface;
        int size = cast(int) geographicMapInterfaceArray.length;
        for (int index = size; --index >= 0; ) {
            geographicMapInterface = geographicMapInterfaceArray[index];
            geographicMapInterface.getAllBinaryTiledLayer().setPosition(x, y, geographicMapInterface.getAllBinaryTiledLayer().getZP());
        }
    }
}

