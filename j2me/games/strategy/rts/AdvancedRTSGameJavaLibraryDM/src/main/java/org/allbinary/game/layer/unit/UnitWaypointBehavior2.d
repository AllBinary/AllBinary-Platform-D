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
module org_allbinary_game_layer_unit_UnitWaypointBehavior2;

import jall;
static import org_allbinary_J2MEUtil;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_layer_SteeringVisitor;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_MultipassWaypointPathRunnable;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_WaypointPathRunnable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_WaypointPathRunnableBase;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_waypoint_WaypointBase;
static import org_allbinary_game_tracking_TrackingEventHandler;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_math_LayerDistanceUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_thread_PathFindingThreadPool;
static import org_allbinary_thread_ThreadPool;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_game_layer_unit_UnitWaypointBehavior;
static import org_allbinary_game_layer_unit_UnitWaypointStrings;
static import org_allbinary_game_layer_unit_UnitLayer;

class UnitWaypointBehavior2 : org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior
{
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias SteeringVisitor = org_allbinary_game_layer_SteeringVisitor.SteeringVisitor;
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias MultipassWaypointPathRunnable = org_allbinary_game_layer_MultipassWaypointPathRunnable.MultipassWaypointPathRunnable;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias WaypointPathRunnable = org_allbinary_game_layer_WaypointPathRunnable.WaypointPathRunnable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias WaypointPathRunnableBase = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias WaypointBase = org_allbinary_game_layer_waypoint_WaypointBase.WaypointBase;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias LayerDistanceUtil = org_allbinary_math_LayerDistanceUtil.LayerDistanceUtil;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias PathFindingThreadPool = org_allbinary_thread_PathFindingThreadPool.PathFindingThreadPool;
    alias ThreadPool = org_allbinary_thread_ThreadPool.ThreadPool;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias UnitWaypointBehavior = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior;
    alias UnitWaypointStrings = org_allbinary_game_layer_unit_UnitWaypointStrings.UnitWaypointStrings;
    alias UnitLayer = org_allbinary_game_layer_unit_UnitLayer.UnitLayer;
    LogUtil logUtil;
    private UnitWaypointStrings unitWaypointStrings;
    private BasicColorFactory basicColorFactory;
    private LayerDistanceUtil layerDistanceUtil;
    private ThreadPool pathFindingThreadPool;
    private TimeDelayHelper progressTimeDelayHelper;
    private BasicArrayList wanderPathsList;
    private WaypointPathRunnableBase waypointPathRunnable;
    private int sensorRange = 0;
    private int closeRange = 0;
    private GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition;
    private GeographicMapCellPosition afterNextUnvisitedPathGeographicMapCellPosition;
    private bool waitingOnTargetPath;
    private bool waitingOnWaypointPath;
    private CollidableDestroyableDamageableLayer targetWithoutCachedPathLayerInterface;
    private UnitWaypointBehavior2.BuildingSteeringVisitor buildingSteeringVisitor;
    private static __gshared BasicArrayList jcell_runningWaypointPathList;
    private static ref BasicArrayList runningWaypointPathList() { jclinit(); return jcell_runningWaypointPathList; }
    enum string TARGET_DISTANCE = "Target Distance";
    enum string TARGET_LAYER = "Target Layer";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_runningWaypointPathList = new BasicArrayListD();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UnitWaypointBehavior2()
{
    this.logUtil = LogUtil.getInstance();
    this.unitWaypointStrings = UnitWaypointStrings.getInstance();
    this.basicColorFactory = BasicColorFactory.getInstance();
    this.layerDistanceUtil = LayerDistanceUtil.getInstance();
    this.pathFindingThreadPool = PathFindingThreadPool.getInstance();
    this.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
    this.buildingSteeringVisitor = new UnitWaypointBehavior2.BuildingSteeringVisitor();
}
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "initRange") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "initRange").length > 0) alias initRange = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.initRange;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "getNextUnvisitedPathGeographicMapCellPosition") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "getNextUnvisitedPathGeographicMapCellPosition").length > 0) alias getNextUnvisitedPathGeographicMapCellPosition = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.getNextUnvisitedPathGeographicMapCellPosition;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "isRunning") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "isRunning").length > 0) alias isRunning = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.isRunning;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "processTick") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "processTick").length > 0) alias processTick = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.processTick;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "setGeographicMapCellHistoryPath") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "setGeographicMapCellHistoryPath").length > 0) alias setGeographicMapCellHistoryPath = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.setGeographicMapCellHistoryPath;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "clearTarget") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "clearTarget").length > 0) alias clearTarget = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.clearTarget;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "isWaypointListEmptyOrOnlyTargets") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "isWaypointListEmptyOrOnlyTargets").length > 0) alias isWaypointListEmptyOrOnlyTargets = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.isWaypointListEmptyOrOnlyTargets;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "isInSensorRange") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "isInSensorRange").length > 0) alias isInSensorRange = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.isInSensorRange;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "getCurrentTargetingStateString") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "getCurrentTargetingStateString").length > 0) alias getCurrentTargetingStateString = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.getCurrentTargetingStateString;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "addWaypointFromUser") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "addWaypointFromUser").length > 0) alias addWaypointFromUser = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.addWaypointFromUser;
    static if (__traits(hasMember, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "addBuildingChase") && __traits(getOverloads, org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior, "addBuildingChase").length > 0) alias addBuildingChase = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior.addBuildingChase;
    

    this(UnitLayer ownerAdvancedRTSGameLayer, AdvancedRTSGameLayer fakeWaypoint)
    {
        super(ownerAdvancedRTSGameLayer, fakeWaypoint);
        this.jfields_UnitWaypointBehavior2();
        this.progressTimeDelayHelper = new TimeDelayHelper(5000);
        this.wanderPathsList = new BasicArrayListD();
        Features features = Features.getInstance();
        this.waypointPathRunnable = (J2MEUtil.isHTML() ? new MultipassWaypointPathRunnable() : new WaypointPathRunnable());
    }
    

    override void initRange(int weaponRange)
    {
        super.initRange(weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = weaponRange * 4;
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
    }
    

    override GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition()
    {
        return this.nextUnvisitedPathGeographicMapCellPosition;
    }
    

    override bool isRunning()
    {
        if (this.waypointPathRunnable.isRunning()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    override void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.waypointPathRunnable.isRunning()) {
            if (this.waypointPathsListP !is UnitWaypointBehavior2.runningWaypointPathList) {
                this.waypointPathRunnable.setRunning(false);
                if (this.waitingOnTargetPath) {
                    this.setTargetPath();
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath(jcast!(AdvancedRTSGameLayer)(this.waypointPathRunnable.getTargetLayer()));
                } else {
                    throw jthrowable(new JException("Should not happen"));
                }
            } else {
                return;
            }
        }
        this.processTargetList();
        if (!this.waypointPathRunnable.isRunning()) {
            this.processWaypoint();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.processTargeting();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning()) {
            this.teleportIfNoProgress();
        } else {
            return;
        }
    }
    

    private void onEnemyMovement(AdvancedRTSGameLayer layerInterface)
    {
        int anotherTargetDistance = this.layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface);
        if (layerInterface is this.currentTargetLayerInterfaceP) {
            this.setCurrentTargetDistance(anotherTargetDistance);
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
    }
    

    private void processPossibleTarget(AdvancedRTSGameLayer layerInterface, int anotherTargetDistance)
    {
        bool isShorterThanCurrentTargetDistance = this.getCurrentTargetDistance() > anotherTargetDistance;
        bool isCurrentTargetDestroyed = this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance() && this.currentTargetLayerInterfaceP.isDestroyed();
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget(layerInterface, anotherTargetDistance);
        } else if (this.isCloseRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget(layerInterface, anotherTargetDistance);
        }
    }
    

    private void teleportIfNoProgress()
    {
        if (this.isTrackingWaypoint() || this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed()) {
            if (this.progressTimeDelayHelper.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPosition);
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                GeographicMapCellPosition geographicMapCellPosition = jcast!(GeographicMapCellPosition)(this.currentGeographicMapCellHistoryP.getTracked().get(this.currentGeographicMapCellHistoryP.getSize() - 1));
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
    }
    

    private void setTarget(AdvancedRTSGameLayer layerInterface, int anotherTargetDistance)
    {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.TARGET, BasicColorFactory.getInstance().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface(layerInterface);
        this.setTrackingWaypoint(false);
        this.targetList.clear();
        if (!this.isCloseRange(layerInterface, anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            PathFindingLayerInterface pathFindingLayerInterface = (jcast!(PathFindingLayerInterface)(this.currentTargetLayerInterfaceP));
            WaypointBase waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint();
            BasicArrayList list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            this.setWaypointPathsList(list);
            if (this.waypointPathsListP is null) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath();
            }
        }
    }
    

    private void setTargetPath()
    {
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget();
                return;
            }
            if (this.currentTargetLayerInterfaceP is this.waypointPathRunnable.getTargetLayer()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
    }
    

    override void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList)
    {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        this.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    }
    

    private void processWaypoint()
    {
        int size = this.targetList.size();
        if (size > 0) {
            AdvancedRTSGameLayer targetLayer = jcast!(AdvancedRTSGameLayer)(this.targetList.get(0));
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, this.basicColorFactory.YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings.WAYPOINT_DESTROYED);
            } else {
                GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance()) {
                        AdvancedRTSGameLayer oldWaypointLayer = jcast!(AdvancedRTSGameLayer)(this.currentTargetLayerInterfaceP);
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALL_VISITED_SHORT, this.basicColorFactory.GREEN);
                        this.removeWaypoint(jcast!(AdvancedRTSGameLayer)(this.currentTargetLayerInterfaceP), this.unitWaypointStrings.ALL_VISITED);
                    }
                } else if (this.currentTargetLayerInterfaceP is null || this.waypointOverridesAttacking) {
                    BasicArrayList list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition);
                    this.setWaypointPathsList(list);
                    if (this.waypointPathsListP is null) {
                        this.waitingOnWaypointPath = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING, this.basicColorFactory.GREEN);
                        this.runWaypointPathTask(targetLayer);
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
    }
    

    private void wander()
    {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WANDERING, this.basicColorFactory.RED);
            this.wanderPathsList.clear();
            this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList());
            this.setRandomGeographicMapCellHistory(this.wanderPathsList);
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition());
        this.updateCurrentPathGeographicMapCellPosition();
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings.NEXT_PATH_NODE);
    }
    

    private bool visitIfAtMidPoint(GeographicMapCellPosition geographicMapCellPosition)
    {
        UnitLayer unitLayer = this.associatedAdvancedRTSGameLayer;
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION && this.nextUnvisitedPathGeographicMapCellPosition is geographicMapCellPosition) {
            GPoint point = geographicMapCellPosition.getMidPoint();
            GPoint afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint();
            bool beyondMidPoint = true;
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn()) {
            } else if (point.getX() < afterNextPoint.getX()) {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() < point.getX()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() > point.getX()) {
                    beyondMidPoint = false;
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow()) {
            } else if (point.getY() < afterNextPoint.getY()) {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() < point.getY()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() > point.getY()) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition);
            }
        }
        return false;
    }
    

    private void processTargetList()
    {
        this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
        for (int index = this.getPossibleTargetList().size() - 1; index >= 0; index--) {
            AdvancedRTSGameLayer layerInterface = jcast!(AdvancedRTSGameLayer)(this.getPossibleTargetList().get(index));
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface);
            } else {
                this.onEnemyMovement(layerInterface);
            }
        }
        if (this.targetWithoutCachedPathLayerInterface !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.waitingOnTargetPath = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING_ABOUT_TARGET, this.basicColorFactory.GREEN);
            this.runWaypointPathTask(jcast!(AdvancedRTSGameLayer)(this.currentTargetLayerInterfaceP));
        }
        this.getPossibleTargetList().clear();
    }
    

    private void processTargeting()
    {
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance() && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint())) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget();
                return;
            }
            int dx = 0;
            int dy = 0;
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition();
                GPoint point = this.nextUnvisitedPathGeographicMapCellPosition.getMidPoint();
                dx = this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth() - point.getX();
                dy = this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight() - point.getY();
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = (this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth());
                dy = (this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight());
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        } else {
            if (this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed()) {
                this.wander();
            } else {
                if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
                    this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.STOP, this.basicColorFactory.YELLOW);
                }
                this.associatedAdvancedRTSGameLayer.allStop();
            }
        }
    }
    

    private void updateCurrentPathGeographicMapCellPosition()
    {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getFirstUnvisited();
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPosition);
        if (this.getCurrentPathGeographicMapCellPosition() !is this.nextUnvisitedPathGeographicMapCellPosition) {
            this.progressTimeDelayHelper.setStartTimeTNT();
        }
    }
    

    private void setWaypointPath(AdvancedRTSGameLayer waypointLayer)
    {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface(waypointLayer);
            int MAX = Integer.MAX_VALUE;
            this.setCurrentTargetDistance(MAX);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALREADY_THERE_SHORT, this.basicColorFactory.YELLOW);
            this.removeWaypoint(waypointLayer, this.unitWaypointStrings.ALREADY_THERE);
        }
    }
    

    private void runWaypointPathTask(AdvancedRTSGameLayer waypointLayer)
    {
        this.setWaypointPathsList(UnitWaypointBehavior2.runningWaypointPathList);
        if (this.waypointPathRunnable.isRunning()) {
            throw jthrowable(new JException("Should never be running here"));
        }
        this.waypointPathRunnable.setRunning(true);
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool.runTask(this.waypointPathRunnable);
    }
    

    private void removeWaypoint(RTSLayer waypointLayer, string reason)
    {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetList.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetList);
        if (this.currentTargetLayerInterfaceP is waypointLayer) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
    }
    

    override void clearTarget()
    {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance());
        this.setTrackingWaypoint(false);
        int MAX = Integer.MAX_VALUE;
        this.setCurrentTargetDistance(MAX);
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
    }
    

    override bool isWaypointListEmptyOrOnlyTargets()
    {
        BasicArrayList list = this.targetList;
        if (list.size() == 0) {
            return true;
        }
        for (int index = list.size() - 1; index >= 0; index--) {
            AdvancedRTSGameLayer layerInterface = jcast!(AdvancedRTSGameLayer)(list.get(index));
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false;
            }
        }
        return true;
    }
    

    private bool isCloseRange(AdvancedRTSGameLayer layerInterface, int targetDistance)
    {
        return targetDistance < this.closeRange + layerInterface.getHalfHeight();
    }
    

    override bool isInSensorRange(CollidableDestroyableDamageableLayer layerInterface, int targetDistance)
    {
        return targetDistance < this.sensorRange + layerInterface.getHalfHeight();
    }
    

    override string getCurrentTargetingStateString()
    {
        StringMaker stringBuffer = new StringMaker();
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer.getNullInstance()) {
            stringBuffer.append(UnitWaypointBehavior2.TARGET_LAYER);
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append(" with ");
            stringBuffer.append(UnitWaypointBehavior2.TARGET_DISTANCE);
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.appendint(this.getCurrentTargetDistance());
        }
        return jstr(stringBuffer);
    }
    

    override void addWaypointFromUser(AdvancedRTSGameLayer advancedRTSGameLayer)
    {
        if (advancedRTSGameLayer.isDestroyed()) {
            throw jthrowable(new JException("Trying to add a dead: " ~ jstr(advancedRTSGameLayer)));
        }
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetList.clear();
        this.targetList.add(advancedRTSGameLayer);
        this.clearTarget();
    }
    

    override void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
    {
        if (!this.buildingSteeringVisitor.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor.getList().add(allbinaryLayer);
            this.buildingSteeringVisitor.getPositionList().add(cellPosition);
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor);
        }
    }
    

    private bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
    {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
    }

    class BuildingSteeringVisitor : org_allbinary_game_layer_SteeringVisitor.SteeringVisitor
    {
        private BasicArrayList positionList;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_BuildingSteeringVisitor()
    {
        this.positionList = new BasicArrayListD();
    }

    this()
    {
        this.jfields_BuildingSteeringVisitor();
    }
        static if (__traits(hasMember, org_allbinary_game_layer_SteeringVisitor.SteeringVisitor, "visit") && __traits(getOverloads, org_allbinary_game_layer_SteeringVisitor.SteeringVisitor, "visit").length > 0) alias visit = org_allbinary_game_layer_SteeringVisitor.SteeringVisitor.visit;
        

        override JObject visit(JObject anyType)
        {
            LogUtil logUtil = LogUtil.getInstance();
            try {
                if (this.getList().size() > 0) {
                    AllBinaryLayer allbinaryLayer = jcast!(AllBinaryLayer)(this.getList().get(0));
                    GeographicMapCellPosition cellPosition = jcast!(GeographicMapCellPosition)(this.getPositionList().get(0));
                    bool clear = this.outer.buildingChase(allbinaryLayer, cellPosition);
                    if (clear) {
                        this.getList().clear();
                        this.positionList.clear();
                        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
                    }
                    return jboxAny(BooleanFactory.getInstance().FALSE);
                }
                return jboxAny(NullUtil.getInstance().NULL_OBJECT);
            } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return jboxAny(NullUtil.getInstance().NULL_OBJECT);
            }
            return null;
        }
        

        BasicArrayList getPositionList()
        {
            return this.positionList;
        }
    }
}

