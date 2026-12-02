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
module org_allbinary_media_graphics_geography_pathfinding_PathFinder;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;
static import org_allbinary_util_ABHashSet;
static import org_allbinary_util_ABPriorityQueue;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCost;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfo;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNode;
static import org_allbinary_media_graphics_geography_pathfinding_MultipassState;

class PathFinder : org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias RaceTrackGeographicMapCellType = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType;
    alias ABHashSet = org_allbinary_util_ABHashSet.ABHashSet;
    alias ABPriorityQueue = org_allbinary_util_ABPriorityQueue.ABPriorityQueue;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias GeographicPathFinderBase = org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase;
    alias PathFindingNodeCost = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCost.PathFindingNodeCost;
    alias PathFindingNodeCostInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfo.PathFindingNodeCostInfo;
    alias PathFindingNode = org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode;
    alias MultipassState = org_allbinary_media_graphics_geography_pathfinding_MultipassState.MultipassState;
    LogUtil logUtil;
    private BasicArrayListUtil basicArrayListUtil;
    private MathUtil mathUtil;
    private ABPriorityQueue openPriorityQueue;
    private ABHashSet closedSet;
    private JObject geographicMapInterface;
    private PathFindingNodeCost[][] costArray;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathFinder()
{
    this.logUtil = LogUtil.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    this.mathUtil = MathUtil.getInstance();
    this.openPriorityQueue = new ABPriorityQueue();
    this.closedSet = new ABHashSet();
    this.geographicMapInterface = NullUtil.getInstance().NULL_OBJECT;
    this.costArray = PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;
}

