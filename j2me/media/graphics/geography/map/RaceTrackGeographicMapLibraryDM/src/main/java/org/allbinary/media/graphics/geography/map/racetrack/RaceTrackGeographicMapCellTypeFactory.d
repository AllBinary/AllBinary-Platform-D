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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory;

import jall;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypes;

class RaceTrackGeographicMapCellTypeFactory : org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory
{
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias RaceTrackGeographicMapCellType = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType;
    alias RaceTrackGeographicMapCellTypes = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypes.RaceTrackGeographicMapCellTypes;
    GeographicMapCellType EMPTY_CELL_TYPE;
    GeographicMapCellType EASY_CELL_TYPE;
    RaceTrackGeographicMapCellType BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType TOP_LEFT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType TOP_RIGHT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType START_LINE_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
    GeographicMapCellType FINISH_LINE_ROAD_CELL_TYPE;
    private static __gshared RaceTrackGeographicMapCellTypeFactory jcell_instanceC;
    private static ref RaceTrackGeographicMapCellTypeFactory instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new RaceTrackGeographicMapCellTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RaceTrackGeographicMapCellTypeFactory()
{
    this.EMPTY_CELL_TYPE = new GeographicMapCellType(0, -1);
    this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
    this.FINISH_LINE_ROAD_CELL_TYPE = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE;
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getInstance") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getInstance").length > 0) alias getInstance = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getInstance;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getStartType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getStartType").length > 0) alias getStartType = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getStartType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEndType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEndType").length > 0) alias getEndType = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getEndType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEmptyType") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "getEmptyType").length > 0) alias getEmptyType = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.getEmptyType;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "isPath") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory, "isPath").length > 0) alias isPath = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory.isPath;
    

    static RaceTrackGeographicMapCellTypeFactory getInstance()
    {
        return RaceTrackGeographicMapCellTypeFactory.instanceC;
    }
    

    this()
    {
        this.jfields_RaceTrackGeographicMapCellTypeFactory();
        RaceTrackGeographicMapCellTypes raceTrackGeographicMapCellTypes = RaceTrackGeographicMapCellTypes.getInstance();
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE;
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE;
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
        this.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE;
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
    }
    

    override int getStartType()
    {
        return this.START_LINE_ROAD_CELL_TYPE.getType();
    }
    

    override int getEndType()
    {
        return this.FINISH_LINE_ROAD_CELL_TYPE.getType();
    }
    

    override int getEmptyType()
    {
        return this.EMPTY_CELL_TYPE.getType();
    }
    

    override bool isPath(GeographicMapCellType cellType)
    {
        if (cellType !is this.EMPTY_CELL_TYPE && cellType !is this.EASY_CELL_TYPE) {
            return true;
        }
        return false;
    }
}

