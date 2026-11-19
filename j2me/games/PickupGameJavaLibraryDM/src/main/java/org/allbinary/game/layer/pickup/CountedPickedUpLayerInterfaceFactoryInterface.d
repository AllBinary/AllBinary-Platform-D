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
module org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryInterface;

import jall;
static import org_allbinary_layer_LayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;

interface CountedPickedUpLayerInterfaceFactoryInterface : JObject, org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface, org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface
{
    alias LayerInterfaceFactoryInterface = org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    int getId();
    int getTotal();
}

