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
module org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase;
static import org_allbinary_game_layer_pickup_PickedUpLayerType;
static import org_allbinary_game_layer_pickup_IconLayer;

class PickedUpLayerInterfaceFactory : org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias PickedUpLayerInterfaceFactoryBase = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase;
    alias PickedUpLayerType = org_allbinary_game_layer_pickup_PickedUpLayerType.PickedUpLayerType;
    alias IconLayer = org_allbinary_game_layer_pickup_IconLayer.IconLayer;
    private PickedUpLayerType pickedUpLayerType;
    private IconLayer iconLayer;
    private Animation animationInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase, "getIconLayer") && __traits(getOverloads, org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase, "getIconLayer").length > 0) alias getIconLayer = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase.getIconLayer;
    static if (__traits(hasMember, org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase, "getAnimationInterface") && __traits(getOverloads, org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase, "getAnimationInterface").length > 0) alias getAnimationInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase.getAnimationInterface;
    static if (__traits(hasMember, org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase, "getPickedUpLayerType") && __traits(getOverloads, org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase, "getPickedUpLayerType").length > 0) alias getPickedUpLayerType = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryBase.PickedUpLayerInterfaceFactoryBase.getPickedUpLayerType;
    

    this(PickedUpLayerType pickeUpLayerType, IconLayer iconLayer, Animation animationInterface)
    {
        this.pickedUpLayerType = pickeUpLayerType;
        this.animationInterface = animationInterface;
        this.iconLayer = iconLayer;
    }
    

    override AllBinaryLayer getIconLayer()
    {
        return this.iconLayer;
    }
    

    override Animation getAnimationInterface()
    {
        return this.animationInterface;
    }
    

    override PickedUpLayerType getPickedUpLayerType()
    {
        return this.pickedUpLayerType;
    }
}

