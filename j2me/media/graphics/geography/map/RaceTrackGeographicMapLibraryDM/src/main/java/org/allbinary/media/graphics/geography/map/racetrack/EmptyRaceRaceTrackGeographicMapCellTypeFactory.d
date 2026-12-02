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
module org_allbinary_media_graphics_geography_map_racetrack_EmptyRaceRaceTrackGeographicMapCellTypeFactory;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoData;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;

class EmptyRaceRaceTrackGeographicMapCellTypeFactory : org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias PathFindingNodeCostInfoData = org_allbinary_media_graphics_geography_pathfinding_PathFindingNodeCostInfoData.PathFindingNodeCostInfoData;
    alias RaceTrackGeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory;
    alias RaceTrackGeographicMapCellType = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType;
    private static __gshared EmptyRaceRaceTrackGeographicMapCellTypeFactory jcell_instanceC;
    private static ref EmptyRaceRaceTrackGeographicMapCellTypeFactory instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new EmptyRaceRaceTrackGeographicMapCellTypeFactory();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory, "getInstance") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory, "getInstance").length > 0) alias getInstance = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory.getInstance;
    

    static EmptyRaceRaceTrackGeographicMapCellTypeFactory getInstance()
    {
        return EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC;
    }
    

    this()
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.EMPTY_CELL_TYPE = new RaceTrackGeographicMapCellType(commonStrings.EMPTY, 0, PathFindingNodeCostInfoData.getInstance().MAX_NODE_COST, 1);
        this.EASY_CELL_TYPE = new RaceTrackGeographicMapCellType("Easy", 19, 1, 0);
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
    }
}

