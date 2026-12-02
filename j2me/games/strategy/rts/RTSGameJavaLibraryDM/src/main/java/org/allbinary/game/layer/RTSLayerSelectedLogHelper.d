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
module org_allbinary_game_layer_RTSLayerSelectedLogHelper;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_math_NamedAngle;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_RTSLayerLogHelper;
static import org_allbinary_game_layer_PathFindingLayerInterface;

class RTSLayerSelectedLogHelper : org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias NamedAngle = org_allbinary_math_NamedAngle.NamedAngle;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias RTSLayerLogHelper = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    LogUtil logUtil;
    private CommonSeps commonSeps;
    private PositionStrings positionStrings;
    private string TRACKTO_TURNTO = "trackTo:turnTo";
    private static __gshared RTSLayerSelectedLogHelper jcell_instanceC;
    private static ref RTSLayerSelectedLogHelper instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new RTSLayerSelectedLogHelper();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSLayerSelectedLogHelper()
{
    this.logUtil = LogUtil.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.positionStrings = PositionStrings.getInstance();
}

this()
{
    this.jfields_RTSLayerSelectedLogHelper();
}
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "setClosestGeographicMapCellHistory") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "setClosestGeographicMapCellHistory").length > 0) alias setClosestGeographicMapCellHistory = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.setClosestGeographicMapCellHistory;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "trackTo") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "trackTo").length > 0) alias trackTo = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.trackTo;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "turnTo") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "turnTo").length > 0) alias turnTo = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.turnTo;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "doneMoving") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "doneMoving").length > 0) alias doneMoving = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.doneMoving;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "closeEnough") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "closeEnough").length > 0) alias closeEnough = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.closeEnough;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "movingLeft") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "movingLeft").length > 0) alias movingLeft = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.movingLeft;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "movingRight") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "movingRight").length > 0) alias movingRight = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.movingRight;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "movingUp") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "movingUp").length > 0) alias movingUp = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.movingUp;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "movingDown") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "movingDown").length > 0) alias movingDown = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.movingDown;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "currentMoveEnded") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "currentMoveEnded").length > 0) alias currentMoveEnded = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.currentMoveEnded;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "evade") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "evade").length > 0) alias evade = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.evade;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "rotateLeft") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "rotateLeft").length > 0) alias rotateLeft = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.rotateLeft;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "rotateRight") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "rotateRight").length > 0) alias rotateRight = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.rotateRight;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "handle") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "handle").length > 0) alias handle = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.handle;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "noRotation") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "noRotation").length > 0) alias noRotation = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.noRotation;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "notOnPath") && __traits(getOverloads, org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper, "notOnPath").length > 0) alias notOnPath = org_allbinary_game_layer_RTSLayerLogHelper.RTSLayerLogHelper.notOnPath;
    

    static RTSLayerSelectedLogHelper getInstance()
    {
        return RTSLayerSelectedLogHelper.instanceC;
    }
    

    override void setClosestGeographicMapCellHistory(PathFindingLayerInterface associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(CommonLabels.getInstance().START);
        stringBuffer.appendint(pathsList.size());
        stringBuffer.append(" -> ");
        stringBuffer.append(StringUtil.getInstance().toString(pathsList));
        this.logUtil.putF(jstr(stringBuffer), this, "selected: setClosestGeographicMapCellHistory");
    }
    

    override void trackTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition, int dx, int dy, string reason)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(StringUtil.getInstance().toString(nextUnvisitedPathGeographicMapCellPosition));
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(reason);
        this.logUtil.putF(jstr(stringBuffer), this, "selected: trackTo");
    }
    

    override void turnTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy, AngleInfo angleInfo, int angle, NamedAngle movementAngle, bool evading, int targetAngle)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" steering - ");
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(" angle: ");
        stringBuffer.appendint(angle);
        stringBuffer.append(" movementAngle: ");
        stringBuffer.append(movementAngle.name);
        stringBuffer.append(this.commonSeps.FORWARD_SLASH);
        stringBuffer.appendshort(movementAngle.getValue());
        if (angleInfo !is null) {
            short angleIncrement = angleInfo.getAngleIncrementInfo().getAngleIncrement();
            stringBuffer.append(" angleIncrement: ");
            stringBuffer.appendshort(angleIncrement);
        }
        stringBuffer.append(" Evading: ");
        stringBuffer.appendboolean(evading);
        this.logUtil.putF(jstr(stringBuffer), this, this.TRACKTO_TURNTO);
    }
    

    override void doneMoving(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - done moving 0,0")), this, this.TRACKTO_TURNTO);
    }
    

    override void closeEnough(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - close enough")), this, this.TRACKTO_TURNTO);
    }
    

    override void movingLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingLeft")), this, this.TRACKTO_TURNTO);
    }
    

    override void movingRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingRight")), this, this.TRACKTO_TURNTO);
    }
    

    override void movingUp(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingUp")), this, this.TRACKTO_TURNTO);
    }
    

    override void movingDown(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingDown")), this, this.TRACKTO_TURNTO);
    }
    

    override void currentMoveEnded(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - correct angle, but movement not needed for current deltas so reseting movement angle")), this, this.TRACKTO_TURNTO);
    }
    

    override void evade(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - evade")), this, this.TRACKTO_TURNTO);
    }
    

    override void rotateLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating left")), this, this.TRACKTO_TURNTO);
    }
    

    override void rotateRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating right")), this, this.TRACKTO_TURNTO);
    }
    

    override void handle(PathFindingLayerInterface associatedAdvancedRTSGameLayer, NamedAngle movementAngle)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - movementAngle: ").append(movementAngle.name).append(this.commonSeps.FORWARD_SLASH).appendshort(movementAngle.getValue())), this, this.TRACKTO_TURNTO);
    }
    

    override void noRotation(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - Do not rotate")), this, this.TRACKTO_TURNTO);
    }
    

    override void notOnPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPosition currentGeographicMapCellPosition, BasicArrayList pathList)
    {
        StringUtil stringUtil = StringUtil.getInstance();
        this.logUtil.putF(jstr(new StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(CommonSeps.getInstance().SPACE).appendint(geographicMapCellHistory.getTotalVisited()).append(CommonSeps.getInstance().SPACE).append(stringUtil.toString(currentGeographicMapCellPosition)).append(" - trying to move but not on path: ").append(stringUtil.toString(pathList))), this, "turnTo");
    }
}

