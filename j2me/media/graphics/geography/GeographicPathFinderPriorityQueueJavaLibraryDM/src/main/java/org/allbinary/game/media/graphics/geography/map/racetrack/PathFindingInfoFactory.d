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
module org_allbinary_game_media_graphics_geography_map_racetrack_PathFindingInfoFactory;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory;
static import org_allbinary_media_graphics_geography_pathfinding_PathFinder;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactory;
static import org_allbinary_util_BasicArrayListS;

//1.4.2
class PathFindingInfoFactory : org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasePathFindingInfoFactory = org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory;
    alias RaceTrackRoadsGeographicMapCellHistoryFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory.RaceTrackRoadsGeographicMapCellHistoryFactory;
    alias PathFinder = org_allbinary_media_graphics_geography_pathfinding_PathFinder.PathFinder;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias PathFindingNodeCostInfoFactory = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactory.PathFindingNodeCostInfoFactory;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    private PathFindingInfo pathFindingInfo;
    private PathFinder pathFinder;
    private static __gshared PathFindingInfoFactory jcell_instance;
    private static ref PathFindingInfoFactory instance() { jclinit(); return jcell_instance; }
    private static __gshared int jcell_MAX;
    private static ref int MAX() { jclinit(); return jcell_MAX; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PathFindingInfoFactory();
    jcell_MAX = 32768;
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "getInstancePathFindingInfo") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "getInstancePathFindingInfo").length > 0) alias getInstancePathFindingInfo = org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory.getInstancePathFindingInfo;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "init_") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "init_").length > 0) alias init_ = org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory.init_;
    

    static PathFindingInfoFactory getInstance()
    {
        return PathFindingInfoFactory.instance;
    }
    

    static void initMax(int max)
    {
        PathFindingInfoFactory.MAX = max;
    }
    

    this()
    {
        this.pathFindingInfo = new PathFindingInfo(new PathFindingNodeCostInfoFactory(PathFindingInfoFactory.MAX), new BasicArrayListS(1), new BasicArrayListS(1));
        this.pathFinder = new PathFinder();
    }
    

    override PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int[][] mapArray)
    {
        PathFindingInfo pathFindingInfo = new PathFindingInfo(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), new BasicArrayListS(1), new BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init_();
        this.init_(geographicMapInterface, pathFindingInfo, mapArray);
        this.pathFinder.init_(geographicMapInterface);
        pathFindingInfo.setPathFinder(this.pathFinder);
        return pathFindingInfo;
    }
    

    override void init_(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int[][] mapArray)
    {
        super.init_(geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray);
    }
    

    private void buildPathFindingNodesForCellPosition(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int[][] mapArray, GeographicMapCellPosition cellPosition)
    {
    }
    

    private void buildPathFindingNodes(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int[][] mapArray)
    {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int totalColumns = allBinaryTiledLayer.getColumns();
        int totalRows = allBinaryTiledLayer.getRows();
        for (int column = 0; column < totalColumns; column++) {
            for (int row = 0; row < totalRows; row++) {
                this.buildPathFindingNodesForCellPosition(geographicMapInterface, pathFindingInfo, mapArray, geographicMapCellPositionFactory.getAt(column, row));
            }
        }
    }
}

