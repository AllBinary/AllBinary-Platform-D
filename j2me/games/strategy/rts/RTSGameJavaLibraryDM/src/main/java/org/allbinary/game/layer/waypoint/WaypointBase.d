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
module org_allbinary_game_layer_waypoint_WaypointBase;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventListenerInterface;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_media_audio_NoSound;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_pathfinding_MultipassState;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class WaypointBase : JObjectBase, org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface
{
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventListenerInterface = org_allbinary_logic_util_event_EventListenerInterface.EventListenerInterface;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias NoSound = org_allbinary_media_audio_NoSound.NoSound;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias MultipassState = org_allbinary_media_graphics_geography_pathfinding_MultipassState.MultipassState;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private BasicArrayList connectedWaypointList;
    private Sound sound;
    AllBinaryGameLayerManager allBinaryGameLayerManagerP;
    private static __gshared WaypointBase jcell_NULL_WAYPOINT_BASE;
    static ref WaypointBase NULL_WAYPOINT_BASE() { jclinit(); return jcell_NULL_WAYPOINT_BASE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_WAYPOINT_BASE = new WaypointBase(NoSound.getInstance());
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WaypointBase()
{
    this.connectedWaypointList = new BasicArrayListD();
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance();
}
    

    this(Sound sound)
    {
        this.jfields_WaypointBase();
        this.sound = sound;
    }
    

    Sound getSound()
    {
        return this.sound;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
    }
    

    BasicArrayList getConnectedWaypointList()
    {
        return this.connectedWaypointList;
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    PathFindingInfo getPathFindingInfo(GeographicMapCellPosition geographicMapCellPosition)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getPathsList(GeographicMapCellPosition geographicMapCellPosition, PathFindingInfo pathFindingInfo, MultipassState multipassState)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getPathsListRunnable(GeographicMapCellPosition geographicMapCellPosition)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getPathsListFromCacheOnly(GeographicMapCellPosition geographicMapCellPosition)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void visit(PathFindingLayerInterface unitLayer)
    {
    }
    

    void reset()
    {
    }
    

    int getType()
    {
        return 0;
    }
}

