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
module org_allbinary_game_input_form_AdvancedRTSGameLayerPositionFinder;

import jall;
static import org_allbinary_game_input_LayerPositionFinderInterface;
static import org_allbinary_game_layer_waypoint_WaypointCellPositionHistory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;

class AdvancedRTSGameLayerPositionFinder : JObjectBase, org_allbinary_game_input_LayerPositionFinderInterface.LayerPositionFinderInterface
{
    alias LayerPositionFinderInterface = org_allbinary_game_input_LayerPositionFinderInterface.LayerPositionFinderInterface;
    alias WaypointCellPositionHistory = org_allbinary_game_layer_waypoint_WaypointCellPositionHistory.WaypointCellPositionHistory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias DropCellPositionHistory = org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory.DropCellPositionHistory;
    private static __gshared AdvancedRTSGameLayerPositionFinder jcell_instance;
    private static ref AdvancedRTSGameLayerPositionFinder instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AdvancedRTSGameLayerPositionFinder();
}
    

    static AdvancedRTSGameLayerPositionFinder getInstance()
    {
        return AdvancedRTSGameLayerPositionFinder.instance;
    }
    

    this()
    {
    }
    

    AllBinaryLayer getLayerInterface(GeographicMapCellPosition geographicMapCellPosition)
    {
        AllBinaryLayer layerInterface = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        if (layerInterface is AllBinaryLayer.NULL_ALLBINARY_LAYER) {
            layerInterface = WaypointCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        }
        return layerInterface;
    }
}

