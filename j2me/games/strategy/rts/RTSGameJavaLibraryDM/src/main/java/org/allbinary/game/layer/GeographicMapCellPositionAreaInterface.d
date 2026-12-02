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
module org_allbinary_game_layer_GeographicMapCellPositionAreaInterface;

import jall;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayList;

interface GeographicMapCellPositionAreaInterface : JObject
{
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    GeographicMapCellPosition getNextSurroundingGeographicMapCellPosition();
    BasicArrayList getOccupyingGeographicMapCellPositionList();
    BasicArrayList getSurroundingGeographicMapCellPositionList();
    void update(BasicGeographicMap geographicMapInterface);
}

