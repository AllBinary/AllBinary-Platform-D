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
module org_allbinary_layer_LayerProcessor;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_layer_LayerProcessorInterface;
static import org_allbinary_layer_LayerManager;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_AllBinaryLayer;

class LayerProcessor : JObjectBase, org_allbinary_layer_LayerProcessorInterface.LayerProcessorInterface
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LayerProcessorInterface = org_allbinary_layer_LayerProcessorInterface.LayerProcessorInterface;
    alias LayerManager = org_allbinary_layer_LayerManager.LayerManager;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    CommonStrings commonStrings;
    private LayerManager layerManager;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerProcessor()
{
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(LayerManager layerManager)
    {
        this.jfields_LayerProcessor();
        this.layerManager = layerManager;
    }
    

    void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    bool isProcessorLayer(AllBinaryLayer layerInterface)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    LayerManager getLayerManager()
    {
        return this.layerManager;
    }
    

    void process(AllBinaryLayerManager allBinaryLayerManager)
    {
        LayerManager layerManager = this.getLayerManager();
        int size = layerManager.getSize();
        for (int index = 0; index < size; index++) {
            this.processAt(allBinaryLayerManager, jcast!(AllBinaryLayer)(layerManager.getLayerAt(index)), index);
        }
    }
}

