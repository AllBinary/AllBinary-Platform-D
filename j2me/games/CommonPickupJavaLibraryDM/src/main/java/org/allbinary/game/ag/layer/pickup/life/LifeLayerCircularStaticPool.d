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
module org_allbinary_game_ag_layer_pickup_life_LifeLayerCircularStaticPool;

import jall;
static import org_allbinary_game_ag_life_Life;
static import org_allbinary_game_ag_life_LifeInterfaceCompositeInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerCircularPool;
static import org_allbinary_layer_AllBinaryLayerFactoryInterface;
static import org_allbinary_game_ag_layer_pickup_life_LifeLayer;

class LifeLayerCircularStaticPool : org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool
{
    alias Life = org_allbinary_game_ag_life_Life.Life;
    alias LifeInterfaceCompositeInterface = org_allbinary_game_ag_life_LifeInterfaceCompositeInterface.LifeInterfaceCompositeInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerCircularPool = org_allbinary_layer_AllBinaryLayerCircularPool.AllBinaryLayerCircularPool;
    alias AllBinaryLayerFactoryInterface = org_allbinary_layer_AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface;
    alias LifeLayer = org_allbinary_game_ag_layer_pickup_life_LifeLayer.LifeLayer;
    

    this(AllBinaryLayerFactoryInterface allbinaryLayerFactoryInterface, int total)
    {
        super.initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface, total);
    }
    

    void visit(AllBinaryLayer sourceLayerInterface)
    {
        LifeLayer lifeLayer = jcast!(LifeLayer)(this.getNextInstance());
        LifeInterfaceCompositeInterface lifeInterfaceCompositeInterface = jcast!(LifeInterfaceCompositeInterface)(sourceLayerInterface);
        Life lifeInterface = lifeInterfaceCompositeInterface.getLifeInterface();
        lifeLayer.visit(lifeInterface);
    }
}

