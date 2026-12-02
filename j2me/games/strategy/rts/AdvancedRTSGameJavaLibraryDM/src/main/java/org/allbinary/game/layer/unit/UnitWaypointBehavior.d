/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_unit_UnitWaypointBehavior;

import jall;
static import org_allbinary_game_input_form_PrimaryWaypointHelper;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_RTSLayerEvent;
static import org_allbinary_game_layer_SensorAction;
static import org_allbinary_game_layer_SensorActionFactory;
static import org_allbinary_game_layer_WaypointBehaviorBase;
static import org_allbinary_game_layer_building_BuildingLayer;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_waypoint_event_WaypointEventListenerInterface;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_layer_unit_UnitWaypointStrings;
static import org_allbinary_game_layer_unit_UnitLayer;

class UnitWaypointBehavior : org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, org_allbinary_game_layer_waypoint_event_WaypointEventListenerInterface.WaypointEventListenerInterface
{
    alias PrimaryWaypointHelper = org_allbinary_game_input_form_PrimaryWaypointHelper.PrimaryWaypointHelper;
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias RTSLayerEvent = org_allbinary_game_layer_RTSLayerEvent.RTSLayerEvent;
    alias SensorAction = org_allbinary_game_layer_SensorAction.SensorAction;
    alias SensorActionFactory = org_allbinary_game_layer_SensorActionFactory.SensorActionFactory;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    alias BuildingLayer = org_allbinary_game_layer_building_BuildingLayer.BuildingLayer;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias WaypointEventListenerInterface = org_allbinary_game_layer_waypoint_event_WaypointEventListenerInterface.WaypointEventListenerInterface;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias UnitWaypointStrings = org_allbinary_game_layer_unit_UnitWaypointStrings.UnitWaypointStrings;
    alias UnitLayer = org_allbinary_game_layer_unit_UnitLayer.UnitLayer;
    CommonSeps commonSeps;
    private UnitWaypointStrings unitWaypointStrings;
    private int longWeaponRange = 0;
    private SensorAction sensorAction;
    private TimeDelayHelper completeTimeDelayHelper;
    GeographicMapCellHistory currentGeographicMapCellHistoryP;
    private GeographicMapCellPosition lastPathGeographicMapCellPosition;
    private GeographicMapCellPosition currentPathGeographicMapCellPosition;
    private CollidableDestroyableDamageableLayer FAKE_WAYPOINT_LAYER;
    BasicArrayList targetList;
    private BasicArrayList possibleTargetList;
    UnitLayer associatedAdvancedRTSGameLayer;
    private bool moving = false;
    private bool movingFromStopped = false;
    BasicArrayList waypointPathsListP;
    private int currentTargetDistance;
    CollidableDestroyableDamageableLayer currentTargetLayerInterfaceP;
    private bool trackingWaypoint;
    private TimeDelayHelper repeatedToLong;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UnitWaypointBehavior()
{
    this.commonSeps = CommonSeps.getInstance();
    this.unitWaypointStrings = UnitWaypointStrings.getInstance();
    this.sensorAction = SensorActionFactory.getInstance().ATTACK;
    this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.waypointPathsListP = BasicArrayListUtil.getInstance().getImmutableInstance();
    this.currentTargetDistance = Integer.MAX_VALUE;
    this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance();
    this.repeatedToLong = new TimeDelayHelper(22000);
}
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "isWaypointListEmptyOrOnlyTargets") && __traits(getOverloads, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "isWaypointListEmptyOrOnlyTargets").length > 0) alias isWaypointListEmptyOrOnlyTargets = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase.isWaypointListEmptyOrOnlyTargets;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "needToMove") && __traits(getOverloads, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "needToMove").length > 0) alias needToMove = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase.needToMove;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getMovementLogicAsString") && __traits(getOverloads, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getMovementLogicAsString").length > 0) alias getMovementLogicAsString = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase.getMovementLogicAsString;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "setWaypointPathsList") && __traits(getOverloads, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "setWaypointPathsList").length > 0) alias setWaypointPathsList = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase.setWaypointPathsList;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getWaypointPathsList") && __traits(getOverloads, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getWaypointPathsList").length > 0) alias getWaypointPathsList = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase.getWaypointPathsList;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "isTrackingWaypoint") && __traits(getOverloads, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "isTrackingWaypoint").length > 0) alias isTrackingWaypoint = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase.isTrackingWaypoint;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getCurrentPathGeographicMapCellPosition") && __traits(getOverloads, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getCurrentPathGeographicMapCellPosition").length > 0) alias getCurrentPathGeographicMapCellPosition = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase.getCurrentPathGeographicMapCellPosition;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getCurrentTargetLayerInterface") && __traits(getOverloads, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getCurrentTargetLayerInterface").length > 0) alias getCurrentTargetLayerInterface = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase.getCurrentTargetLayerInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getCurrentGeographicMapCellHistory") && __traits(getOverloads, org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase, "getCurrentGeographicMapCellHistory").length > 0) alias getCurrentGeographicMapCellHistory = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase.getCurrentGeographicMapCellHistory;
    

    this(UnitLayer associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer fakeWaypoint)
    {
        this.jfields_UnitWaypointBehavior();
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        this.completeTimeDelayHelper = new TimeDelayHelper(30000);
        this.targetList = new BasicArrayListD();
        this.possibleTargetList = new BasicArrayListD();
        this.setWaypointPathsList(BasicArrayListUtil.getInstance().getImmutableInstance());
        this.currentGeographicMapCellHistoryP = new GeographicMapCellHistory();
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint;
    }
    

    void initRange(int weaponRange)
    {
        this.longWeaponRange = weaponRange / 2;
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onWaypointEvent(RTSLayerEvent event)
    {
        AdvancedRTSGameLayer advancedRTSGameLayer = jcast!(AdvancedRTSGameLayer)(event.getRtsLayer());
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer);
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer);
        }
    }
    

    void addWaypointFromUser(AdvancedRTSGameLayer advancedRTSGameLayer)
    {
    }
    

    private void addWaypointFromBuilding(AdvancedRTSGameLayer advancedRTSGameLayer)
    {
        if (advancedRTSGameLayer is PrimaryWaypointHelper.getInstance().getWaypointLayer() || advancedRTSGameLayer.getParentLayer() is this.associatedAdvancedRTSGameLayer.getParentLayer()) {
            if (!this.targetList.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed()) {
                    throw jthrowable(new JException("Trying to add a dead: " ~ jstr(advancedRTSGameLayer)));
                }
                this.targetList.add(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetList);
            }
        }
    }
    

    override bool isWaypointListEmptyOrOnlyTargets()
    {
        return false;
    }
    

    bool insertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer)
    {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName());
            if (rtsLayer.isDestroyed()) {
                throw jthrowable(new JException("Trying to add a dead: " ~ jstr(rtsLayer)));
            }
            this.targetList.addAt(index, rtsLayer);
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetList);
            return true;
        }
        return false;
    }
    

    void move()
    {
        if (this.isMoving()) {
            this.setMovingFromStopped(false);
        } else {
            this.setMovingFromStopped(true);
        }
        this.setMoving(false);
    }
    

    void setRandomGeographicMapCellHistory(BasicArrayList pathsList)
    {
        int size = pathsList.size();
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList);
        if (size > 0) {
            BasicArrayList geographicMapCellPositionBasicArrayList = jcast!(BasicArrayList)(BasicArrayListUtil.getInstance().getRandom(pathsList));
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
    }
    

    void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList)
    {
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN);
        }
        this.currentGeographicMapCellHistoryP.init_();
        this.associatedAdvancedRTSGameLayer.init_(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint(true);
        this.getCompleteTimeDelayHelper().setStartTimeTNT();
    }
    

    bool canInsertWaypoint(int index, CollidableDestroyableDamageableLayer rtsLayer)
    {
        if (this.targetList.size() > 4) {
        } else if (this.targetList.contains(rtsLayer)) {
        } else {
            return true;
        }
        return false;
    }
    

    void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
    {
    }
    

    void moveAwayFromBuilding(BuildingLayer buildingLayer)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
        BasicArrayList list = buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER)) {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface(jcast!(CollidableDestroyableDamageableLayer)(this.FAKE_WAYPOINT_LAYER));
                BasicArrayList pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList);
            }
        }
    }
    

    override bool needToMove()
    {
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove(this.associatedAdvancedRTSGameLayer, this);
        if (this.isTrackingWaypoint() || this.sensorAction is SensorActionFactory.getInstance().EVADE || (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance() && this.getCurrentTargetDistance() >= this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight())) {
            this.repeatedToLong.setStartTimeTNT();
            return true;
        }
        if (this.repeatedToLong.isTimeTNT()) {
            string message = "Repeating too long: " ~ this.getMovementLogicAsString();
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
    }
    

    override string getMovementLogicAsString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("isTrackingWaypoint: ");
        stringBuffer.appendboolean(this.isTrackingWaypoint());
        stringBuffer.append(" sensorAction: ");
        stringBuffer.append(this.sensorAction.name);
        stringBuffer.append(" getCurrentTargetLayerInterface: ");
        stringBuffer.append(StringUtil.getInstance().toString(this.currentTargetLayerInterfaceP));
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(" Target Range: ");
            stringBuffer.appendint(this.getCurrentTargetDistance());
            stringBuffer.append(" >= ");
            stringBuffer.appendint(this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight());
        }
        return jstr(stringBuffer);
    }
    

    bool isMovingFromStopped()
    {
        return this.movingFromStopped;
    }
    

    void setMovingFromStopped(bool movingFromStopped)
    {
        this.movingFromStopped = movingFromStopped;
    }
    

    override void setWaypointPathsList(BasicArrayList waypointPathsList)
    {
        this.waypointPathsListP = waypointPathsList;
    }
    

    override BasicArrayList getWaypointPathsList()
    {
        return this.waypointPathsListP;
    }
    

    bool isMoving()
    {
        return this.moving;
    }
    

    void setMoving(bool moving)
    {
        this.moving = moving;
    }
    

    override bool isTrackingWaypoint()
    {
        return this.trackingWaypoint;
    }
    

    BasicArrayList getPossibleTargetList()
    {
        return this.possibleTargetList;
    }
    

    void setLastPathGeographicMapCellPosition(GeographicMapCellPosition lastPathGeographicMapCellPosition)
    {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition getLastPathGeographicMapCellPosition()
    {
        return this.lastPathGeographicMapCellPosition;
    }
    

    void setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition currentPathGeographicMapCellPosition)
    {
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
    }
    

    override GeographicMapCellPosition getCurrentPathGeographicMapCellPosition()
    {
        return this.currentPathGeographicMapCellPosition;
    }
    

    void setSensorAction(SensorAction sensorAction)
    {
        this.sensorAction = sensorAction;
    }
    

    SensorAction getSensorAction()
    {
        return this.sensorAction;
    }
    

    void setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer currentTargetLayerInterface)
    {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
    }
    

    override CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface()
    {
        return this.currentTargetLayerInterfaceP;
    }
    

    void setCurrentTargetDistance(int currentTargetDistance)
    {
        this.currentTargetDistance = currentTargetDistance;
    }
    

    int getCurrentTargetDistance()
    {
        return this.currentTargetDistance;
    }
    

    TimeDelayHelper getCompleteTimeDelayHelper()
    {
        return this.completeTimeDelayHelper;
    }
    

    override GeographicMapCellHistory getCurrentGeographicMapCellHistory()
    {
        return this.currentGeographicMapCellHistoryP;
    }
    

    void setTrackingWaypoint(bool trackingWaypoint)
    {
        this.trackingWaypoint = trackingWaypoint;
    }
}

