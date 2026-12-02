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
module org_allbinary_media_graphics_geography_map_drop_AnyRandomDropCellPositionGenerator;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator;

class AnyRandomDropCellPositionGenerator : org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BaseDropCellPositionGenerator = org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator;
    BasicArrayList list;
    JObject geographicMapInterface;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AnyRandomDropCellPositionGenerator()
{
    this.list = new BasicArrayListD();
    this.geographicMapInterface = NullUtil.getInstance().NULL_OBJECT;
}

this()
{
    this.jfields_AnyRandomDropCellPositionGenerator();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "update") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "update").length > 0) alias update = org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator.update;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "processTick") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "processTick").length > 0) alias processTick = org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator.processTick;
    

    override void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
    {
        this.geographicMapInterface = geographicMapInterface;
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        MyRandomFactory randomFactory = MyRandomFactory.getInstance();
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int total = tiledLayer.getColumns() * tiledLayer.getRows();
        int randomColumn;
        int randomRow;
        GeographicMapCellPosition geographicMapCellPosition;
        for (int index = total; --index >= 0; ) {
            randomColumn = randomFactory.getAbsoluteNextInt(tiledLayer.getColumns());
            randomRow = randomFactory.getAbsoluteNextInt(tiledLayer.getRows());
            geographicMapCellPosition = basicGeographicMapCellPositionFactory.getAt(randomColumn, randomRow);
            if (this.isDropAllowedAt(geographicMapCellPosition)) {
                this.list.add(geographicMapCellPosition);
            }
        }
    }
    

    override void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
    }
}

