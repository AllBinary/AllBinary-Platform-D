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
module org_allbinary_game_combat_destroy_event_DestroyEventCircularStaticPool;

import jall;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_util_event_AllBinaryEventCircularPool;
static import org_allbinary_game_combat_destroy_event_DestroyEventFactory;
static import org_allbinary_game_combat_destroy_event_DestroyedEvent;

class DestroyEventCircularStaticPool : JObjectBase
{
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryEventCircularPool = org_allbinary_logic_util_event_AllBinaryEventCircularPool.AllBinaryEventCircularPool;
    alias DestroyEventFactory = org_allbinary_game_combat_destroy_event_DestroyEventFactory.DestroyEventFactory;
    alias DestroyedEvent = org_allbinary_game_combat_destroy_event_DestroyedEvent.DestroyedEvent;
    private AllBinaryEventCircularPool EVENT_POOL;
    private static __gshared DestroyEventCircularStaticPool jcell_instance;
    private static ref DestroyEventCircularStaticPool instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DestroyEventCircularStaticPool();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DestroyEventCircularStaticPool()
{
    this.EVENT_POOL = new AllBinaryEventCircularPool(20);
}
    

    static DestroyEventCircularStaticPool getInstance()
    {
        return DestroyEventCircularStaticPool.instance;
    }
    

    this()
    {
        this.jfields_DestroyEventCircularStaticPool();
    }
    

    void init_(AllBinaryGameCanvas combatGameCanvas)
    {
        this.EVENT_POOL.initAllBinaryEventCircularPool(new DestroyEventFactory(combatGameCanvas));
    }
    

    DestroyedEvent getInstanceForLayer(AllBinaryLayer layerInterface)
    {
        DestroyedEvent destroyedEvent = jcast!(DestroyedEvent)(this.EVENT_POOL.getNextInstance());
        destroyedEvent.setLayerInterfaceForCircularStaticPool(layerInterface);
        return destroyedEvent;
    }
}

