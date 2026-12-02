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
module org_allbinary_game_layer_geological_resources_GeologicalGeographicMapCellPosition;

import jall;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_game_layer_geological_resources_GeologicalResource;

class GeologicalGeographicMapCellPosition : org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition
{
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeologicalResource = org_allbinary_game_layer_geological_resources_GeologicalResource.GeologicalResource;
    private GeologicalResource geologicalResource;
    

    this(int column, int row, int columns, int rows, int width, int height, GeologicalResource geologicalResource)
    {
        super(column, row, columns, rows, width, height);
        this.geologicalResource = geologicalResource;
    }
    

    GeologicalResource getGeologicalResource()
    {
        return this.geologicalResource;
    }
}

