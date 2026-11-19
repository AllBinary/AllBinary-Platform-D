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
module org_allbinary_game_layer_drop_DropLayerInterface;

import jall;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterface;
static import org_allbinary_layer_LayerInterface;

interface DropLayerInterface : JObject, org_allbinary_layer_LayerInterface.LayerInterface
{
    alias PickedUpLayerInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterface.PickedUpLayerInterface;
    alias LayerInterface = org_allbinary_layer_LayerInterface.LayerInterface;
    PickedUpLayerInterface getDroppedLayer();
}

