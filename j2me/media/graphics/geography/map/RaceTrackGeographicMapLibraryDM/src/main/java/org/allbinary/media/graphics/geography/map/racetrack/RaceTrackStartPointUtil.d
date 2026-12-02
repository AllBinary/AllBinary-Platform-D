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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackStartPointUtil;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNode;

class RaceTrackStartPointUtil : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias PathFindingNode = org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode;
    

    static GPoint get(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int index)
    {
        BasicArrayList list = pathFindingInfo.getStartPathFindingNodeList();
        PathFindingNode startPathFindingNode = jcast!(PathFindingNode)(list.get(index));
        GeographicMapCellPosition geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
        GPoint point = geographicMapCellPosition.getPoint();
        return PointFactory.getInstance().createXY(point.getX(), point.getY() + geographicMapInterface.getAllBinaryTiledLayer().getHalfCellHeight());
    }
}

