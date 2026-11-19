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
module org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_layer_pickup_PickedUpLayerType;

interface PickedUpLayerInterfaceFactoryInterface : JObject
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias PickedUpLayerType = org_allbinary_game_layer_pickup_PickedUpLayerType.PickedUpLayerType;
    PickedUpLayerType getPickedUpLayerType();
    AllBinaryLayer getIconLayer();
    Animation getAnimationInterface();
}

