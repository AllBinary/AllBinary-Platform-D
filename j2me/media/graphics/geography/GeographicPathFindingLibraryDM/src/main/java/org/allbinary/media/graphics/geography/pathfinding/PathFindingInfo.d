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
module org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfoInterface;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase;
static import org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNode;

class PathFindingInfo : JObjectBase, org_allbinary_media_graphics_geography_pathfinding_PathFindingInfoInterface.PathFindingInfoInterface
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias PathFindingInfoInterface = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfoInterface.PathFindingInfoInterface;
    alias PathFindingNodeCostInfoFactoryBase = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase;
    alias GeographicPathFinderBase = org_allbinary_media_graphics_geography_pathfinding_GeographicPathFinderBase.GeographicPathFinderBase;
    alias PathFindingNode = org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode;
    private GeographicPathFinderBase pathFinder;
    private BasicArrayList startPathFindingNodeList;
    private BasicArrayList endPathFindingNodeList;
    private PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface;
    private static __gshared PathFindingInfo jcell_NULL_PATH_FINDING_INFO;
    static ref PathFindingInfo NULL_PATH_FINDING_INFO() { jclinit(); return jcell_NULL_PATH_FINDING_INFO; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PATH_FINDING_INFO = new PathFindingInfo(PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance());
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathFindingInfo()
{
    this.pathFinder = GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE;
}
    

    this(PathFindingNodeCostInfoFactoryBase pathFindingNodeCostInfoFactoryInterface, BasicArrayList startPathFindingNodeList, BasicArrayList endPathFindingNodeList)
    {
        this.jfields_PathFindingInfo();
        this.pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface;
        this.startPathFindingNodeList = startPathFindingNodeList;
        this.endPathFindingNodeList = endPathFindingNodeList;
    }
    

    BasicArrayList getStartPathFindingNodeList()
    {
        return this.startPathFindingNodeList;
    }
    

    BasicArrayList getEndPathFindingNodeList()
    {
        return this.endPathFindingNodeList;
    }
    

    GeographicPathFinderBase getPathFinder()
    {
        return this.pathFinder;
    }
    

    void addStartPathFindingNode(PathFindingNode startPathFindingNode)
    {
        this.startPathFindingNodeList.add(startPathFindingNode);
    }
    

    void addEndPathFindingNode(PathFindingNode endPathFindingNode)
    {
        this.endPathFindingNodeList.add(endPathFindingNode);
    }
    

    void setPathFinder(GeographicPathFinderBase pathFinder)
    {
        this.pathFinder = pathFinder;
    }
    

    PathFindingNodeCostInfoFactoryBase getPathFindingNodeCostInfoFactoryInterface()
    {
        return this.pathFindingNodeCostInfoFactoryInterface;
    }
}

