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
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNode;
static import org_allbinary_util_BasicArrayList;

//1.4.2
class BasePathFinderGraphVisitor : org_allbinary_media_graphics_geography_pathfinding_PathFinderGraphVisitorBase.PathFinderGraphVisitorBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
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
    

    override void visit(JObject graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
    {
    }
    

    override void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
    {
        PathFindingNode startPathFindingNode;
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            startPathFindingNode = jcast!(PathFindingNode)(startPathFindingNodeList.get(index));
            pathList.remove(startPathFindingNode.geographicMapCellPosition);
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
        }
    }
    

    override bool isValid(JObject graphPath)
    {
        return false;
    }
    

    override string getInvalidReason(JObject graphPath)
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
}

