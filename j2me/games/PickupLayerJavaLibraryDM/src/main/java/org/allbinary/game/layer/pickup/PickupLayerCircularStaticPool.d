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
module org_allbinary_game_layer_pickup_PickupLayerCircularStaticPool;

import jall;
static import org_allbinary_layer_AllBinaryLayerCircularPool;
static import org_allbinary_game_layer_pickup_PickupLayer;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;

class PickupLayerCircularStaticPool : org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool
{
    alias AllBinaryLayerCircularPool = org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool;
    alias PickupLayer = org_allbinary_game_layer_pickup_PickupLayer.PickupLayer;
    alias PickedUpLayerInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterface.PickedUpLayerInterface;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    private static __gshared PickupLayerCircularStaticPool jcell_SINGLETON;
    private static ref PickupLayerCircularStaticPool SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new PickupLayerCircularStaticPool();
}
    static if (__traits(hasMember, org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool, "getInstance") && __traits(getOverloads, org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool, "getInstance").length > 0) alias getInstance = org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool.getInstance;
    

    this()
    {
    }
    

    static PickupLayerCircularStaticPool getInstance()
    {
        return PickupLayerCircularStaticPool.SINGLETON;
    }
    

    PickedUpLayerInterface getInstanceXYZ(PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface, int x, int y, int z)
    {
        PickupLayer pickupLayer = jcast!(PickupLayer)(this.getNextInstance());
        pickupLayer.initXYZ(x, y, z);
        pickupLayer.init_(pickedUpLayerInterfaceFactoryInterface, pickedUpLayerInterfaceFactoryInterface.getAnimationInterface());
        return pickupLayer;
    }
}

