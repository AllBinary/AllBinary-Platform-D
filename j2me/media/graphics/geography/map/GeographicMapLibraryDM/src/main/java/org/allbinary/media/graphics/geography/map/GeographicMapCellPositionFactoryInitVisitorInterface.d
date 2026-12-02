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
module org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInitVisitorInterface;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;

interface GeographicMapCellPositionFactoryInitVisitorInterface : JObject
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    void visit(AllBinaryTiledLayer tiledLayer, GeographicMapCellPosition cellPosition);
}

