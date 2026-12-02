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
module org_allbinary_game_input_OptimizedGameInputLayerProcessorForCollidableLayer;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayer;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_LayerProcessor;
static import org_allbinary_game_input_OptimizedGameInputLayerManager;

class OptimizedGameInputLayerProcessorForCollidableLayer : org_allbinary_layer_LayerProcessor.LayerProcessor
{
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LayerProcessor = org_allbinary_layer_LayerProcessor.LayerProcessor;
    alias OptimizedGameInputLayerManager = org_allbinary_game_input_OptimizedGameInputLayerManager.OptimizedGameInputLayerManager;
    static if (__traits(hasMember, org_allbinary_layer_LayerProcessor.LayerProcessor, "processAt") && __traits(getOverloads, org_allbinary_layer_LayerProcessor.LayerProcessor, "processAt").length > 0) alias processAt = org_allbinary_layer_LayerProcessor.LayerProcessor.processAt;
    static if (__traits(hasMember, org_allbinary_layer_LayerProcessor.LayerProcessor, "isProcessorLayer") && __traits(getOverloads, org_allbinary_layer_LayerProcessor.LayerProcessor, "isProcessorLayer").length > 0) alias isProcessorLayer = org_allbinary_layer_LayerProcessor.LayerProcessor.isProcessorLayer;
    

    this()
    {
        super(new OptimizedGameInputLayerManager());
    }
    

    override void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
    {
        AllBinaryGameLayer gameInputInterface = jcast!(AllBinaryGameLayer)(layerInterface);
        gameInputInterface.processInput(allBinaryLayerManager);
    }
    

    override bool isProcessorLayer(AllBinaryLayer layerInterface)
    {
        if (layerInterface.implmentsGameInputInterface()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

