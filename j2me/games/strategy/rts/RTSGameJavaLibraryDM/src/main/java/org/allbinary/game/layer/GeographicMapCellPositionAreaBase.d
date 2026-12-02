/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_layer_GeographicMapCellPositionAreaBase;

import jall;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_GeographicMapCellPositionAreaInterface;

class GeographicMapCellPositionAreaBase : JObjectBase, org_allbinary_game_layer_GeographicMapCellPositionAreaInterface.GeographicMapCellPositionAreaInterface
{
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GeographicMapCellPositionAreaInterface = org_allbinary_game_layer_GeographicMapCellPositionAreaInterface.GeographicMapCellPositionAreaInterface;
    private static __gshared GeographicMapCellPositionAreaBase jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE;
    static ref GeographicMapCellPositionAreaBase NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE() { jclinit(); return jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = new GeographicMapCellPositionAreaBase();
}
    

    GeographicMapCellPosition getNextSurroundingGeographicMapCellPosition()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getOccupyingGeographicMapCellPositionList()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getSurroundingGeographicMapCellPositionList()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void update(BasicGeographicMap geographicMapInterface)
    {
        throw jthrowable(new JRuntimeException());
    }
}

