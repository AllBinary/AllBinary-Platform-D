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
module org_allbinary_game_ag_layer_pickup_FallingPickupLayer;

import jall;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;
static import org_allbinary_game_layer_pickup_PickupLayer;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_tick_TickableInterface;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_view_ViewPosition;

class FallingPickupLayer : org_allbinary_game_layer_pickup_PickupLayer.PickupLayer, org_allbinary_game_tick_TickableInterface.TickableInterface
{
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias CountedPickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory;
    alias PickupLayer = org_allbinary_game_layer_pickup_PickupLayer.PickupLayer;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias TickableInterface = org_allbinary_game_tick_TickableInterface.TickableInterface;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    enum string NAME = "FallingPickupLayer";
    static if (__traits(hasMember, org_allbinary_game_layer_pickup_PickupLayer.PickupLayer, "processTick") && __traits(getOverloads, org_allbinary_game_layer_pickup_PickupLayer.PickupLayer, "processTick").length > 0) alias processTick = org_allbinary_game_layer_pickup_PickupLayer.PickupLayer.processTick;
    static if (__traits(hasMember, org_allbinary_game_layer_pickup_PickupLayer.PickupLayer, "implmentsTickableInterface") && __traits(getOverloads, org_allbinary_game_layer_pickup_PickupLayer.PickupLayer, "implmentsTickableInterface").length > 0) alias implmentsTickableInterface = org_allbinary_game_layer_pickup_PickupLayer.PickupLayer.implmentsTickableInterface;
    

    this(RemoteInfo remoteInfo)
    {
        super(FallingPickupLayer.NAME, remoteInfo, 0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance().getInstance(0), new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), ViewPosition.getInstanceD());
    }
    

    override void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        this.setPosition(this.x, this.y + 1, this.z);
    }
    

    override bool implmentsTickableInterface()
    {
        return true;
    }
}

