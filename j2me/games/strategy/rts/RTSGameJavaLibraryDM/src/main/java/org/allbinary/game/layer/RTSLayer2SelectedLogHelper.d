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
module org_allbinary_game_layer_RTSLayer2SelectedLogHelper;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_game_layer_RTSLayer2LogHelper;
static import org_allbinary_game_layer_PathFindingLayerInterface;

class RTSLayer2SelectedLogHelper : org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias RTSLayer2LogHelper = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    LogUtil logUtil;
    private string TRACK_TO_FIRE_OR_MOVE = "trackTo:fireOrMove";
    private string BUILDING_CHASE = "buildingChase";
    private static __gshared RTSLayer2SelectedLogHelper jcell_instanceC;
    private static ref RTSLayer2SelectedLogHelper instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new RTSLayer2SelectedLogHelper();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSLayer2SelectedLogHelper()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_RTSLayer2SelectedLogHelper();
}
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "steeringUp") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "steeringUp").length > 0) alias steeringUp = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.steeringUp;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "steeringFireOrStop") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "steeringFireOrStop").length > 0) alias steeringFireOrStop = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.steeringFireOrStop;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingAbove") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingAbove").length > 0) alias buildingAbove = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.buildingAbove;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingChaseLeft") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingChaseLeft").length > 0) alias buildingChaseLeft = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.buildingChaseLeft;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingChaseRight") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingChaseRight").length > 0) alias buildingChaseRight = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.buildingChaseRight;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingDown") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingDown").length > 0) alias buildingDown = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.buildingDown;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingChaseDown") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingChaseDown").length > 0) alias buildingChaseDown = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.buildingChaseDown;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingChaseUp") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingChaseUp").length > 0) alias buildingChaseUp = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.buildingChaseUp;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingLeft") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingLeft").length > 0) alias buildingLeft = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.buildingLeft;
    static if (__traits(hasMember, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingRight") && __traits(getOverloads, org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper, "buildingRight").length > 0) alias buildingRight = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper.buildingRight;
    

    static RTSLayer2SelectedLogHelper getInstance()
    {
        return RTSLayer2SelectedLogHelper.instanceC;
    }
    

    override void steeringUp(PathFindingLayerInterface pathFindingLayerInterface)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Up")), this, this.TRACK_TO_FIRE_OR_MOVE);
    }
    

    override void steeringFireOrStop(PathFindingLayerInterface pathFindingLayerInterface)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Fire/All Stop")), this, this.TRACK_TO_FIRE_OR_MOVE);
    }
    

    override void buildingAbove(PathFindingLayerInterface pathFindingLayerInterface)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Above")), this, this.BUILDING_CHASE);
    }
    

    override void buildingChaseLeft(PathFindingLayerInterface pathFindingLayerInterface, int angle)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Left: ").appendint(angle)), this, this.BUILDING_CHASE);
    }
    

    override void buildingChaseRight(PathFindingLayerInterface pathFindingLayerInterface, int angle)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Right: ").appendint(angle)), this, this.BUILDING_CHASE);
    }
    

    override void buildingDown(PathFindingLayerInterface pathFindingLayerInterface)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Below")), this, this.BUILDING_CHASE);
    }
    

    override void buildingChaseDown(PathFindingLayerInterface pathFindingLayerInterface, int angle)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Down: ").appendint(angle)), this, this.BUILDING_CHASE);
    }
    

    override void buildingChaseUp(PathFindingLayerInterface pathFindingLayerInterface, int angle)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Up: ").appendint(angle)), this, this.BUILDING_CHASE);
    }
    

    void buildingLeft(PathFindingLayerInterface pathFindingLayerInterface)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Left")), this, this.BUILDING_CHASE);
    }
    

    void buildingRight(PathFindingLayerInterface pathFindingLayerInterface)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Right")), this, this.BUILDING_CHASE);
    }
}

