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
module org_allbinary_media_graphics_geography_pathfinding_PathGenerator;

import jall;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_media_graphics_geography_pathfinding_PathGeneratorInterface;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase;
static import org_allbinary_media_graphics_geography_pathfinding_MultipassState;

class PathGenerator : JObjectBase, org_allbinary_media_graphics_geography_pathfinding_PathGeneratorInterface.PathGeneratorInterface
{
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias PathGeneratorInterface = org_allbinary_media_graphics_geography_pathfinding_PathGeneratorInterface.PathGeneratorInterface;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias GeographicPathFinderBase = org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase;
    alias MultipassState = org_allbinary_media_graphics_geography_pathfinding_MultipassState.MultipassState;
    private static __gshared PathGenerator jcell_SINGLETON;
    private static ref PathGenerator SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new PathGenerator();
}
    

    static PathGenerator getInstance()
    {
        return PathGenerator.SINGLETON;
    }
    

    this()
    {
    }
    

    void init_(JObject geographicMapInterface, int totalPaths)
    {
    }
    

    BasicArrayList getInstanceNoCache(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int totalPaths)
    {
        BasicArrayList geographicMapCellPositionBasicArrayList = this.create(geographicMapInterface, pathFindingInfo, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }
    

    BasicArrayList createList(BasicGeographicMap geographicMapInterface, GeographicMapCellHistory geographicMapCellHistory, PathFindingInfo pathFindingInfo, int totalPaths)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    private BasicArrayList create(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int totalPaths)
    {
        BasicArrayList startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        BasicArrayList endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        GeographicPathFinderBase geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        BasicArrayList geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }
    

    BasicArrayList createN(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int totalPaths, MultipassState multipassState)
    {
        BasicArrayList startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        BasicArrayList endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        GeographicPathFinderBase geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        BasicArrayList geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState);
        return geographicMapCellPositionBasicArrayList;
    }
    

    private bool isValid(BasicArrayList pathList, GeographicMapCellHistory geographicMapCellHistory)
    {
        throw jthrowable(new JRuntimeException());
    }
}

