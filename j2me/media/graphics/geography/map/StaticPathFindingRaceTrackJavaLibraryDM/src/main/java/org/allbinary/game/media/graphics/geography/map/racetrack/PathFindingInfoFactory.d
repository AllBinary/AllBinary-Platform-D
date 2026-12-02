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
module org_allbinary_game_media_graphics_geography_map_racetrack_PathFindingInfoFactory;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase;
static import org_allbinary_util_BasicArrayListS;

class PathFindingInfoFactory : org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasePathFindingInfoFactory = org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory;
    alias RaceTrackRoadsGeographicMapCellHistoryFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory.RaceTrackRoadsGeographicMapCellHistoryFactory;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias PathFindingNodeCostInfoFactoryBase = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoFactoryBase.PathFindingNodeCostInfoFactoryBase;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    private static __gshared PathFindingInfoFactory jcell_instance;
    private static ref PathFindingInfoFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PathFindingInfoFactory();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "getInstancePathFindingInfo") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory, "getInstancePathFindingInfo").length > 0) alias getInstancePathFindingInfo = org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory.BasePathFindingInfoFactory.getInstancePathFindingInfo;
    

    static PathFindingInfoFactory getInstance()
    {
        return PathFindingInfoFactory.instance;
    }
    

    this()
    {
    }
    

    override PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int[][] graphArray)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        PreLogUtil.put(commonStrings.START, this, commonStrings.GET_INSTANCE);
        PathFindingInfo pathFindingInfo = new PathFindingInfo(new PathFindingNodeCostInfoFactoryBase(), new BasicArrayListS(1), new BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().init_();
        this.init_(geographicMapInterface, pathFindingInfo, graphArray);
        return pathFindingInfo;
    }
}

