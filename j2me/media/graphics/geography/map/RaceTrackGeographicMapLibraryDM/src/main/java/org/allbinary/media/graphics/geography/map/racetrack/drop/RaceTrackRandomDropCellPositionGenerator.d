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
module org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackRandomDropCellPositionGenerator;

import jall;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_drop_DropLayerFactory;
static import org_allbinary_game_layer_pickup_PickupLayerCircularStaticPool;
static import org_allbinary_game_layer_pickup_RaceTrackPickupLayer;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator;

class RaceTrackRandomDropCellPositionGenerator : org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator
{
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias DropLayerFactory = org_allbinary_game_layer_drop_DropLayerFactory.DropLayerFactory;
    alias PickupLayerCircularStaticPool = org_allbinary_game_layer_pickup_PickupLayerCircularStaticPool.PickupLayerCircularStaticPool;
    alias RaceTrackPickupLayer = org_allbinary_game_layer_pickup_RaceTrackPickupLayer.RaceTrackPickupLayer;
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias RaceTrackDropCellPositionGenerator = org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator;
    private MyRandomFactory myRandomFactory;
    private int cellsPerRowOrColumn = 3;
    private int totalCells;
    private int[] rowArray;
    private int[] columnArray;
    private int cellWidth;
    private int cellHeight;
    private static __gshared RaceTrackRandomDropCellPositionGenerator jcell_SINGLETON;
    private static ref RaceTrackRandomDropCellPositionGenerator SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new RaceTrackRandomDropCellPositionGenerator();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RaceTrackRandomDropCellPositionGenerator()
{
    this.myRandomFactory = MyRandomFactory.getInstance();
    this.totalCells = this.cellsPerRowOrColumn * this.cellsPerRowOrColumn;
    this.rowArray = jtyped(cast(int[])[0, 1, 2, 0, 1, 2, 0, 1, 2]);
    this.columnArray = jtyped(cast(int[])[0, 0, 0, 1, 1, 1, 2, 2, 2]);
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator, "update") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator, "update").length > 0) alias update = org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator.update;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator, "drop") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator, "drop").length > 0) alias drop = org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator.drop;
    

    static RaceTrackRandomDropCellPositionGenerator getInstance()
    {
        return RaceTrackRandomDropCellPositionGenerator.SINGLETON;
    }
    

    this()
    {
        this.jfields_RaceTrackRandomDropCellPositionGenerator();
    }
    

    override void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
    {
        super.update(allBinaryGameLayerManager, geographicMapInterface);
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.cellWidth = tiledLayer.getCellWidth() / this.cellsPerRowOrColumn;
        this.cellHeight = tiledLayer.getCellHeight() / this.cellsPerRowOrColumn;
    }
    

    override void drop(AllBinaryLayerManager allBinaryLayerManager, int index)
    {
        GeographicMapCellPosition geographicMapCellPosition = jcast!(GeographicMapCellPosition)(this.list.get(index));
        GPoint point = geographicMapCellPosition.getPoint();
        int randomCell = this.myRandomFactory.getAbsoluteNextInt(this.totalCells);
        int row = this.rowArray[randomCell];
        int column = this.columnArray[randomCell];
        int x = point.getX() + (row * this.cellWidth);
        int y = point.getY() + (column * this.cellHeight);
        PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactory = DropLayerFactory.getInstance().getRandomInstance();
        AllBinaryTiledLayer tiledLayer = this.raceTrackGeographicMap.getAllBinaryTiledLayer();
        RaceTrackPickupLayer pickupLayer = jcast!(RaceTrackPickupLayer)(PickupLayerCircularStaticPool.getInstance().getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, tiledLayer.getZP() + 3));
        pickupLayer.setTiledLayer(tiledLayer);
        allBinaryLayerManager.append(pickupLayer);
    }
}

