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
module org_allbinary_game_layer_waypoint_WaypointRunnableSelectedLogHelper;

import jall;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper;

class WaypointRunnableSelectedLogHelper : org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper
{
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias WaypointRunnableLogHelper = org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private static __gshared WaypointRunnableSelectedLogHelper jcell_instanceC;
    private static ref WaypointRunnableSelectedLogHelper instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new WaypointRunnableSelectedLogHelper();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WaypointRunnableSelectedLogHelper()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_WaypointRunnableSelectedLogHelper();
}
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper, "start") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper, "start").length > 0) alias start = org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper.start;
    static if (__traits(hasMember, org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper, "end") && __traits(getOverloads, org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper, "end").length > 0) alias end = org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper.end;
    

    static WaypointRunnableSelectedLogHelper getInstance()
    {
        return WaypointRunnableSelectedLogHelper.instanceC;
    }
    

    override void start(PathFindingLayerInterface pathFindingLayerInterface)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings.START_RUNNABLE)), this, this.commonStrings.RUN);
    }
    

    override void end(PathFindingLayerInterface pathFindingLayerInterface)
    {
        this.logUtil.putF(jstr(new StringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings.END_RUNNABLE)), this, this.commonStrings.RUN);
    }
}

