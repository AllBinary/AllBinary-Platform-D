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
module org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryInterface;

import jall;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBaseInterface;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfo;

interface PathFindingNodeCostInfoFactoryInterface : JObject, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBaseInterface.PathFindingNodeCostInfoFactoryBaseInterface
{
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias PathFindingNodeCostInfoFactoryBaseInterface = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBaseInterface.PathFindingNodeCostInfoFactoryBaseInterface;
    alias PathFindingNodeCostInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfo.PathFindingNodeCostInfo;
    PathFindingNodeCostInfo getInstance(GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, long costFromStart, long costToEnd);
    PathFindingNodeCostInfo getInstance(GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition);
    long getTotalCost(GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition);
}

