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
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_FakeLayerManager;

import jall;
static import org_allbinary_game_GameInfo;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;

class FakeLayerManager : org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager, org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface
{
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    private BasicGeographicMap[] geographicMapInterfaceArray;
    private GeographicMapCellType[] cachedGeographicMapCellTypes;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FakeLayerManager()
{
    this.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    this.cachedGeographicMapCellTypes = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
}
    

    this(GameInfo gameInfo)
    {
        super(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE, gameInfo);
        this.jfields_FakeLayerManager();
    }
    

    BasicGeographicMap[] getGeographicMapInterface()
    {
        return this.geographicMapInterfaceArray;
    }
    

    void setGeographicMapInterface(BasicGeographicMap[] geographicMapInterfaceArray)
    {
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.cachedGeographicMapCellTypes = new GeographicMapCellType[](cast(int) this.geographicMapInterfaceArray.length);
    }
    

    GeographicMapCellType[] geographicMapCellTypeArray()
    {
        return this.cachedGeographicMapCellTypes;
    }
}

