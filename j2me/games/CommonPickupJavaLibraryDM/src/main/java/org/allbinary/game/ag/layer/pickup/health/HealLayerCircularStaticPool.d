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
module org_allbinary_game_ag_layer_pickup_health_HealLayerCircularStaticPool;

import jall;
static import org_allbinary_game_health_HealthInterface;
static import org_allbinary_game_health_HealthInterfaceCompositeInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerCircularPool;
static import org_allbinary_layer_AllBinaryLayerFactoryInterface;
static import org_allbinary_game_ag_layer_pickup_health_HealLayer;

class HealLayerCircularStaticPool : org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool
{
    alias HealthInterface = org_allbinary_game_health_HealthInterface.HealthInterface;
    alias HealthInterfaceCompositeInterface = org_allbinary_game_health_HealthInterfaceCompositeInterface.HealthInterfaceCompositeInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerCircularPool = org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool;
    alias AllBinaryLayerFactoryInterface = org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface;
    alias HealLayer = org_allbinary_game_ag_layer_pickup_health_HealLayer.HealLayer;
    

    this(AllBinaryLayerFactoryInterface allbinaryLayerFactoryInterface, int total)
    {
        super.initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface, total);
    }
    

    void visit(AllBinaryLayer sourceLayerInterface)
    {
        HealLayer healLayer = jcast!(HealLayer)(this.getNextInstance());
        HealthInterfaceCompositeInterface healthInterfaceCompositeInterface = jcast!(HealthInterfaceCompositeInterface)(sourceLayerInterface);
        HealthInterface healthInterface = healthInterfaceCompositeInterface.getHealthInterface();
        healLayer.visit(healthInterface);
    }
}

