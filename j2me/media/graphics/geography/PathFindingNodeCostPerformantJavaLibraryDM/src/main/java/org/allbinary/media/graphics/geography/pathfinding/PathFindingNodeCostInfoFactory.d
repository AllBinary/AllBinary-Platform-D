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
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase;

class PathFindingNodeCostInfoFactory : org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase
{
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias RaceTrackGeographicMapCellType = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType;
    alias PathFindingNodeCostInfoFactoryBase = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase, "create") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase, "create").length > 0) alias create = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase.create;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase, "getTotalCost") && __traits(getOverloads, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase, "getTotalCost").length > 0) alias getTotalCost = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase.getTotalCost;
    

    this(int max)
    {
    }
    

    override void create(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition goingToGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, long costFromStart, long costToEnd)
    {
    }
    

    override long getTotalCost(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
    {
        GeographicMapCellType geographicMapCellType = geographicMapInterface.getCellTypeAt(comingFromGeographicMapCellPosition);
        GeographicMapCellType geographicMapCellType2 = geographicMapInterface.getCellTypeAt(geographicMapCellPosition);
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = jcast!(RaceTrackGeographicMapCellType)(geographicMapCellType);
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType2 = jcast!(RaceTrackGeographicMapCellType)(geographicMapCellType2);
        return cast(long) (raceTrackGeographicMapCellType.getTravelCost()) + cast(long) (raceTrackGeographicMapCellType2.getTravelCost());
    }
}

