/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_AdvancedRTSLayerUtil;

import jall;
static import org_allbinary_game_layer_waypoint_WorkWaypoint;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_layer_RTSLayerUtil;

class AdvancedRTSLayerUtil : JObjectBase
{
    alias WorkWaypoint = org_allbinary_game_layer_waypoint_WorkWaypoint.WorkWaypoint;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias BaseRaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap.BaseRaceTrackGeographicMap;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias RTSLayerUtil = org_allbinary_game_layer_RTSLayerUtil.RTSLayerUtil;
    private static __gshared AdvancedRTSLayerUtil jcell_instance;
    private static ref AdvancedRTSLayerUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AdvancedRTSLayerUtil();
}
    

    static AdvancedRTSLayerUtil getInstance()
    {
        return AdvancedRTSLayerUtil.instance;
    }
    

    final ABHashtable createFakeRTSLayerHashtable(BaseRaceTrackGeographicMap baseRaceTrackGeographicMap)
    {
        ABHashtable hashtable = RTSLayerUtil.getInstance().createFakeRTSLayerHashtable(baseRaceTrackGeographicMap);
        hashtable.put(WorkWaypoint.ID, SmallIntegerSingletonFactory.getInstance().getAt(50));
        return hashtable;
    }
}

