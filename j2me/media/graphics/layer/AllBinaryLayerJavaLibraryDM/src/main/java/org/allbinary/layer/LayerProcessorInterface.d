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
module org_allbinary_layer_LayerProcessorInterface;

import jall;
static import org_allbinary_layer_BasicLayerProcessorInterface;
static import org_allbinary_layer_LayerManager;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_AllBinaryLayer;

interface LayerProcessorInterface : JObject, org_allbinary_layer_BasicLayerProcessorInterface.BasicLayerProcessorInterface
{
    alias BasicLayerProcessorInterface = org_allbinary_layer_BasicLayerProcessorInterface.BasicLayerProcessorInterface;
    alias LayerManager = org_allbinary_layer_LayerManager.LayerManager;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    LayerManager getLayerManager();
    void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index);
    bool isProcessorLayer(AllBinaryLayer layerInterface);
}

