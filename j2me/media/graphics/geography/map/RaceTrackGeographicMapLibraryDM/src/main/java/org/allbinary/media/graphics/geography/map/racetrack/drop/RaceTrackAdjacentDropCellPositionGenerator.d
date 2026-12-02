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
module org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackAdjacentDropCellPositionGenerator;

import jall;
static import org_allbinary_game_identification_GroupCommonFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_direction_Direction;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_game_identification_BasicGroupFactory;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_geographic_map_LayerCoveringCellPositionsUtil;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapDirectionUtil;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionGeneratorInterface;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;
static import org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator;
static import org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackAdjacentDropLayerFactory;

class RaceTrackAdjacentDropCellPositionGenerator : org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator
{
    alias GroupCommonFactory = org_allbinary_game_identification_GroupCommonFactory.GroupCommonFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias BasicGroupFactory = org_allbinary_game_identification_BasicGroupFactory.BasicGroupFactory;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias LayerCoveringCellPositionsUtil = org_allbinary_game_layer_geographic_map_LayerCoveringCellPositionsUtil.LayerCoveringCellPositionsUtil;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias BasicGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_BasicGeographicMapCellPositionFactory.BasicGeographicMapCellPositionFactory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapDirectionUtil = org_allbinary_media_graphics_geography_map_GeographicMapDirectionUtil.GeographicMapDirectionUtil;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias DropCellPositionGeneratorInterface = org_allbinary_media_graphics_geography_map_drop_DropCellPositionGeneratorInterface.DropCellPositionGeneratorInterface;
    alias DropCellPositionHistory = org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory.DropCellPositionHistory;
    alias BaseRaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap.BaseRaceTrackGeographicMap;
    alias RaceTrackGeographicMapCellType = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType;
    alias RaceTrackGeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias RaceTrackDropCellPositionGenerator = org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator;
    alias RaceTrackAdjacentDropLayerFactory = org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackAdjacentDropLayerFactory.RaceTrackAdjacentDropLayerFactory;
    private LayerCoveringCellPositionsUtil layerCoveringCellPositionsUtil;
    private GroupCommonFactory groupCommonFactory;
    private GeographicMapCellPosition[] surroundingCellPositions;
    private ABHashtable hashtable;
    private GeographicMapDirectionUtil geographicMapDirectionUtil;
    private static __gshared RaceTrackAdjacentDropCellPositionGenerator jcell_SINGLETON;
    private static ref RaceTrackAdjacentDropCellPositionGenerator SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new RaceTrackAdjacentDropCellPositionGenerator();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RaceTrackAdjacentDropCellPositionGenerator()
{
    this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance();
    this.groupCommonFactory = GroupCommonFactory.getInstance();
    this.surroundingCellPositions = new GeographicMapCellPosition[](4);
    this.hashtable = StdUtil.getInstance().createHashtable();
    this.geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator, "update") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator, "update").length > 0) alias update = org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator.update;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator, "drop") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator, "drop").length > 0) alias drop = org_allbinary_media_graphics_geography_map_racetrack_drop_RaceTrackDropCellPositionGenerator.RaceTrackDropCellPositionGenerator.drop;
    

    static DropCellPositionGeneratorInterface getInstance()
    {
        return RaceTrackAdjacentDropCellPositionGenerator.SINGLETON;
    }
    

    this()
    {
        this.jfields_RaceTrackAdjacentDropCellPositionGenerator();
    }
    

    private GeographicMapCellPosition getFirstNonRoadAdjacentCellPosition(int column, int row)
    {
        GeographicMapCellPosition nonRoadGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory();
        this.surroundingCellPositions[0] = geographicMapCellPositionFactory.getAt(column, row - 1);
        this.surroundingCellPositions[1] = geographicMapCellPositionFactory.getAt(column, row + 1);
        this.surroundingCellPositions[2] = geographicMapCellPositionFactory.getAt(column - 1, row);
        this.surroundingCellPositions[3] = geographicMapCellPositionFactory.getAt(column + 1, row);
        BaseRaceTrackGeographicMap baseRaceTrackGeographicMap = jcast!(BaseRaceTrackGeographicMap)(this.raceTrackGeographicMap);
        RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = jcast!(RaceTrackGeographicMapCellTypeFactory)(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory());
        GeographicMapCellPosition geographicMapCellPosition;
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType;
        for (int index = cast(int) this.surroundingCellPositions.length; --index >= 0; ) {
            geographicMapCellPosition = this.surroundingCellPositions[index];
            raceTrackGeographicMapCellType = jcast!(RaceTrackGeographicMapCellType)(this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition));
            if (!raceTrackGeographicMapCellTypeFactory.isPath(raceTrackGeographicMapCellType)) {
                nonRoadGeographicMapCellPosition = geographicMapCellPosition;
                break;
            }
        }
        return nonRoadGeographicMapCellPosition;
    }
    

    override void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
    {
        this.hashtable.put(AllBinaryGameLayerManager.ID, allBinaryGameLayerManager);
        super.update(allBinaryGameLayerManager, geographicMapInterface);
    }
    

    override void drop(AllBinaryLayerManager allBinaryLayerManager, int index)
    {
        GeographicMapCellPosition geographicMapCellPosition = jcast!(GeographicMapCellPosition)(this.list.get(index));
        GeographicMapCellPosition randomGeographicMapCellPosition = this.getFirstNonRoadAdjacentCellPosition(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow());
        if (randomGeographicMapCellPosition is null) {
            return;
        }
        DropCellPositionHistory dropCellPositionHistory = DropCellPositionHistory.getInstance();
        if (!dropCellPositionHistory.isCellPositionWithDrop(geographicMapCellPosition)) {
            Direction direction = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition(randomGeographicMapCellPosition, geographicMapCellPosition);
            JObject objectCanBeNull = this.hashtable.get(this.groupCommonFactory.ID);
            if (objectCanBeNull !is null) {
            } else {
                this.hashtable.put(this.groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY);
            }
            this.hashtable.put(DirectionFactory.getInstance().NAME, direction);
            GPoint point = randomGeographicMapCellPosition.getPoint();
            int x = point.getX();
            int y = point.getY();
            int z = point.getZ();
            AllBinaryLayer layerInterface = RaceTrackAdjacentDropLayerFactory.getInstance().getRandomInstance().getNextInstance(hashtable, x, y, z);
            BaseRaceTrackGeographicMap baseRaceTrackGeographicMap = jcast!(BaseRaceTrackGeographicMap)(this.raceTrackGeographicMap);
            BasicArrayList list = this.layerCoveringCellPositionsUtil.getAll(baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, new BasicArrayListD());
            if (dropCellPositionHistory.anyCellPositionWithDrop(list)) {
                return;
            }
            GeographicMapCellType geographicMapCellType;
            for (int index2 = list.size(); --index2 >= 0; ) {
                geographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt(jcast!(GeographicMapCellPosition)(list.get(index2)));
                if (this.raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                    return;
                }
            }
            dropCellPositionHistory.addAll(list, layerInterface);
            allBinaryLayerManager.append(layerInterface);
        }
    }
}

