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
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor;

//1.4.2
class PathFinderGraphHackVisitor : org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasePathFinderGraphVisitor = org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor;
    static if (__traits(hasMember, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "visit") && __traits(getOverloads, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "visit").length > 0) alias visit = org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor.visit;
    static if (__traits(hasMember, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "fixPath") && __traits(getOverloads, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "fixPath").length > 0) alias fixPath = org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor.fixPath;
    static if (__traits(hasMember, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "isValid") && __traits(getOverloads, org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor, "isValid").length > 0) alias isValid = org_allbinary_game_media_graphics_geography_map_racetrack_BasePathFinderGraphVisitor.BasePathFinderGraphVisitor.isValid;
    

    this(BasicGeographicMap geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight)
    {
        super(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight);
    }
    

    override void visit(JObject graph, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
    {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
    }
    

    private void fixStart(JObject graph, BasicArrayList startPathFindingNodeList)
    {
    }
    

    private void fixEnd(JObject graph, BasicArrayList endPathFindingNodeList)
    {
    }
    

    private void fixOverPassEdges(JObject graph)
    {
    }
    

    override void fixPath(BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList, BasicArrayList pathList)
    {
    }
    

    private void removeOverPassEdges(BasicArrayList pathList)
    {
    }
    

    override bool isValid(JObject graphPath)
    {
        return false;
    }
}

