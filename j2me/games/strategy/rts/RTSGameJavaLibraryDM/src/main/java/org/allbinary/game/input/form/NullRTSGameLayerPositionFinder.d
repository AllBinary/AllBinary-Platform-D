/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_input_form_NullRTSGameLayerPositionFinder;

import jall;
static import org_allbinary_game_input_LayerPositionFinderInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;

class NullRTSGameLayerPositionFinder : JObjectBase, org_allbinary_game_input_LayerPositionFinderInterface.LayerPositionFinderInterface
{
    alias LayerPositionFinderInterface = org_allbinary_game_input_LayerPositionFinderInterface.LayerPositionFinderInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias DropCellPositionHistory = org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory.DropCellPositionHistory;
    private static __gshared NullRTSGameLayerPositionFinder jcell_instance;
    private static ref NullRTSGameLayerPositionFinder instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new NullRTSGameLayerPositionFinder();
}
    

    static NullRTSGameLayerPositionFinder getInstance()
    {
        return NullRTSGameLayerPositionFinder.instance;
    }
    

    this()
    {
    }
    

    AllBinaryLayer getLayerInterface(GeographicMapCellPosition geographicMapCellPosition)
    {
        AllBinaryLayer layerInterface = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition);
        return layerInterface;
    }
}

