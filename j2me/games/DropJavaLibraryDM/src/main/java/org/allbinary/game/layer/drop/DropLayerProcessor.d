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
module org_allbinary_game_layer_drop_DropLayerProcessor;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_BasicLayerProcessor;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_drop_DropLayerInterface;

class DropLayerProcessor : org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias BasicLayerProcessor = org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias DropLayerInterface = org_allbinary_game_layer_drop_DropLayerInterface.DropLayerInterface;
    private static __gshared BasicLayerProcessor jcell_LAYER_PROCESSOR;
    private static ref BasicLayerProcessor LAYER_PROCESSOR() { jclinit(); return jcell_LAYER_PROCESSOR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_LAYER_PROCESSOR = new DropLayerProcessor();
}
    static if (__traits(hasMember, org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor, "process") && __traits(getOverloads, org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor, "process").length > 0) alias process = org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor.process;
    

    this()
    {
    }
    

    static BasicLayerProcessor getInstance()
    {
        return DropLayerProcessor.LAYER_PROCESSOR;
    }
    

    override void process(AllBinaryLayerManager allBinaryLayerManager)
    {
        BasicArrayList list = this.getList();
        int size = list.size();
        AllBinaryLayer layerInterface;
        DropLayerInterface dropLayerInterface;
        for (int index = 0; index < size; index++) {
            layerInterface = jcast!(AllBinaryLayer)(list.objectArray[index]);
            dropLayerInterface = jcast!(DropLayerInterface)(layerInterface);
            layerInterface = jcast!(AllBinaryLayer)(dropLayerInterface.getDroppedLayer());
            allBinaryLayerManager.append(layerInterface);
        }
        list.clear();
    }
}

