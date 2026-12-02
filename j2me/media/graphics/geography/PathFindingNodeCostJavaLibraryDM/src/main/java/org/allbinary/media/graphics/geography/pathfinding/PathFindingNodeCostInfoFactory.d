/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2006 AllBinary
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
module org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactory;

import jall;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfo;

class PathFindingNodeCostInfoFactory : org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase
{
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias PathFindingNodeCostInfoFactoryBase = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase;
    alias PathFindingNodeCostInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfo.PathFindingNodeCostInfo;
    private PathFindingNodeCostInfo[][] pathFindingNodeCostInfoAdjacencyList;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase, "create") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase, "create").length > 0) alias create = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase.create;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase, "getTotalCost") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase, "getTotalCost").length > 0) alias getTotalCost = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase.getTotalCost;
    

    this(int max)
    {
        this.pathFindingNodeCostInfoAdjacencyList = new PathFindingNodeCostInfo[][](max, max);
    }
    

    override void create(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, long costFromStart, long costToEnd)
    {
        this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd);
    }
    

    PathFindingNodeCostInfo getInstance(GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, long costFromStart, long costToEnd)
    {
        PathFindingNodeCostInfo pathFindingNodeCostInfo = this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition);
        if (pathFindingNodeCostInfo is null) {
            pathFindingNodeCostInfo = new PathFindingNodeCostInfo(costFromStart, costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
            this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()][goingToGeographicMapCellPosition.getId()] = pathFindingNodeCostInfo;
        } else {
            pathFindingNodeCostInfo.setCostFromStart(costFromStart);
            pathFindingNodeCostInfo.setCostToEnd(costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
        }
        return pathFindingNodeCostInfo;
    }
    

    PathFindingNodeCostInfo getInstance(GeographicMapCellPosition goingToFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
    {
        return this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId()][goingToFromGeographicMapCellPosition.getId()];
    }
    

    override long getTotalCost(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
    {
        return this.getInstance(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP;
    }
}

