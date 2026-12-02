/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPositionFactoryInitVisitor;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInitVisitorInterface;
static import org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPosition;

class GeologicalGeographicMapCellPositionFactoryInitVisitor : JObjectBase, org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInitVisitorInterface.GeographicMapCellPositionFactoryInitVisitorInterface
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellPositionFactoryInitVisitorInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInitVisitorInterface.GeographicMapCellPositionFactoryInitVisitorInterface;
    alias GeologicalGeographicMapCellPosition = org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPosition.GeologicalGeographicMapCellPosition;
    

    void visit(AllBinaryTiledLayer tiledLayer, GeographicMapCellPosition cellPosition)
    {
        GeologicalGeographicMapCellPosition geologicalGeographicMapCellPosition = (jcast!(GeologicalGeographicMapCellPosition)(cellPosition));
        geologicalGeographicMapCellPosition.getGeologicalResource().init_();
    }
}

