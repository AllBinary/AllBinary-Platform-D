/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase;

import jall;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBaseInterface;

class PathFindingNodeCostInfoFactoryBase : JObjectBase, org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBaseInterface.PathFindingNodeCostInfoFactoryBaseInterface
{
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias PathFindingNodeCostInfoFactoryBaseInterface = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBaseInterface.PathFindingNodeCostInfoFactoryBaseInterface;
    private static __gshared PathFindingNodeCostInfoFactoryBase jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE;
    static ref PathFindingNodeCostInfoFactoryBase NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE() { jclinit(); return jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = new PathFindingNodeCostInfoFactoryBase();
}
    

    void create(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition, long costFromStart, long costToEnd)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    long getTotalCost(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition comingFromGeographicMapCellPosition, GeographicMapCellPosition geographicMapCellPosition)
    {
        throw jthrowable(new JRuntimeException());
    }
}

