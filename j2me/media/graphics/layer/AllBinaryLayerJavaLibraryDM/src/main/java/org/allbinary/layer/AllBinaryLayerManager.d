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
module org_allbinary_layer_AllBinaryLayerManager;

import jall;
static import org_allbinary_layer_event_LayerManagerEvent;
static import org_allbinary_layer_event_LayerManagerEventHandler;
static import org_allbinary_layer_LayerManager;
static import org_allbinary_layer_LayerProcessor;
static import org_allbinary_layer_LayerManagerNoDebug;
static import org_allbinary_layer_AllBinaryLayer;

class AllBinaryLayerManager : org_allbinary_layer_LayerManager.LayerManager
{
    alias LayerManagerEvent = org_allbinary_layer_event_LayerManagerEvent.LayerManagerEvent;
    alias LayerManagerEventHandler = org_allbinary_layer_event_LayerManagerEventHandler.LayerManagerEventHandler;
    alias LayerManager = org_allbinary_layer_LayerManager.LayerManager;
    alias LayerProcessor = org_allbinary_layer_LayerProcessor.LayerProcessor;
    alias LayerManagerNoDebug = org_allbinary_layer_LayerManagerNoDebug.LayerManagerNoDebug;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    private LayerManagerEventHandler layerManagerEventHandler;
    private LayerManagerEvent createLayerManagerEvent;
    private LayerManagerEvent deleteLayerManagerEvent;
    private LayerProcessor[] basicLayerProcessorArray;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryLayerManager()
{
    this.layerManagerEventHandler = LayerManagerEventHandler.getInstance();
    this.createLayerManagerEvent = new LayerManagerEvent(this, this.layerManagerEventHandler.CREATE);
    this.deleteLayerManagerEvent = new LayerManagerEvent(this, this.layerManagerEventHandler.DELETE);
    this.basicLayerProcessorArray = new LayerProcessor[](0);
}
    static if (__traits(hasMember, org_allbinary_layer_LayerManager.LayerManager, "append") && __traits(getOverloads, org_allbinary_layer_LayerManager.LayerManager, "append").length > 0) alias append = org_allbinary_layer_LayerManager.LayerManager.append;
    static if (__traits(hasMember, org_allbinary_layer_LayerManager.LayerManager, "appendAt") && __traits(getOverloads, org_allbinary_layer_LayerManager.LayerManager, "appendAt").length > 0) alias appendAt = org_allbinary_layer_LayerManager.LayerManager.appendAt;
    static if (__traits(hasMember, org_allbinary_layer_LayerManager.LayerManager, "remove") && __traits(getOverloads, org_allbinary_layer_LayerManager.LayerManager, "remove").length > 0) alias remove = org_allbinary_layer_LayerManager.LayerManager.remove;
    static if (__traits(hasMember, org_allbinary_layer_LayerManager.LayerManager, "cleanup") && __traits(getOverloads, org_allbinary_layer_LayerManager.LayerManager, "cleanup").length > 0) alias cleanup = org_allbinary_layer_LayerManager.LayerManager.cleanup;
    

    this()
    {
        super(LayerManagerNoDebug.getInstance());
        this.jfields_AllBinaryLayerManager();
    }
    

    LayerProcessor[] getLayerProcessorArray()
    {
        return this.basicLayerProcessorArray;
    }
    

    void setLayerProcessorArray(LayerProcessor[] layerProcessorArray)
    {
        this.basicLayerProcessorArray = layerProcessorArray;
    }
    

    final void log()
    {
        int size = cast(int) this.basicLayerProcessorArray.length;
        for (int index = 0; index < size; index++) {
            LayerProcessor layerProcessorInterface = this.basicLayerProcessorArray[index];
        }
    }
    

    override void append(AllBinaryLayer layerInterface)
    {
        if (!this.contains(layerInterface)) {
            this.appendProcessors(layerInterface);
            super.append(layerInterface);
        }
    }
    

    override void appendAt(AllBinaryLayer layerInterface, int index)
    {
        if (!this.contains(layerInterface)) {
            this.appendProcessors(layerInterface);
            super.appendAt(layerInterface, index);
        }
    }
    

    private void appendProcessors(AllBinaryLayer layerInterface)
    {
        this.createLayerManagerEvent.setLayerInterface(layerInterface);
        this.layerManagerEventHandler.fireEvent(this.createLayerManagerEvent);
        LayerProcessor layerProcessorInterface;
        for (int index = cast(int) this.basicLayerProcessorArray.length; --index >= 0; ) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            if (layerProcessorInterface.isProcessorLayer(layerInterface)) {
                layerProcessorInterface.getLayerManager().append(layerInterface);
            }
        }
    }
    

    override void remove(AllBinaryLayer layerInterface)
    {
        this.deleteLayerManagerEvent.setLayerInterface(layerInterface);
        this.layerManagerEventHandler.fireDeleteEvent(this.deleteLayerManagerEvent);
        LayerProcessor layerProcessorInterface;
        for (int index = cast(int) this.basicLayerProcessorArray.length; --index >= 0; ) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.getLayerManager().remove(layerInterface);
        }
        super.remove(layerInterface);
    }
    

    void process()
    {
        LayerProcessor layerProcessorInterface;
        int size = cast(int) this.basicLayerProcessorArray.length;
        for (int index = 0; index < size; index++) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.process(this);
        }
    }
    

    override void cleanup()
    {
        LayerProcessor layerProcessorInterface;
        int size = cast(int) this.basicLayerProcessorArray.length;
        for (int index = 0; index < size; index++) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.getLayerManager().cleanup();
        }
        super.cleanup();
    }
}

