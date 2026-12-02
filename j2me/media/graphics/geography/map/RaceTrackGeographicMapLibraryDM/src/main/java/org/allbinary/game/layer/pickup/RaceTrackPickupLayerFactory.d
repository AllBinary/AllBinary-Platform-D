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
module org_allbinary_game_layer_pickup_RaceTrackPickupLayerFactory;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerFactoryInterface;
static import org_allbinary_game_layer_pickup_RaceTrackPickupLayer;

class RaceTrackPickupLayerFactory : JObjectBase, org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerFactoryInterface = org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface;
    alias RaceTrackPickupLayer = org_allbinary_game_layer_pickup_RaceTrackPickupLayer.RaceTrackPickupLayer;
    

    AllBinaryLayer getInstance()
    {
        return new RaceTrackPickupLayer();
    }
}