this()
{
    this.jfields_PathFinder();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase, "searchTotalPath") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase, "searchTotalPath").length > 0) alias searchTotalPath = org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase.searchTotalPath;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase, "searchTotalPathN") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase, "searchTotalPathN").length > 0) alias searchTotalPathN = org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase.searchTotalPathN;
    

    void init_(BasicGeographicMap geographicMapInterface)
    {
        this.geographicMapInterface = geographicMapInterface;
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.costArray = new PathFindingNodeCost[][](tiledLayer.getColumns(), tiledLayer.getRows());
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        PathFindingNodeCost node;
        int sizeX = cast(int) this.costArray.length;
        int sizeY = cast(int) this.costArray[0].length;
        for (int column = 0; column < sizeX; column++) {
            for (int row = 0; row < sizeY; row++) {
                GeographicMapCellType geographicMapCellType = geographicMapInterface.getCellTypeAt(basicGeographicMapCellPositionFactory.getAt(column, row));
                RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = jcast!(RaceTrackGeographicMapCellType)(geographicMapCellType);
                node = new PathFindingNodeCost(NullUtil.getInstance().NULL_OBJECT, basicGeographicMapCellPositionFactory.getAt(column, row), new PathFindingNodeCostInfo(cast(long) (raceTrackGeographicMapCellType.getTravelCost()), cast(long) (-1)));
                this.costArray[column][row] = node;
            }
        }
    }
    

    override BasicArrayList searchTotalPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths)
    {
        try {
            return this.search(jcast!(PathFindingNode)(startPathFindingNodeList.get(0)), jcast!(PathFindingNode)(endPathFindingNodeList.get(0)));
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "search", e);
            return this.basicArrayListUtil.getImmutableInstance();
        }
        return null;
    }
    

    override BasicArrayList searchTotalPathN(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, int totalPaths, MultipassState multipassState)
    {
        if (multipassState.step == 0) {
            multipassState.step++;
        } else if (multipassState.step == 1) {
            this.searchStart(jcast!(PathFindingNode)(startPathFindingNodeList.get(0)), jcast!(PathFindingNode)(endPathFindingNodeList.get(0)), multipassState);
        } else if (multipassState.step == 2) {
            return this.searchN(jcast!(PathFindingNode)(startPathFindingNodeList.get(0)), jcast!(PathFindingNode)(endPathFindingNodeList.get(0)), multipassState);
        }
        return this.basicArrayListUtil.getImmutableInstance();
    }
    

    BasicArrayList search(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode)
    {
        BasicArrayList list = this.findPath(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition);
        BasicArrayList pathList = new BasicArrayListD();
        pathList.add(list);
        return pathList;
    }
    

    void searchStart(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode, MultipassState multipassState)
    {
        this.findPathStart(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
    }
    

    BasicArrayList searchN(PathFindingNode startPathFindingNode, PathFindingNode endPathFindingNode, MultipassState multipassState)
    {
        BasicArrayList list = this.findPathEnd(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
        if (list is null) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        BasicArrayList pathList = new BasicArrayListD();
        pathList.add(list);
        multipassState.iteration = 0;
        multipassState.step = 0;
        return pathList;
    }
    

    BasicArrayList findPath(GeographicMapCellPosition start, GeographicMapCellPosition target)
    {
        this.openPriorityQueue.clear();
        this.closedSet.clear();
        long discoveryCalculation;
        PathFindingNodeCost node;
        int targetColumn = target.getColumn();
        int targetRow = target.getRow();
        int sizeX = cast(int) this.costArray.length;
        int sizeY = cast(int) this.costArray[0].length;
        for (int column = 0; column < sizeX; column++) {
            for (int row = 0; row < sizeY; row++) {
                discoveryCalculation = cast(long) (this.mathUtil.abs(column - targetColumn)) + cast(long) (this.mathUtil.abs(row - targetRow));
                node = this.costArray[column][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0L;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        PathFindingNodeCost startNode = this.costArray[start.getColumn()][start.getRow()];
        this.openPriorityQueue.add(startNode);
        BasicGeographicMap geographicMapInterface = jcast!(BasicGeographicMap)(this.geographicMapInterface);
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        PathFindingNodeCost targetNode = this.costArray[target.getColumn()][target.getRow()];
        PathFindingNodeCost current;
        do {
            current = this.openPriorityQueue.poll();
            this.closedSet.add(current);
            if (current.equals(targetNode)) {
                return this.extractPath(start, current);
            }
            PathFindingNodeCost neighbor;
            PathFindingNodeCostInfo neighborInfo;
            long calculatedCost;
            for (int column = current.geographicMapCellPosition.getColumn() - 1; column < current.geographicMapCellPosition.getColumn() + 2; column++) {
                for (int row = current.geographicMapCellPosition.getRow() - 1; row < current.geographicMapCellPosition.getRow() + 2; row++) {
                    if (column > 0 && row > 0 && column < allBinaryTiledLayer.getColumns() && row < allBinaryTiledLayer.getRows() && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row))) {
                        neighbor = this.costArray[column][row];
                        if (this.closedSet.contains(neighbor)) {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP;
                        if (calculatedCost < neighborInfo.totalCostP || !this.openPriorityQueue.contains(neighbor)) {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!this.openPriorityQueue.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue.add(neighbor);
                                }
                            }
                        }
                    }
                }
            }
        } while (!this.openPriorityQueue.isEmpty());
        throw jthrowable(new JRuntimeException());
    }
    

    void findPathStart(GeographicMapCellPosition start, GeographicMapCellPosition target, MultipassState multipassState)
    {
        this.openPriorityQueue.clear();
        this.closedSet.clear();
        long discoveryCalculation;
        PathFindingNodeCost node;
        int targetColumn = target.getColumn();
        int targetRow = target.getRow();
        int sizeX = cast(int) this.costArray.length;
        int sizeY = cast(int) this.costArray[0].length;
        for (int column = 0; column < sizeX; column++) {
            for (int row = 0; row < sizeY; row++) {
                discoveryCalculation = cast(long) (this.mathUtil.abs(column - targetColumn)) + cast(long) (this.mathUtil.abs(row - targetRow));
                node = this.costArray[column][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0L;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        PathFindingNodeCost startNode = this.costArray[start.getColumn()][start.getRow()];
        this.openPriorityQueue.add(startNode);
        multipassState.step++;
    }
    

    BasicArrayList findPathEnd(GeographicMapCellPosition start, GeographicMapCellPosition target, MultipassState multipassState)
    {
        BasicGeographicMap geographicMapInterface = jcast!(BasicGeographicMap)(this.geographicMapInterface);
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        PathFindingNodeCost targetNode = this.costArray[target.getColumn()][target.getRow()];
        PathFindingNodeCost current;
        int total = 0;
        do {
            current = this.openPriorityQueue.poll();
            this.closedSet.add(current);
            if (current.equals(targetNode)) {
                return this.extractPath(start, current);
            }
            PathFindingNodeCost neighbor;
            PathFindingNodeCostInfo neighborInfo;
            long calculatedCost;
            for (int column = current.geographicMapCellPosition.getColumn() - 1; column < current.geographicMapCellPosition.getColumn() + 2; column++) {
                for (int row = current.geographicMapCellPosition.getRow() - 1; row < current.geographicMapCellPosition.getRow() + 2; row++) {
                    if (column > 0 && row > 0 && column < allBinaryTiledLayer.getColumns() && row < allBinaryTiledLayer.getRows() && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row))) {
                        neighbor = this.costArray[column][row];
                        if (this.closedSet.contains(neighbor)) {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP;
                        if (calculatedCost < neighborInfo.totalCostP || !this.openPriorityQueue.contains(neighbor)) {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!this.openPriorityQueue.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue.add(neighbor);
                                }
                            }
                        }
                    }
                }
            }
            total++;
            if (total > 10) {
                return this.basicArrayListUtil.getImmutableInstance();
            }
        } while (!this.openPriorityQueue.isEmpty());
        throw jthrowable(new JRuntimeException());
    }
    

    private BasicArrayList extractPath(GeographicMapCellPosition start, PathFindingNodeCost current)
    {
        BasicArrayList path = new BasicArrayListD();
        while (current.parent !is NullUtil.getInstance().NULL_OBJECT) {
            path.add(current.geographicMapCellPosition);
            current = jcast!(PathFindingNodeCost)(current.parent);
        }
        path.add(start);
        this.basicArrayListUtil.reverse(path);
        return path;
    }
}

