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
module org_allbinary_game_layer_pickup_PickupBehaviorInterface;

import jall;
static import org_allbinary_game_layer_pickup_PickupProcessorInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterface;

interface PickupBehaviorInterface : JObject
{
    alias PickupProcessorInterface = org_allbinary_game_layer_pickup_PickupProcessorInterface.PickupProcessorInterface;
    alias PickedUpLayerInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterface.PickedUpLayerInterface;
    void doPickup(PickupProcessorInterface pickupProcessorInterface);
    void doPickupLayer(PickedUpLayerInterface pickupLayerInterface);
}

