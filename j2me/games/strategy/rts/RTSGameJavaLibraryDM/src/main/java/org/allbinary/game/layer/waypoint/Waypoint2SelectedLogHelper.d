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
module org_allbinary_game_layer_waypoint_Waypoint2SelectedLogHelper;

import jall;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_WaypointBehaviorBase;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_waypoint_Waypoint2LogHelper;

class Waypoint2SelectedLogHelper : org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper
{
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias Waypoint2LogHelper = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper;
    LogUtil logUtil;
    private CommonSeps commonSeps;
    private PositionStrings positionStrings;
    private StringUtil stringUtil;
    private string ENEMY_POSSIBLE_TARGET = " Enemy Possible Target: ";
    private string CLOSE_RANGE = "closeRange: ";
    private string SENSOR_RANGE = " sensorRange: ";
    private string ONLY_TARGETS = " Only Targets: ";
    private string SHORTER_THAN_CURRENT_TARGET_DISTANCE = " isShorterThanCurrentTargetDistance: ";
    private string CURRENT_TARGET_DESTROYED = " isCurrentTargetDestroyed: ";
    private string CURRENT_TARGET_NOT_AVAILABLE = " isCurrentTargetNotAvailable: ";
    private string PROCESS_POSSIBLE_TARGET = "selected: processPossibleTarget1";
    private static __gshared Waypoint2SelectedLogHelper jcell_instanceC;
    private static ref Waypoint2SelectedLogHelper instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new Waypoint2SelectedLogHelper();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Waypoint2SelectedLogHelper()
{
    this.logUtil = LogUtil.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.positionStrings = PositionStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
}

this()
{
    this.jfields_Waypoint2SelectedLogHelper();
}
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "initRange") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "initRange").length > 0) alias initRange = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.initRange;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processPossibleTarget") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processPossibleTarget").length > 0) alias processPossibleTarget = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.processPossibleTarget;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processSetTarget") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processSetTarget").length > 0) alias processSetTarget = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.processSetTarget;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processPossibleTargetCloser") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processPossibleTargetCloser").length > 0) alias processPossibleTargetCloser = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.processPossibleTargetCloser;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "setTarget") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "setTarget").length > 0) alias setTarget = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.setTarget;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "setTargetPath") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "setTargetPath").length > 0) alias setTargetPath = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.setTargetPath;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "setTargetPathIgnoreNewPath") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "setTargetPathIgnoreNewPath").length > 0) alias setTargetPathIgnoreNewPath = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.setTargetPathIgnoreNewPath;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processWaypoint") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processWaypoint").length > 0) alias processWaypoint = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.processWaypoint;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processWaypointTracked") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processWaypointTracked").length > 0) alias processWaypointTracked = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.processWaypointTracked;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processWaypointTrackedVisit") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processWaypointTrackedVisit").length > 0) alias processWaypointTrackedVisit = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.processWaypointTrackedVisit;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processWaypointTrackedWithoutProgress") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processWaypointTrackedWithoutProgress").length > 0) alias processWaypointTrackedWithoutProgress = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.processWaypointTrackedWithoutProgress;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "wander") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "wander").length > 0) alias wander = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.wander;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "targetDestroyed") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "targetDestroyed").length > 0) alias targetDestroyed = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.targetDestroyed;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processTargeting") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processTargeting").length > 0) alias processTargeting = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.processTargeting;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processTargetingNonWayPoint") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "processTargetingNonWayPoint").length > 0) alias processTargetingNonWayPoint = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.processTargetingNonWayPoint;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "removeWaypoint") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "removeWaypoint").length > 0) alias removeWaypoint = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.removeWaypoint;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "removeWaypointList") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "removeWaypointList").length > 0) alias removeWaypointList = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.removeWaypointList;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "removeWaypointClear") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "removeWaypointClear").length > 0) alias removeWaypointClear = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.removeWaypointClear;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "clearTarget") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "clearTarget").length > 0) alias clearTarget = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.clearTarget;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "addWaypointFromUser") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "addWaypointFromUser").length > 0) alias addWaypointFromUser = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.addWaypointFromUser;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "targetMovedSoRetarget") && __traits(getOverloads, org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper, "targetMovedSoRetarget").length > 0) alias targetMovedSoRetarget = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper.targetMovedSoRetarget;
    

    static Waypoint2LogHelper getInstance()
    {
        return Waypoint2SelectedLogHelper.instanceC;
    }
    

    override void initRange(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int closeRange, int sensorRange)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.CLOSE_RANGE);
        stringBuffer.appendint(closeRange);
        stringBuffer.append(this.SENSOR_RANGE);
        stringBuffer.appendint(sensorRange);
        this.logUtil.putF(jstr(stringBuffer), this, "selected: initRange");
    }
    

    override void processPossibleTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface layerInterface, int anotherTargetDistance, bool isShorterThanCurrentTargetDistance, bool isCurrentTargetDestroyed)
    {
        if (waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets() && waypointBehaviorBase.isInSensorRange(jcast!(CollidableDestroyableDamageableLayer)(layerInterface), anotherTargetDistance)) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
            stringBuffer.append(this.ONLY_TARGETS);
            stringBuffer.appendboolean(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets());
            stringBuffer.append(this.SHORTER_THAN_CURRENT_TARGET_DISTANCE);
            stringBuffer.appendboolean(isShorterThanCurrentTargetDistance);
            stringBuffer.append(this.CURRENT_TARGET_DESTROYED);
            stringBuffer.appendboolean(isCurrentTargetDestroyed);
            stringBuffer.append(this.CURRENT_TARGET_NOT_AVAILABLE);
            stringBuffer.appendboolean((waypointBehaviorBase.getCurrentTargetLayerInterface() is null));
            this.logUtil.putF(jstr(stringBuffer), this, this.PROCESS_POSSIBLE_TARGET);
        }
    }
    

    override void processSetTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface layerInterface, int anotherTargetDistance)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" anotherTargetDistance: ");
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(jstr(stringBuffer), this, "selected: processPossibleTarget2");
    }
    

    override void processPossibleTargetCloser(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface layerInterface, int anotherTargetDistance)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" anotherTargetDistance: ");
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(jstr(stringBuffer), this, "selected: processPossibleTarget3");
    }
    

    override void setTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface layerInterface, int anotherTargetDistance)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointBehaviorBase.getName());
        stringBuffer.append(" targeting: ");
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" at: ");
        stringBuffer.appendint(anotherTargetDistance);
        stringBuffer.append(" instead of: ");
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        this.logUtil.putF(jstr(stringBuffer), this, "selected: setTarget");
    }
    

    override void setTargetPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF("Target Destroyed", this, "selected: setTargetPath");
    }
    

    override void setTargetPathIgnoreNewPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Set Path To Target: ");
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetLayerInterface().getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        this.logUtil.putF(jstr(stringBuffer), this, "selected: setTargetPath");
    }
    

    override void processWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface targetLayer, int size)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Size: ");
        stringBuffer.appendint(size);
        stringBuffer.append(" Waypoint: ");
        stringBuffer.append(targetLayer.getName());
        stringBuffer.append(" Target: ");
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        stringBuffer.append(" isTrackingWaypoint: ");
        stringBuffer.appendboolean(waypointBehaviorBase.isTrackingWaypoint());
        stringBuffer.append(" WaypointOverridesAttacking: ");
        stringBuffer.appendboolean(waypointBehaviorBase.isWaypointOverridesAttacking());
        this.logUtil.putF(jstr(stringBuffer), this, "selected: processWaypoint");
    }
    

    override void processWaypointTracked(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" currentPathGeographicMapCellPosition: ");
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getCurrentPathGeographicMapCellPosition()));
        stringBuffer.append(" nextUnvisitedPathGeographicMapCellPosition: ");
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()));
        stringBuffer.append(" Tracked: ");
        stringBuffer.append(this.stringUtil.toString(waypointBehaviorBase.getCurrentGeographicMapCellHistory().getTracked()));
        this.logUtil.putF(jstr(stringBuffer), this, "selected: processWaypoint");
    }
    

    override void processWaypointTrackedVisit(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition geographicMapCellPosition)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Visited: ");
        stringBuffer.append(this.stringUtil.toString(geographicMapCellPosition));
        this.logUtil.putF(jstr(stringBuffer), this, "selected: processWaypoint");
    }
    

    override void processWaypointTrackedWithoutProgress(PathFindingLayerInterface associatedAdvancedRTSGameLayer, string reason)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(reason)), this, "turnTo");
    }
    

    override void wander(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(associatedAdvancedRTSGameLayer.getName(), this, "wander");
    }
    

    override void targetDestroyed(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Target Destroyed")), this, "selected: processTargeting");
    }
    

    override void processTargeting(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(jstr(stringBuffer), this, "selected: processTargeting");
    }
    

    override void processTargetingNonWayPoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Targeting Non Waypoint ");
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(jstr(stringBuffer), this, "selected: processTargeting");
    }
    

    override void removeWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface waypointLayer, string reason)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(unitWaypointBehavior2.getName());
        stringBuffer.append(" remove: ");
        stringBuffer.append(waypointLayer.getName());
        stringBuffer.append(" because: ");
        stringBuffer.append(reason);
        this.logUtil.putF(jstr(stringBuffer), this, "selected: removeWaypoint");
    }
    

    override void removeWaypointList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, BasicArrayList list)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(unitWaypointBehavior2.getName());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.append(this.stringUtil.toString(list));
        this.logUtil.putF(jstr(stringBuffer), this, "selected: removeWaypoint");
    }
    

    override void removeWaypointClear(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Clearing removed waypoint")), this, "selected: removeWaypoint");
    }
    

    override void clearTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Cleared Target")), this, "selected: clearTarget");
    }
    

    override void addWaypointFromUser(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Adding Waypoint to Selected: ");
        stringBuffer.append(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() !is null) {
            stringBuffer.append(" With Parent: ");
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(jstr(stringBuffer), this, "selected: onWaypointEvent");
    }
    

    override void targetMovedSoRetarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" - target moved so retargeting")), this, "turnTo");
    }
}

