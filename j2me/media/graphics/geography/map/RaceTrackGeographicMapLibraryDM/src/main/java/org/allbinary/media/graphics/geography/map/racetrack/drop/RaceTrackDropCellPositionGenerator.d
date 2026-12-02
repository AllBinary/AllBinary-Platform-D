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
module org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator;
static import org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap;
static import org_allbinary_media_graphics_geography_map_racetrack_NullRaceTrackGeographicMap;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;

class RaceTrackDropCellPositionGenerator : org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias BaseDropCellPositionGenerator = org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator;
    alias BaseRaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap.BaseRaceTrackGeographicMap;
    alias NullRaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_NullRaceTrackGeographicMap.NullRaceTrackGeographicMap;
    alias RaceTrackGeographicMapCellType = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType;
    alias RaceTrackGeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory;
    alias RaceTrackGeographicMapInterface = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterface.RaceTrackGeographicMapInterface;
    alias RaceTrackRoadsGeographicMapCellHistoryFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory.RaceTrackRoadsGeographicMapCellHistoryFactory;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    BasicArrayList list;
    private TimeDelayHelper timeDelayHelper;
    private int STRAIGHTAWAY = 4;
    RaceTrackGeographicMapInterface raceTrackGeographicMap;
    GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
    private BasicArrayListUtil basicArrayListUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RaceTrackDropCellPositionGenerator()
{
    this.list = new BasicArrayListD();
    this.raceTrackGeographicMap = NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP;
    this.raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "isDropAllowedAt") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "isDropAllowedAt").length > 0) alias isDropAllowedAt = org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator.isDropAllowedAt;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "update") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "update").length > 0) alias update = org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator.update;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "processTick") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator, "processTick").length > 0) alias processTick = org_allbinary_media_graphics_geography_map_drop_BaseDropCellPositionGenerator.BaseDropCellPositionGenerator.processTick;
    

    this()
    {
        this.jfields_RaceTrackDropCellPositionGenerator();
        this.timeDelayHelper = new TimeDelayHelper(10000);
    }
    

    private void init_()
    {
        this.list.clear();
    }
    

    override bool isDropAllowedAt(GeographicMapCellPosition geographicMapCellPosition)
    {
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = jcast!(RaceTrackGeographicMapCellType)(this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition));
        RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = jcast!(RaceTrackGeographicMapCellTypeFactory)(this.raceTrackGeographicMapCellTypeFactory);
        if (raceTrackGeographicMapCellType is raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE || raceTrackGeographicMapCellType is raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE) {
            return true;
        }
        return false;
    }
    

    override void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
    {
        this.init_();
        BaseRaceTrackGeographicMap baseRaceTrackGeographicMap = jcast!(BaseRaceTrackGeographicMap)(geographicMapInterface);
        this.raceTrackGeographicMap = baseRaceTrackGeographicMap;
        this.raceTrackGeographicMapCellTypeFactory = jcast!(RaceTrackGeographicMapCellTypeFactory)(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory());
        GeographicMapCellHistory roadGeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance();
        BasicArrayList trackedList = roadGeographicMapCellHistory.getTracked();
        GeographicMapCellPosition geographicMapCellPosition;
        int lastIndex = trackedList.size() - 1;
        int total;
        int ahead;
        for (int index = lastIndex; index > 0; index--) {
            geographicMapCellPosition = jcast!(GeographicMapCellPosition)(trackedList.get(index));
            total = 0;
            ahead = index;
            while (this.isDropAllowedAt(jcast!(GeographicMapCellPosition)(trackedList.get(ahead)))) {
                total++;
                if (total > this.STRAIGHTAWAY) {
                    this.list.add(geographicMapCellPosition);
                    break;
                }
                ahead++;
                if (ahead > lastIndex) {
                    break;
                }
            }
        }
        int size = this.list.size();
        for (int index = size - 1; index >= 0; index--) {
            this.drop(allBinaryGameLayerManager, index);
        }
    }
    

    override void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)) {
            int index = this.basicArrayListUtil.getRandomIndex(this.list);
            this.drop(allBinaryLayerManager, index);
        }
    }
    

    void drop(AllBinaryLayerManager allBinaryLayerManager, int index)
    {
        throw jthrowable(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED));
    }
}

