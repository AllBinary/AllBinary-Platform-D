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
module org_allbinary_media_graphics_geography_map_SimpleGeographicMap;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;

class SimpleGeographicMap : JObjectBase
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    CommonStrings commonStrings;
    private Integer id;
    private string name;
    int[] cellTypeIdToGeographicMapCellType;
    private AllBinaryTiledLayer tiledLayer;
    private BasicColor foregroundBasicColor;
    private BasicColor backgroundBasicColor;
    private GeographicMapCellTypeFactory geographicMapCellTypeFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SimpleGeographicMap()
{
    this.commonStrings = CommonStrings.getInstance();
    this.foregroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR;
    this.backgroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR;
    this.geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
}
    

    this(Integer id, string name, int[] cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer tiledLayer, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor)
    {
        this.jfields_SimpleGeographicMap();
        this.id = id;
        this.name = name;
        this.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType;
        this.tiledLayer = tiledLayer;
        this.setBackgroundBasicColor(backgroundBasicColor);
        this.setForegroundBasicColor(foregroundBasicColor);
    }
    

    Integer getId()
    {
        return this.id;
    }
    

    string getName()
    {
        return this.name;
    }
    

    void reset()
    {
    }
    

    AllBinaryTiledLayer getAllBinaryTiledLayer()
    {
        return this.tiledLayer;
    }
    

    GeographicMapCellType getCellTypeAt(GeographicMapCellPosition cellPosition)
    {
        int i_column = cellPosition.getColumn();
        int i_row = cellPosition.getRow();
        int cellTypeId = this.tiledLayer.getCell(i_column, i_row);
        if (cellTypeId < 0) {
            cellTypeId = this.tiledLayer.getAnimatedTile(cellTypeId);
        }
        return this.geographicMapCellTypeFactory.get(this.cellTypeIdToGeographicMapCellType[cellTypeId]);
    }
    

    int getCellTypeFromMapCellTypeInt(int cellTypeId)
    {
        return this.cellTypeIdToGeographicMapCellType[cellTypeId];
    }
    

    BasicColor getForegroundBasicColor()
    {
        return this.foregroundBasicColor;
    }
    

    private void setForegroundBasicColor(BasicColor foregroundBasicColor)
    {
        this.foregroundBasicColor = foregroundBasicColor;
    }
    

    BasicColor getBackgroundBasicColor()
    {
        return this.backgroundBasicColor;
    }
    

    private void setBackgroundBasicColor(BasicColor backgroundBasicColor)
    {
        this.backgroundBasicColor = backgroundBasicColor;
    }
}

