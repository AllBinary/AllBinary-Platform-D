/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_behavior_topview_TopViewCharacterBehavior;

import jall;
static import org_allbinary_direction_Direction;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_topview_BasicTopViewGeographicMapCellTypeFactory;

class TopViewCharacterBehavior : JObjectBase
{
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias BasicTopViewGeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_topview_BasicTopViewGeographicMapCellTypeFactory.BasicTopViewGeographicMapCellTypeFactory;
    

    void terrainEvent(AllBinaryLayer layer, Direction direction, int x, int y, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellPosition geographicMapCellPosition)
    {
    }
    

    void terrainMove(AllBinaryLayer layer, BasicGeographicMap[] geographicMapInterfaceArray, int x, int y)
    {
    }
    

    bool hasSolidBlock(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray)
    {
        int size = cast(int) geographicMapInterfaceArray.length;
        BasicTopViewGeographicMapCellTypeFactory basicTopViewGeographicMapCellTypeFactory;
        for (int index = 0; index < size; index++) {
            basicTopViewGeographicMapCellTypeFactory = jcast!(BasicTopViewGeographicMapCellTypeFactory)(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory());
            if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[index])) {
                return true;
            }
        }
        return false;
    }
}

