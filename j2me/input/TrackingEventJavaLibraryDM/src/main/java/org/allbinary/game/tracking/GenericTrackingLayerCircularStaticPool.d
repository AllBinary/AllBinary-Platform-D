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
module org_allbinary_game_tracking_GenericTrackingLayerCircularStaticPool;

import jall;
static import org_allbinary_layer_AllBinaryLayerCircularPool;

class GenericTrackingLayerCircularStaticPool : org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool
{
    alias AllBinaryLayerCircularPool = org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool;
    private static __gshared GenericTrackingLayerCircularStaticPool jcell_SINGLETON;
    private static ref GenericTrackingLayerCircularStaticPool SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new GenericTrackingLayerCircularStaticPool();
}
    static if (__traits(hasMember, org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool, "getInstance") && __traits(getOverloads, org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool, "getInstance").length > 0) alias getInstance = org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool.getInstance;
    

    this()
    {
    }
    

    static GenericTrackingLayerCircularStaticPool getInstance()
    {
        return GenericTrackingLayerCircularStaticPool.SINGLETON;
    }
}

