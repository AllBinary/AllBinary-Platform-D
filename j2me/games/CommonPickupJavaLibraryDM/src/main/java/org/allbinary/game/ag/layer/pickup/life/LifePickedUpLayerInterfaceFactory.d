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
module org_allbinary_game_ag_layer_pickup_life_LifePickedUpLayerInterfaceFactory;

import jall;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;
static import org_allbinary_game_layer_pickup_IconLayerFactory;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory;
static import org_allbinary_game_layer_pickup_PickupProcessorInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_ag_layer_pickup_life_LifeLayerCircularStaticPool;
static import org_allbinary_game_ag_layer_pickup_life_LifeLayerFactory;
static import org_allbinary_game_ag_layer_pickup_life_LifeResources;

class LifePickedUpLayerInterfaceFactory : org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory.PickedUpLayerInterfaceFactory, org_allbinary_game_layer_pickup_PickupProcessorInterface.PickupProcessorInterface
{
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias CountedPickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory;
    alias IconLayerFactory = org_allbinary_game_layer_pickup_IconLayerFactory.IconLayerFactory;
    alias PickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory.PickedUpLayerInterfaceFactory;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    alias PickedUpLayerTypeFactory = org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory.PickedUpLayerTypeFactory;
    alias PickupProcessorInterface = org_allbinary_game_layer_pickup_PickupProcessorInterface.PickupProcessorInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LifeLayerCircularStaticPool = org_allbinary_game_ag_layer_pickup_life_LifeLayerCircularStaticPool.LifeLayerCircularStaticPool;
    alias LifeLayerFactory = org_allbinary_game_ag_layer_pickup_life_LifeLayerFactory.LifeLayerFactory;
    alias LifeResources = org_allbinary_game_ag_layer_pickup_life_LifeResources.LifeResources;
    private LifeLayerCircularStaticPool pool;
    private static __gshared PickedUpLayerInterfaceFactoryInterface jcell_pickedUpLayerInterfaceFactoryInterface;
    private static ref PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface() { jclinit(); return jcell_pickedUpLayerInterfaceFactoryInterface; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_pickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LifePickedUpLayerInterfaceFactory()
{
    this.pool = new LifeLayerCircularStaticPool(new LifeLayerFactory(), 1);
}
    

    static void init_()
    {
        LifePickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = new LifePickedUpLayerInterfaceFactory();
    }
    

    this()
    {
        super(PickedUpLayerTypeFactory.getInstance().LIFE, IconLayerFactory.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(LifeResources.getInstance().RESOURCE).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(LifeResources.getInstance().RESOURCE).getInstance(0));
        this.jfields_LifePickedUpLayerInterfaceFactory();
    }
    

    int getTotal()
    {
        return 1;
    }
    

    static PickedUpLayerInterfaceFactoryInterface getInstance()
    {
        return LifePickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface;
    }
    

    void process(AllBinaryLayer sourceLayerInterface)
    {
        this.pool.visit(sourceLayerInterface);
    }
}

