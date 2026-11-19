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
module org_allbinary_game_tracking_TrackingEventCircularStaticPool;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_util_event_AllBinaryEventCircularPool;
static import org_allbinary_game_tracking_TrackingEventFactory;
static import org_allbinary_game_tracking_TrackingEvent;

class TrackingEventCircularStaticPool : JObjectBase
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryEventCircularPool = org_allbinary_logic_util_event_AllBinaryEventCircularPool.AllBinaryEventCircularPool;
    alias TrackingEventFactory = org_allbinary_game_tracking_TrackingEventFactory.TrackingEventFactory;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    private AllBinaryEventCircularPool EVENT_POOL;
    private static __gshared TrackingEventCircularStaticPool jcell_instance;
    private static ref TrackingEventCircularStaticPool instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TrackingEventCircularStaticPool();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TrackingEventCircularStaticPool()
{
    this.EVENT_POOL = new AllBinaryEventCircularPool(20);
}

this()
{
    this.jfields_TrackingEventCircularStaticPool();
}
    

    static TrackingEventCircularStaticPool getInstance()
    {
        return TrackingEventCircularStaticPool.instance;
    }
    

    void init_()
    {
        this.EVENT_POOL.initAllBinaryEventCircularPool(new TrackingEventFactory());
    }
    

    TrackingEvent getNextInstance(AllBinaryLayer layerInterface)
    {
        TrackingEvent trackingEvent = jcast!(TrackingEvent)(this.EVENT_POOL.getNextInstance());
        trackingEvent.setLayerInterfaceForCircularStaticPool(layerInterface);
        return trackingEvent;
    }
}

