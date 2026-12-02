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
module org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor;

import jall;
static import org_jgrapht_GraphPath;
static import org_jgrapht_graph_SimpleWeightedGraph;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNode;
static import org_allbinary_util_BasicArrayList;

class BasePathFinderGraphVisitor : org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase
{
    alias GraphPath = org_jgrapht_GraphPath.GraphPath;
    alias SimpleWeightedGraph = org_jgrapht_graph_SimpleWeightedGraph.SimpleWeightedGraph;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias PathFinderGraphVisitorBase = org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase;
    alias PathFindingNode = org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    BasicGeographicMap geographicMapInterface;
    int edgeMinimum;
    int minPathWeight;
    int maxPathWeight;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase, "visit") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase, "visit").length > 0) alias visit = org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase.visit;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase, "fixPath") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase, "fixPath").length > 0) alias fixPath = org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase.fixPath;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase, "isValid") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase, "isValid").length > 0) alias isValid = org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase.isValid;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase, "getInvalidReason") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase, "getInvalidReason").length > 0) alias getInvalidReason = org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase.getInvalidReason;
    

    this(BasicGeographicMap geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight)
    {
        this.geographicMapInterface = geographicMapInterface;
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
    }
    

    void visit(SimpleWeightedGraph graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
    {
    }
    

    override void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
    {
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode startPathFindingNode = jcast!(PathFindingNode)(startPathFindingNodeList.get(index));
            pathList.remove(startPathFindingNode.geographicMapCellPosition);
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
        }
    }
    

    bool isValid(GraphPath graphPath)
    {
        if (graphPath.getEdgeList().size() > this.edgeMinimum && graphPath.getWeight() < this.maxPathWeight && graphPath.getWeight() > this.minPathWeight) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    string getInvalidReason(GraphPath graphPath)
    {
        StringMaker stringBuffer = new StringMaker();
        if (graphPath.getEdgeList().size() < this.edgeMinimum) {
            stringBuffer.append("Ignoring Small: " ~ jstr(graphPath.getEdgeList().size()));
        }
        if (graphPath.getWeight() <= this.minPathWeight) {
            stringBuffer.append(" Low Weighted Path: " ~ jstr(graphPath.getWeight()));
        }
        if (graphPath.getWeight() >= this.maxPathWeight) {
            stringBuffer.append(" To High Weighted Path: " ~ jstr(graphPath.getWeight()));
        }
        return jstr(stringBuffer);
    }
}

