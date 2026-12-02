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
module org_allbinary_game_combat_destroy_DestroyedLayerProcessor;

import jall;
static import org_allbinary_game_combat_destroy_event_DestroyEventCircularStaticPool;
static import org_allbinary_game_combat_destroy_event_DestroyedEvent;
static import org_allbinary_game_combat_destroy_event_DestroyedEventHandler;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_BasicLayerProcessor;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;

class DestroyedLayerProcessor : org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor
{
    alias DestroyEventCircularStaticPool = org_allbinary_game_combat_destroy_event_DestroyEventCircularStaticPool.DestroyEventCircularStaticPool;
    alias DestroyedEvent = org_allbinary_game_combat_destroy_event_DestroyedEvent.DestroyedEvent;
    alias DestroyedEventHandler = org_allbinary_game_combat_destroy_event_DestroyedEventHandler.DestroyedEventHandler;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias BasicLayerProcessor = org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    private static __gshared BasicLayerProcessor jcell_DESTROYED_LAYER_PROCESSOR;
    private static ref BasicLayerProcessor DESTROYED_LAYER_PROCESSOR() { jclinit(); return jcell_DESTROYED_LAYER_PROCESSOR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_DESTROYED_LAYER_PROCESSOR = BasicLayerProcessor.NULL_LAYER_PROCESSOR;
}
    static if (__traits(hasMember, org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor, "process") && __traits(getOverloads, org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor, "process").length > 0) alias process = org_allbinary_layer_BasicLayerProcessor.BasicLayerProcessor.process;
    

    this()
    {
    }
    

    static void init_()
    {
        DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR = new DestroyedLayerProcessor();
    }
    

    static BasicLayerProcessor getInstance()
    {
        return DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR;
    }
    

    override void process(AllBinaryLayerManager allBinaryLayerManager)
    {
        BasicArrayList list = this.getList();
        int size = list.size();
        DestroyedEventHandler destroyedEventHandler = DestroyedEventHandler.getInstance();
        DestroyEventCircularStaticPool destroyEventCircularStaticPool = DestroyEventCircularStaticPool.getInstance();
        DestroyedEvent destroyedEvent;
        AllBinaryLayer layerInterface;
        for (int index = 0; index < size; index++) {
            JObject layerInterfaceCanBeNull = list.objectArray[index];
            if (layerInterfaceCanBeNull !is null) {
                layerInterface = jcast!(AllBinaryLayer)(layerInterfaceCanBeNull);
                allBinaryLayerManager.remove(layerInterface);
                destroyedEvent = destroyEventCircularStaticPool.getInstanceForLayer(layerInterface);
                destroyedEventHandler.fireEvent(destroyedEvent);
            } else {
                CommonStrings commonStrings = CommonStrings.getInstance();
            }
        }
        list.clear();
    }
}

