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
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase;
static import org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapGraph;
static import org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapPathFinder;
static import org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorFactoryBase;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactory;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_game_media_graphics_geography_map_racetrack_SimplePathFinderGraphVisitorFactory;

class PathFindingInfoFactory : org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias BasicGeographicMapUtil = org_allbinary_media_graphics_geography_map_BasicGeographicMapUtil.BasicGeographicMapUtil;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias BasePathFindingInfoFactory = org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory;
    alias RaceTrackGeographicMapCellType = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType;
    alias RaceTrackRoadsGeographicMapCellHistoryFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory.RaceTrackRoadsGeographicMapCellHistoryFactory;
    alias PathFindingNodeCostInfoFactoryBase = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase;
    alias BasicGeographicMapGraph = org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapGraph.BasicGeographicMapGraph;
    alias BasicGeographicMapPathFinder = org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapPathFinder.BasicGeographicMapPathFinder;
    alias PathFinderGraphVisitorFactoryBase = org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorFactoryBase.PathFinderGraphVisitorFactoryBase;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias PathFindingNodeCostInfoFactory = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactory.PathFindingNodeCostInfoFactory;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias SimplePathFinderGraphVisitorFactory = org_allbinary_game_media_graphics_geography_map_racetrack_SimplePathFinderGraphVisitorFactory.SimplePathFinderGraphVisitorFactory;
    private int MAX_DIRECTIONS = 4;
    private PathFindingInfo pathFindingInfo;
    private BasicGeographicMapGraph basicGeographicMapGraph;
    private BasicGeographicMapPathFinder basicGeographicMapPathFinder;
    private PathFinderGraphVisitorFactoryBase pathFinderGraphVisitorFactoryInterface;
    private static __gshared PathFindingInfoFactory jcell_instance;
    private static ref PathFindingInfoFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "getInstancePathFindingInfo") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "getInstancePathFindingInfo").length > 0) alias getInstancePathFindingInfo = org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory.getInstancePathFindingInfo;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "init_") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "init_").length > 0) alias init_ = org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory.init_;
    

    static PathFindingInfoFactory getInstance()
    {
        return PathFindingInfoFactory.instance;
    }
    

    static void initMax(int max)
    {
        PathFindingInfoFactory.instance = new PathFindingInfoFactory(new SimplePathFinderGraphVisitorFactory(1, 1, Integer.MAX_VALUE), max);
    }
    

    this(PathFinderGraphVisitorFactoryBase pathFinderGraphVisitorFactoryInterface, int max)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        PreLogUtil.put("Using Dynamic Path Finding", this, commonStrings.GET_INSTANCE);
        this.basicGeographicMapPathFinder = new BasicGeographicMapPathFinder(max);
        this.pathFindingInfo = new PathFindingInfo(new PathFindingNodeCostInfoFactory(max), new BasicArrayListS(1), new BasicArrayListS(1));
        this.basicGeographicMapGraph = new BasicGeographicMapGraph(jcast!(PathFindingNodeCostInfoFactory)(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface()));
        this.pathFinderGraphVisitorFactoryInterface = pathFinderGraphVisitorFactoryInterface;
    }
    

    override PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int[][] mapArray)
    {
        PathFindingInfo pathFindingInfo = new PathFindingInfo(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface(), new BasicArrayListS(1), new BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init_();
        this.init_(geographicMapInterface, pathFindingInfo, mapArray);
        this.basicGeographicMapPathFinder.init_(geographicMapInterface, this.basicGeographicMapGraph, this.pathFinderGraphVisitorFactoryInterface.getInstance(geographicMapInterface));
        pathFindingInfo.setPathFinder(this.basicGeographicMapPathFinder);
        return pathFindingInfo;
    }
    

    override void init_(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int[][] mapArray)
    {
        super.init_(geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray);
    }
    

    private void buildPathFindingNodesForCellPosition(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int[][] mapArray, GeographicMapCellPosition cellPosition)
    {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        int cellTypeId = mapArray[cellPosition.getRow()][cellPosition.getColumn()];
        GeographicMapCellType geographicMapCellType = jcast!(GeographicMapCellType)(GeographicMapCellTypeFactory.getInstance().get(geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId)));
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = jcast!(RaceTrackGeographicMapCellType)(geographicMapCellType);
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface = pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface();
        BasicGeographicMapUtil basicGeographicMapUtil = BasicGeographicMapUtil.getInstance();
        int row;
        int column;
        GeographicMapCellPosition goingToGeographicMapCellPosition;
        int costFromStart;
        int costToEnd;
        for (int index = 0; index < this.MAX_DIRECTIONS; index++) {
            row = basicGeographicMapUtil.getBorderingRow(index, cellPosition);
            column = basicGeographicMapUtil.getBorderingColumn(index, cellPosition);
            if (row < allBinaryTiledLayer.getRows() && column < allBinaryTiledLayer.getColumns() && row >= 0 && column >= 0) {
                goingToGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                costFromStart = raceTrackGeographicMapCellType.getTravelCost();
                costToEnd = costFromStart;
                pathFindingNodeCostInfoFactoryInterface.create(geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd);
            }
        }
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

