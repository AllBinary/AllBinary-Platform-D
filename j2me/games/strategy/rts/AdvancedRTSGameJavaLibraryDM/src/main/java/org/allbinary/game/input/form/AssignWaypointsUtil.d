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
module org_allbinary_game_input_form_AssignWaypointsUtil;

import jall;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_RTSLayerEvent;
static import org_allbinary_game_layer_unit_UnitLayer;
static import org_allbinary_game_layer_unit_UnitWaypointBehavior;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_input_form_PrimaryWaypointHelper;

class AssignWaypointsUtil : JObjectBase
{
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias RTSLayerEvent = org_allbinary_game_layer_RTSLayerEvent.RTSLayerEvent;
    alias UnitLayer = org_allbinary_game_layer_unit_UnitLayer.UnitLayer;
    alias UnitWaypointBehavior = org_allbinary_game_layer_unit_UnitWaypointBehavior.UnitWaypointBehavior;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PrimaryWaypointHelper = org_allbinary_game_input_form_PrimaryWaypointHelper.PrimaryWaypointHelper;
    LogUtil logUtil;
    private RTSLayerEvent WAYPOINT_EVENT;
    private static __gshared AssignWaypointsUtil jcell_instance;
    private static ref AssignWaypointsUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AssignWaypointsUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AssignWaypointsUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.WAYPOINT_EVENT = new RTSLayerEvent(NullPathFindingLayer.NULL_PATH_FINDING_LAYER);
}

this()
{
    this.jfields_AssignWaypointsUtil();
}
    

    static AssignWaypointsUtil getInstance()
    {
        return AssignWaypointsUtil.instance;
    }
    

    void set(UnitLayer unitLayer, AdvancedRTSGameLayer ownerAdvancedRTSGameLayer)
    {
        try {
            BasicArrayList list = ownerAdvancedRTSGameLayer.getWaypointBehavior().getOwnedWaypointList();
            UnitWaypointBehavior unitWaypointBehavior = jcast!(UnitWaypointBehavior)(unitLayer.getWaypointBehavior());
            for (int index = list.size() - 1; index >= 0; index--) {
                RTSLayer ownedWaypointLayer = jcast!(RTSLayer)(list.get(index));
                this.WAYPOINT_EVENT.setRtsLayer(ownedWaypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT);
            }
            PathFindingLayerInterface waypointLayer = PrimaryWaypointHelper.getInstance().getWaypointLayer();
            if (waypointLayer !is NullPathFindingLayer.NULL_PATH_FINDING_LAYER) {
                this.WAYPOINT_EVENT.setRtsLayer(waypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT);
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "set", e);
        }
    }
}

