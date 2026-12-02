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
module org_allbinary_game_media_graphics_geography_map_racetrack_DynamicRaceTracksPathPrinter;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterfaceFactoryInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTracksPathPrinter;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_media_graphics_geography_pathfinding_PathGenerator;

class DynamicRaceTracksPathPrinter : org_allbinary_media_graphics_geography_map_racetrack_RaceTracksPathPrinter.RaceTracksPathPrinter
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias RaceTrackGeographicMapInterfaceFactoryInterface = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterfaceFactoryInterface.RaceTrackGeographicMapInterfaceFactoryInterface;
    alias RaceTrackRoadsGeographicMapCellHistoryFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory.RaceTrackRoadsGeographicMapCellHistoryFactory;
    alias RaceTracksPathPrinter = org_allbinary_media_graphics_geography_map_racetrack_RaceTracksPathPrinter.RaceTracksPathPrinter;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias PathGenerator = org_allbinary_media_graphics_geography_pathfinding_PathGenerator.PathGenerator;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DynamicRaceTracksPathPrinter()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_DynamicRaceTracksPathPrinter();
}
    

    void printAllPaths(RaceTrackGeographicMapInterfaceFactoryInterface raceTrackGeographicMapInterfaceFactoryInterface, PathFindingInfo pathFindingInfo, int size)
    {
        try {
            for (int index = 0; index < size; index++) {
                BasicGeographicMap geographicMapInterface = raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance(SmallIntegerSingletonFactory.getInstance().getAt(index));
                BasicArrayList list = PathGenerator.getInstance().createList(geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance(), pathFindingInfo, 10);
                System.out_println("Track " ~ jstr(index));
                this.printPaths(list);
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
        }
    }
}

