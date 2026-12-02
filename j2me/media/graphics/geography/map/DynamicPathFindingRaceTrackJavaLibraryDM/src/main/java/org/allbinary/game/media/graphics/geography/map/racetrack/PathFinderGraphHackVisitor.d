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
module org_allbinary_game_media_graphics_geography_map_racetrack_PathFinderGraphHackVisitor;

import jall;
static import org_jgrapht_GraphPath;
static import org_jgrapht_graph_DefaultWeightedEdge;
static import org_jgrapht_graph_SimpleWeightedGraph;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNode;
static import org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor;

class PathFinderGraphHackVisitor : org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor
{
    alias GraphPath = org_jgrapht_GraphPath.GraphPath;
    alias DefaultWeightedEdge = org_jgrapht_graph_DefaultWeightedEdge.DefaultWeightedEdge;
    alias SimpleWeightedGraph = org_jgrapht_graph_SimpleWeightedGraph.SimpleWeightedGraph;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias BasicGeographicMapUtil = org_allbinary_media_graphics_geography_map_BasicGeographicMapUtil.BasicGeographicMapUtil;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias RaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap;
    alias PathFindingNode = org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode;
    alias BasePathFinderGraphVisitor = org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathFinderGraphHackVisitor()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "visit") && __traits(getOverloads, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "visit").length > 0) alias visit = org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor.visit;
    static if (__traits(hasMember, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "fixPath") && __traits(getOverloads, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "fixPath").length > 0) alias fixPath = org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor.fixPath;
    static if (__traits(hasMember, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "isValid") && __traits(getOverloads, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "isValid").length > 0) alias isValid = org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor.isValid;
    

    this(BasicGeographicMap geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight)
    {
        super(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight);
        this.jfields_PathFinderGraphHackVisitor();
    }
    

    override void visit(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
    {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
    }
    

    private void fixStart(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList)
    {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode startPathFindingNode = jcast!(PathFindingNode)(startPathFindingNodeList.get(index));
            GeographicMapCellPosition geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
            int column = geographicMapCellPosition.getColumn();
            int row = geographicMapCellPosition.getRow();
            int nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow)) {
                GeographicMapCellPosition geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.removeEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
    }
    

    private void fixEnd(SimpleWeightedGraph graph, BasicArrayList endPathFindingNodeList)
    {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        for (int index = endPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode endPathFindingNode = jcast!(PathFindingNode)(endPathFindingNodeList.get(index));
            GeographicMapCellPosition geographicMapCellPosition = endPathFindingNode.geographicMapCellPosition;
            graph.addVertex(geographicMapCellPosition);
            int column = geographicMapCellPosition.getColumn();
            int row = geographicMapCellPosition.getRow();
            int nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow)) {
                GeographicMapCellPosition geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.addEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
    }
    

    private void fixOverPassEdges(SimpleWeightedGraph graph)
    {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        RaceTrackGeographicMap raceTrackGeographicMap = jcast!(RaceTrackGeographicMap)(this.geographicMapInterface);
        CellPosition[] CellPositionArray = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray();
        for (int index = cast(int) CellPositionArray.length - 1; index >= 0; index--) {
            CellPosition overPassGeographicMapCellPosition = CellPositionArray[index];
            this.logUtil.putF("Fixing Over Pass: " ~ jstr(overPassGeographicMapCellPosition.getColumn()) ~ ", " ~ jstr(overPassGeographicMapCellPosition.getRow()), this, "fixOverPassEdges");
            GeographicMapCellPosition underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            GeographicMapCellPosition rightUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() + 1, overPassGeographicMapCellPosition.getRow());
            GeographicMapCellPosition leftUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() - 1, overPassGeographicMapCellPosition.getRow());
            graph.removeEdge(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.removeEdge(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
            graph.addVertex(overPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
        }
    }
    

    override void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
    {
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode endPathFindingNode = jcast!(PathFindingNode)(endPathFindingNodeList.get(index));
            PathFindingNode startPathFindingNode = jcast!(PathFindingNode)(startPathFindingNodeList.get(index));
            if (BasicGeographicMapUtil.getInstance().isSameCellPosition(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)) {
                if (pathList.remove(endPathFindingNode.geographicMapCellPosition)) {
                    pathList.remove(startPathFindingNode.geographicMapCellPosition);
                    pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
                }
            }
        }
        this.removeOverPassEdges(pathList);
    }
    

    private void removeOverPassEdges(BasicArrayList pathList)
    {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        RaceTrackGeographicMap raceTrackGeographicMap = jcast!(RaceTrackGeographicMap)(this.geographicMapInterface);
        CellPosition[] CellPositionArray = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray();
        for (int index = cast(int) CellPositionArray.length - 1; index >= 0; index--) {
            CellPosition overPassGeographicMapCellPosition = CellPositionArray[index];
            GeographicMapCellPosition underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            int indexOf = pathList.indexOf(overPassGeographicMapCellPosition);
            if (indexOf != -1) {
                pathList.set(indexOf, underPassGeographicMapCellPosition);
            }
        }
    }
    

    override bool isValid(GraphPath graphPath)
    {
        if (graphPath.getEdgeList().size() > edgeMinimum && graphPath.getWeight() < maxPathWeight && graphPath.getWeight() > minPathWeight) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

