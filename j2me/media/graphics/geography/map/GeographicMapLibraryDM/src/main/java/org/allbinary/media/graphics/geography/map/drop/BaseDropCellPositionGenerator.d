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
module org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionGeneratorInterface;

class BaseDropCellPositionGenerator : JObjectBase, org_allbinary_media_graphics_geography_map_drop_DropCellPositionGeneratorInterface.DropCellPositionGeneratorInterface
{
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias DropCellPositionGeneratorInterface = org_allbinary_media_graphics_geography_map_drop_DropCellPositionGeneratorInterface.DropCellPositionGeneratorInterface;
    

    string getName()
    {
        return jclassName(this);
    }
    

    void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
    {
    }
    

    bool isDropAllowedAt(GeographicMapCellPosition geographicMapCellPosition)
    {
        return true;
    }
    

    void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
    }
}

