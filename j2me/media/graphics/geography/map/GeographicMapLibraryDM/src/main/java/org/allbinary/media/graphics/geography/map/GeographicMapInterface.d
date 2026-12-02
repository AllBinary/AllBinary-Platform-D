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
module org_allbinary_media_graphics_geography_map_GeographicMapInterface;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_layer_Layer;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface;

interface GeographicMapInterface : JObject
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPositionFactoryInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface;
    Integer getId();
    string getName();
    void reset();
    AllBinaryTiledLayer getAllBinaryTiledLayer();
    bool getCellPositionsAt(Layer layer, GeographicMapCellPosition[][] currentCellPositionArray, GeographicMapCellPosition[][] cellPositionArray);
    GeographicMapCellPosition getCellPositionAtXY(int x, int y);
    GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y);
    int getCellTypeFromMapCellTypeInt(int cellTypeId);
    GeographicMapCellType getCellTypeAtXY(int x, int y);
    GeographicMapCellType getCellTypeAt(GeographicMapCellPosition geographicMapCellPosition);
    BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory();
    GeographicMapCellPositionFactoryInterface getGeographicMapCellPositionFactoryInterface();
    BasicColor getForegroundBasicColor();
    BasicColor getBackgroundBasicColor();
}

