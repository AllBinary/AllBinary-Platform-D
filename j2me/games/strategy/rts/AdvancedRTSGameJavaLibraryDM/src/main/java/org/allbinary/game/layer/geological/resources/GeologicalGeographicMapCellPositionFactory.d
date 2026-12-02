/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
module org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPositionFactory;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface;
static import org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPosition;
static import org_allbinary_game_layer_geological_resources_GeologicalResource;

class GeologicalGeographicMapCellPositionFactory : JObjectBase, org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellPositionFactoryInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface;
    alias GeologicalGeographicMapCellPosition = org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPosition.GeologicalGeographicMapCellPosition;
    alias GeologicalResource = org_allbinary_game_layer_geological_resources_GeologicalResource.GeologicalResource;
    private int[] resourcePerMapCellType;
    

    this(int[] resourcePerMapCellType)
    {
        this.resourcePerMapCellType = resourcePerMapCellType;
    }
    

    GeographicMapCellPosition getInstance(BasicGeographicMap geographicMapInterface, int i_column, int i_row, int columns, int rows, int width, int height)
    {
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int resources = this.resourcePerMapCellType[tiledLayer.getCell(i_column, i_row)] + MyRandomFactory.getInstance().getAbsoluteNextInt(1000);
        return new GeologicalGeographicMapCellPosition(i_column, i_row, columns, rows, width, height, new GeologicalResource(resources));
    }
}

