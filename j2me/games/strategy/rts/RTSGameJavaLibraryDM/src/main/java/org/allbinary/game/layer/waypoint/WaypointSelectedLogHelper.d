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
module org_allbinary_game_layer_waypoint_WaypointSelectedLogHelper;

import jall;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_WaypointBehaviorBase;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_waypoint_WaypointLogHelper;

class WaypointSelectedLogHelper : org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper
{
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias WaypointLogHelper = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper;
    LogUtil logUtil;
    private CommonSeps commonSeps;
    private StringUtil stringUtil;
    private static __gshared WaypointSelectedLogHelper jcell_instanceC;
    private static ref WaypointSelectedLogHelper instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new WaypointSelectedLogHelper();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WaypointSelectedLogHelper()
{
    this.logUtil = LogUtil.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.stringUtil = StringUtil.getInstance();
}

this()
{
    this.jfields_WaypointSelectedLogHelper();
}
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "onWaypointEvent") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "onWaypointEvent").length > 0) alias onWaypointEvent = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.onWaypointEvent;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "addWaypointFromBuilding") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "addWaypointFromBuilding").length > 0) alias addWaypointFromBuilding = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.addWaypointFromBuilding;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "addWaypointFromBuildingList") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "addWaypointFromBuildingList").length > 0) alias addWaypointFromBuildingList = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.addWaypointFromBuildingList;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "insertWaypoint") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "insertWaypoint").length > 0) alias insertWaypoint = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.insertWaypoint;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "insertWaypointList") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "insertWaypointList").length > 0) alias insertWaypointList = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.insertWaypointList;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "setRandomGeographicMapCellHistoryList") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "setRandomGeographicMapCellHistoryList").length > 0) alias setRandomGeographicMapCellHistoryList = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.setRandomGeographicMapCellHistoryList;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "moveAwayFromBuilding") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "moveAwayFromBuilding").length > 0) alias moveAwayFromBuilding = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.moveAwayFromBuilding;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "needToMove") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "needToMove").length > 0) alias needToMove = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.needToMove;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "setRandomGeographicMapCellHistory") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "setRandomGeographicMapCellHistory").length > 0) alias setRandomGeographicMapCellHistory = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.setRandomGeographicMapCellHistory;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "setCurrentPathGeographicMapCellPosition") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "setCurrentPathGeographicMapCellPosition").length > 0) alias setCurrentPathGeographicMapCellPosition = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.setCurrentPathGeographicMapCellPosition;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "setNextUnvisitedPathGeographicMapCellPosition") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper, "setNextUnvisitedPathGeographicMapCellPosition").length > 0) alias setNextUnvisitedPathGeographicMapCellPosition = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper.setNextUnvisitedPathGeographicMapCellPosition;
    

    static WaypointSelectedLogHelper getInstance()
    {
        return WaypointSelectedLogHelper.instanceC;
    }
    

    override void onWaypointEvent(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" onWaypointEvent: ");
        stringBuffer.append(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() !is null) {
            stringBuffer.append(" With Parent: ");
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(jstr(stringBuffer), this, "onWaypointEvent");
    }
    

    override void addWaypointFromBuilding(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Adding Waypoint: ");
        stringBuffer.append(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() !is null) {
            stringBuffer.append(" With Parent: ");
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(jstr(stringBuffer), this, "selected: onWaypointEvent");
    }
    

    override void addWaypointFromBuildingList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer, BasicArrayList list)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.append(this.stringUtil.toString(list));
        this.logUtil.putF(jstr(stringBuffer), this, "selected: onWaypointEvent");
    }
    

    override void insertWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer rtsLayer, string waypointName)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(" Insert: ");
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(" for Waypoint: ");
        this.logUtil.putF(jstr(stringBuffer), this, "selected: insertWaypoint");
    }
    

    override void insertWaypointList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer rtsLayer, string waypointName, BasicArrayList list)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(" Insert: ");
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.append(this.stringUtil.toString(list));
        this.logUtil.putF(jstr(stringBuffer), this, "selected: insertWaypoint");
    }
    

    override void setRandomGeographicMapCellHistoryList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
    {
        int size = pathsList.size();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(CommonLabels.getInstance().START);
        stringBuffer.appendint(size);
        stringBuffer.append(" -> ");
        stringBuffer.append(this.stringUtil.toString(pathsList));
        this.logUtil.putF(jstr(stringBuffer), this, "selected: setRandomGeographicMapCellHistory");
    }
    

    override void moveAwayFromBuilding(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Trying to move away from building")), this, "selected: moveAwayFromBuilding");
    }
    

    override void needToMove(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(unitWaypointBehavior.getMovementLogicAsString())), this, "needToMove");
    }
    

    override void setRandomGeographicMapCellHistory(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" pathsList is null")), this, "setRandomGeographicMapCellHistory");
    }
    

    override void setCurrentPathGeographicMapCellPosition(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition existingCurrentPathGeographicMapCellPosition, GeographicMapCellPosition currentPathGeographicMapCellPosition)
    {
        if (existingCurrentPathGeographicMapCellPosition is null) {
            this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" currentPathGeographicMapCellPosition: ").append(this.stringUtil.toString(currentPathGeographicMapCellPosition))), this, "setCurrentPathGeographicMapCellPosition");
        }
    }
    

    override void setNextUnvisitedPathGeographicMapCellPosition(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition existingNextUnvisitedPathGeographicMapCellPosition, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition)
    {
        if (existingNextUnvisitedPathGeographicMapCellPosition !is nextUnvisitedPathGeographicMapCellPosition) {
            this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" nextUnvisitedPathGeographicMapCellPosition: ").append(this.stringUtil.toString(nextUnvisitedPathGeographicMapCellPosition))), this, "setNextUnvisitedPathGeographicMapCellPosition");
        }
    }
}

