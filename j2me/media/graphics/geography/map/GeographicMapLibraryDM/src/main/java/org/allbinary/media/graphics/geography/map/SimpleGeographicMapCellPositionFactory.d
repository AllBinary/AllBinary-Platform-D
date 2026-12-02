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
module org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;

import jall;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;

class SimpleGeographicMapCellPositionFactory : JObjectBase, org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface
{
    alias GeographicMapCellPositionFactoryInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    private static __gshared GeographicMapCellPosition jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    static ref GeographicMapCellPosition NULL_GEOGRAPHIC_MAP_CELL_POSITION() { jclinit(); return jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION = new GeographicMapCellPosition(-1, -1, -1, -1, -1, -1);
}
    

    GeographicMapCellPosition getInstance(BasicGeographicMap geographicMapInterface, int i_column, int i_row, int columns, int rows, int width, int height)
    {
        return new GeographicMapCellPosition(i_column, i_row, columns, rows, width, height);
    }
}

