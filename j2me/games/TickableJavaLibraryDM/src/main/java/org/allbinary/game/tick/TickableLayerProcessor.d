/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_game_tick_TickableLayerProcessor;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_LayerProcessor;
static import org_allbinary_game_tick_TickableLayerManager;
static import org_allbinary_game_tick_TickableInterface;

class TickableLayerProcessor : org_allbinary_layer_LayerProcessor.LayerProcessor
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LayerProcessor = org_allbinary_layer_LayerProcessor.LayerProcessor;
    alias TickableLayerManager = org_allbinary_game_tick_TickableLayerManager.TickableLayerManager;
    alias TickableInterface = org_allbinary_game_tick_TickableInterface.TickableInterface;
    static if (__traits(hasMember, org_allbinary_layer_LayerProcessor.LayerProcessor, "processAt") && __traits(getOverloads, org_allbinary_layer_LayerProcessor.LayerProcessor, "processAt").length > 0) alias processAt = org_allbinary_layer_LayerProcessor.LayerProcessor.processAt;
    static if (__traits(hasMember, org_allbinary_layer_LayerProcessor.LayerProcessor, "isProcessorLayer") && __traits(getOverloads, org_allbinary_layer_LayerProcessor.LayerProcessor, "isProcessorLayer").length > 0) alias isProcessorLayer = org_allbinary_layer_LayerProcessor.LayerProcessor.isProcessorLayer;
    

    this()
    {
        super(new TickableLayerManager());
    }
    

    override void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
    {
        TickableInterface tickableInterface = jcast!(TickableInterface)(layerInterface);
        tickableInterface.processTick(allBinaryLayerManager);
    }
    

    override bool isProcessorLayer(AllBinaryLayer layerInterface)
    {
        if (layerInterface.implmentsTickableInterface()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

