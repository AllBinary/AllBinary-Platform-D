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
module org_allbinary_media_graphics_geography_map_BasicGeographicMap;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_layer_Layer;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapInterface;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;

class BasicGeographicMap : org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, org_allbinary_media_graphics_geography_map_GeographicMapInterface.GeographicMapInterface
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias SimpleGeographicMap = org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap;
    alias GeographicMapInterface = org_allbinary_media_graphics_geography_map_GeographicMapInterface.GeographicMapInterface;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPositionFactoryInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias GeographicMapCellPositionBaseFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory.GeographicMapCellPositionBaseFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    private MathUtil mathUtil;
    private BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
    private GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface;
    private GeographicMapCellTypeFactory geographicMapCellTypeFactory;
    private static __gshared BasicGeographicMap[] jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    static ref BasicGeographicMap[] NULL_BASIC_GEOGRAPHIC_MAP_ARRAY() { jclinit(); return jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = new BasicGeographicMap[](0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicGeographicMap()
{
    this.mathUtil = MathUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getId") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getId").length > 0) alias getId = org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap.getId;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getName") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getName").length > 0) alias getName = org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap.getName;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "reset") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "reset").length > 0) alias reset = org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap.reset;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getAllBinaryTiledLayer") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getAllBinaryTiledLayer").length > 0) alias getAllBinaryTiledLayer = org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap.getAllBinaryTiledLayer;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getCellTypeFromMapCellTypeInt") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getCellTypeFromMapCellTypeInt").length > 0) alias getCellTypeFromMapCellTypeInt = org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap.getCellTypeFromMapCellTypeInt;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getCellTypeAt") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getCellTypeAt").length > 0) alias getCellTypeAt = org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap.getCellTypeAt;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getForegroundBasicColor") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getForegroundBasicColor").length > 0) alias getForegroundBasicColor = org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap.getForegroundBasicColor;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getBackgroundBasicColor") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap, "getBackgroundBasicColor").length > 0) alias getBackgroundBasicColor = org_allbinary_media_graphics_geography_map_SimpleGeographicMap.SimpleGeographicMap.getBackgroundBasicColor;
    

    this(Integer id, string name, int[] cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer tiledLayer, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor, GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory)
    {
        super(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor);
        this.jfields_BasicGeographicMap();
        this.geographicMapCellPositionFactoryInterface = geographicMapCellPositionFactoryInterface;
        this.geographicMapCellPositionFactory = geographicMapCellPositionBaseFactory.getInstance(this);
        this.geographicMapCellTypeFactory = geographicMapCellTypeFactory;
    }
    

    GeographicMapCellPosition getCellPosition(int direction, GeographicMapCellPosition oldGeographicMapCellPosition)
    {
        switch (direction) {
        case 0: {
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() - 1, oldGeographicMapCellPosition.getRow());
        }
        case 1: {
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() + 1, oldGeographicMapCellPosition.getRow());
        }
        case 2: {
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() - 1);
        }
        case 3: {
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() + 1);
        }
        default: {
                throw jthrowable(new JException("Only Four Directions"));
        }
        }
        return null;
    }
    

    GeographicMapCellPosition getCellPositionNoThrow(int direction, GeographicMapCellPosition oldGeographicMapCellPosition)
    {
        switch (direction) {
        case 0: {
                if (oldGeographicMapCellPosition.getColumn() - 1 >= 0) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() - 1, oldGeographicMapCellPosition.getRow());
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
        }
        case 1: {
                if (oldGeographicMapCellPosition.getColumn() + 1 < this.getAllBinaryTiledLayer().getColumns()) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() + 1, oldGeographicMapCellPosition.getRow());
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
        }
        case 2: {
                if (oldGeographicMapCellPosition.getRow() - 1 >= 0) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() - 1);
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
        }
        case 3: {
                if (oldGeographicMapCellPosition.getRow() + 1 < this.getAllBinaryTiledLayer().getRows()) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() + 1);
                } else {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
        }
        default: {
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        }
        return null;
    }
    

    bool isOfFourDirections(GeographicMapCellPosition oldGeographicMapCellPosition, GeographicMapCellPosition newGeographicMapCellPosition)
    {
        for (int index = 0; index < 4; index++) {
            if (newGeographicMapCellPosition is this.getCellPositionNoThrow(index, oldGeographicMapCellPosition)) {
                return true;
            }
        }
        return false;
    }
    

    GeographicMapCellPosition getCellPositionAtXY(int x, int y)
    {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int i_column = this.mathUtil.abs(x / allBinaryTiledLayer.getCellHeight());
        int i_row = this.mathUtil.abs(y / allBinaryTiledLayer.getCellWidth());
        return this.geographicMapCellPositionFactory.getAt(i_column, i_row);
    }
    

    GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y)
    {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int i_column = this.mathUtil.abs(x / allBinaryTiledLayer.getCellHeight());
        int i_row = this.mathUtil.abs(y / allBinaryTiledLayer.getCellWidth());
        if (allBinaryTiledLayer.getColumns() > i_column && allBinaryTiledLayer.getRows() > i_row) {
            try {
                return this.geographicMapCellPositionFactory.getAt(i_column, i_row);
            } catch (JException e) {
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            }
        } else {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        return null;
    }
    

    bool isOnMap(GeographicMapCellPosition geographicMapCellPosition)
    {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int i_column = geographicMapCellPosition.getColumn();
        int i_row = geographicMapCellPosition.getRow();
        if (allBinaryTiledLayer.getColumns() > i_column && allBinaryTiledLayer.getRows() > i_row) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    BasicArrayList getCellPositionAtNoThrow(int x, int y, int x2, int y2, BasicArrayList geographicMapCellPositionList)
    {
        geographicMapCellPositionList.clear();
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int i_columnMin = this.mathUtil.abs(x / allBinaryTiledLayer.getCellHeight());
        int i_rowMin = this.mathUtil.abs(y / allBinaryTiledLayer.getCellWidth());
        int i_columnMax = this.mathUtil.abs(x2 / allBinaryTiledLayer.getCellHeight()) + 1;
        int i_rowMax = this.mathUtil.abs(y2 / allBinaryTiledLayer.getCellWidth()) + 1;
        for (int columnIndex = i_columnMin; columnIndex < i_columnMax; columnIndex++) {
            for (int rowIndex = i_rowMin; rowIndex < i_rowMax; rowIndex++) {
                if (allBinaryTiledLayer.getColumns() > columnIndex && allBinaryTiledLayer.getRows() > rowIndex) {
                    geographicMapCellPositionList.add(this.geographicMapCellPositionFactory.getAt(columnIndex, rowIndex));
                }
            }
        }
        return geographicMapCellPositionList;
    }
    

    bool getCellPositionsAt(Layer layer, GeographicMapCellPosition[][] currentCellPositionArray, GeographicMapCellPosition[][] cellPositionArray)
    {
        bool hasChanged = false;
        int size = cast(int) cellPositionArray.length;
        int size2 = cast(int) cellPositionArray[0].length;
        int xPortion = layer.getXP() / (size - 1);
        int yPortion = layer.getYP() / (size - 1);
        for (int index = 0; index < size; index++) {
            for (int index2 = 0; index2 < size2; index2++) {
                int x = xPortion * index;
                int y = yPortion * index;
                cellPositionArray[index][index2] = this.getCellPositionAtXY(x, y);
                if (currentCellPositionArray[index][index2] != cellPositionArray[index][index2]) {
                    hasChanged = true;
                }
            }
        }
        return hasChanged;
    }
    

    GeographicMapCellType getCellTypeAtXY(int x, int y)
    {
        GeographicMapCellPosition cellPosition = this.getCellPositionAtXY(x, y);
        return this.getCellTypeAt(cellPosition);
    }
    

    BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory()
    {
        return this.geographicMapCellPositionFactory;
    }
    

    GeographicMapCellPositionFactoryInterface getGeographicMapCellPositionFactoryInterface()
    {
        return this.geographicMapCellPositionFactoryInterface;
    }
    

    GeographicMapCellTypeFactory getGeographicMapCellTypeFactory()
    {
        return this.geographicMapCellTypeFactory;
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

