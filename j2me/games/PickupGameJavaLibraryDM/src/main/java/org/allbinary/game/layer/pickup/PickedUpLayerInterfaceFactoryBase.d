/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerType;

class PickedUpLayerInterfaceFactoryBase : JObjectBase, org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    alias PickedUpLayerType = org_allbinary_game_layer_pickup_PickedUpLayerType.PickedUpLayerType;
    private static __gshared PickedUpLayerInterfaceFactoryBase jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE;
    static ref PickedUpLayerInterfaceFactoryBase NULL_PICKED_UP_LAYER_FACTORY_BASE() { jclinit(); return jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE = new PickedUpLayerInterfaceFactoryBase();
}
    

    AllBinaryLayer getIconLayer()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    Animation getAnimationInterface()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    PickedUpLayerType getPickedUpLayerType()
    {
        throw jthrowable(new JRuntimeException());
    }
}

