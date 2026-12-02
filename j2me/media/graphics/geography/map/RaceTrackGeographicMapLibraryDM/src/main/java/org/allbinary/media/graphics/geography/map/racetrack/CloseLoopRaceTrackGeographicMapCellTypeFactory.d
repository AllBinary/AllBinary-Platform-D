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
module org_allbinary_media_graphics_geography_map_racetrack_CloseLoopRaceTrackGeographicMapCellTypeFactory;

import jall;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_EmptyRaceRaceTrackGeographicMapCellTypeFactory;

class CloseLoopRaceTrackGeographicMapCellTypeFactory : org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory
{
    alias RaceTrackGeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory;
    alias EmptyRaceRaceTrackGeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_racetrack_EmptyRaceRaceTrackGeographicMapCellTypeFactory.EmptyRaceRaceTrackGeographicMapCellTypeFactory;
    private static __gshared CloseLoopRaceTrackGeographicMapCellTypeFactory jcell_instanceC;
    private static ref CloseLoopRaceTrackGeographicMapCellTypeFactory instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new CloseLoopRaceTrackGeographicMapCellTypeFactory();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory, "getInstance") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory, "getInstance").length > 0) alias getInstance = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory.getInstance;
    

    static CloseLoopRaceTrackGeographicMapCellTypeFactory getInstance()
    {
        return CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC;
    }
    

    this()
    {
        this.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance().EMPTY_CELL_TYPE;
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
        this.FINISH_LINE_ROAD_CELL_TYPE = this.START_LINE_ROAD_CELL_TYPE;
    }
}

