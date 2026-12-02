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
module org_allbinary_ai_ArtificialIntelligenceLayerProcessor;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_LayerProcessor;
static import org_allbinary_ai_ArtificialIntelligenceLayerManager;
static import org_allbinary_ai_ArtificialIntelligenceCompositeInterface;

class ArtificialIntelligenceLayerProcessor : org_allbinary_layer_LayerProcessor.LayerProcessor
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LayerProcessor = org_allbinary_layer_LayerProcessor.LayerProcessor;
    alias ArtificialIntelligenceLayerManager = org_allbinary_ai_ArtificialIntelligenceLayerManager.ArtificialIntelligenceLayerManager;
    alias ArtificialIntelligenceCompositeInterface = org_allbinary_ai_ArtificialIntelligenceCompositeInterface.ArtificialIntelligenceCompositeInterface;
    static if (__traits(hasMember, org_allbinary_layer_LayerProcessor.LayerProcessor, "processAt") && __traits(getOverloads, org_allbinary_layer_LayerProcessor.LayerProcessor, "processAt").length > 0) alias processAt = org_allbinary_layer_LayerProcessor.LayerProcessor.processAt;
    static if (__traits(hasMember, org_allbinary_layer_LayerProcessor.LayerProcessor, "isProcessorLayer") && __traits(getOverloads, org_allbinary_layer_LayerProcessor.LayerProcessor, "isProcessorLayer").length > 0) alias isProcessorLayer = org_allbinary_layer_LayerProcessor.LayerProcessor.isProcessorLayer;
    

    this()
    {
        super(new ArtificialIntelligenceLayerManager());
    }
    

    override void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
    {
        ArtificialIntelligenceCompositeInterface artificialIntelligenceCompositeInterface = jcast!(ArtificialIntelligenceCompositeInterface)(layerInterface);
        artificialIntelligenceCompositeInterface.getArtificialIntelligenceInterface().processAI(allBinaryLayerManager);
    }
    

    override bool isProcessorLayer(AllBinaryLayer layerInterface)
    {
        if (layerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

