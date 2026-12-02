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
module org_allbinary_media_graphics_geography_map_GeographicMapCellPositionTracking;

import jall;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvasInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;

class GeographicMapCellPositionTracking : JObjectBase
{
    alias AllBinaryGameCanvasInterface = org_allbinary_game_displayable_canvas_AllBinaryGameCanvasInterface.AllBinaryGameCanvasInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    private GeographicMapCellPosition currentGeographicMapCellPosition;
    private GeographicMapCellPosition previousGeographicMapCellPosition;
    private GeographicMapCellPosition newGeographicMapCellPosition;
    private GeographicMapCellType currentCellType;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapCellPositionTracking()
{
    this.currentGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.newGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.currentCellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE;
}
    

    this()
    {
        this.jfields_GeographicMapCellPositionTracking();
    }
    

    GeographicMapCellType getCurrentOverCellType(BasicGeographicMap geographicMap)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.currentGeographicMapCellPosition;
        if (geographicMapCellPosition !is this.previousGeographicMapCellPosition) {
            this.currentCellType = geographicMap.getCellTypeAt(geographicMapCellPosition);
        }
        return this.currentCellType;
    }
    

    bool updateStart(AllBinaryGameCanvasInterface gameCanvasInterface, AllBinaryLayer layer)
    {
        if (gameCanvasInterface !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(gameCanvasInterface.getLayerManager());
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            this.newGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP() + layer.getHalfWidth(), layer.getYP() + layer.getHalfHeight());
            if (this.newGeographicMapCellPosition !is this.currentGeographicMapCellPosition) {
                this.currentGeographicMapCellPosition = this.newGeographicMapCellPosition;
                return true;
            }
        }
        return false;
    }
    

    bool updateEnd()
    {
        if (this.currentGeographicMapCellPosition !is this.previousGeographicMapCellPosition) {
            this.previousGeographicMapCellPosition = this.currentGeographicMapCellPosition;
            return true;
        }
        return false;
    }
    

    GeographicMapCellPosition getPreviousGeographicMapCellPosition()
    {
        return this.previousGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getCurrentGeographicMapCellPosition()
    {
        return this.currentGeographicMapCellPosition;
    }
}

