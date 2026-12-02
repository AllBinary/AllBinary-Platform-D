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
module org_allbinary_game_input_GameInputLayerProcessor;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_LayerProcessor;
static import org_allbinary_game_input_GameInputLayerManager;
static import org_allbinary_game_input_GameInputInterface;

class GameInputLayerProcessor : org_allbinary_layer_LayerProcessor.LayerProcessor
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LayerProcessor = org_allbinary_layer_LayerProcessor.LayerProcessor;
    alias GameInputLayerManager = org_allbinary_game_input_GameInputLayerManager.GameInputLayerManager;
    alias GameInputInterface = org_allbinary_game_input_GameInputInterface.GameInputInterface;
    static if (__traits(hasMember, org_allbinary_layer_LayerProcessor.LayerProcessor, "processAt") && __traits(getOverloads, org_allbinary_layer_LayerProcessor.LayerProcessor, "processAt").length > 0) alias processAt = org_allbinary_layer_LayerProcessor.LayerProcessor.processAt;
    static if (__traits(hasMember, org_allbinary_layer_LayerProcessor.LayerProcessor, "isProcessorLayer") && __traits(getOverloads, org_allbinary_layer_LayerProcessor.LayerProcessor, "isProcessorLayer").length > 0) alias isProcessorLayer = org_allbinary_layer_LayerProcessor.LayerProcessor.isProcessorLayer;
    

    this()
    {
        super(new GameInputLayerManager());
    }
    

    override void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
    {
        GameInputInterface gameInputInterface = jcast!(GameInputInterface)(layerInterface);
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

