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
module org_allbinary_layer_SingleLayerLayerProcessor;

import jall;
static import org_allbinary_layer_LayerProcessor;
static import org_allbinary_layer_SingleLayerLayerManager;
static import org_allbinary_layer_LayerManager;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;

class SingleLayerLayerProcessor : org_allbinary_layer_LayerProcessor.LayerProcessor
{
    alias LayerProcessor = org_allbinary_layer_LayerProcessor.LayerProcessor;
    alias SingleLayerLayerManager = org_allbinary_layer_SingleLayerLayerManager.SingleLayerLayerManager;
    alias LayerManager = org_allbinary_layer_LayerManager.LayerManager;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    static if (__traits(hasMember, org_allbinary_layer_LayerProcessor.LayerProcessor, "process") && __traits(getOverloads, org_allbinary_layer_LayerProcessor.LayerProcessor, "process").length > 0) alias process = org_allbinary_layer_LayerProcessor.LayerProcessor.process;
    

    this()
    {
        super(new SingleLayerLayerManager());
    }
    

    override void process(AllBinaryLayerManager allBinaryLayerManager)
    {
        LayerManager layerManager = this.getLayerManager();
        this.processAt(allBinaryLayerManager, jcast!(AllBinaryLayer)(layerManager.getLayerAt(0)), 0);
    }
}

