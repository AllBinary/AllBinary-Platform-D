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
module org_allbinary_game_layer_pickup_PickedUpLayerInterface;

import jall;
static import org_allbinary_layer_LayerInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;

interface PickedUpLayerInterface : JObject, org_allbinary_layer_LayerInterface.LayerInterface
{
    alias LayerInterface = org_allbinary_layer_LayerInterface.LayerInterface;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    PickedUpLayerInterfaceFactoryInterface getPickedUpLayerInterfaceFactoryInterface();
    void setPickedUp();
}

