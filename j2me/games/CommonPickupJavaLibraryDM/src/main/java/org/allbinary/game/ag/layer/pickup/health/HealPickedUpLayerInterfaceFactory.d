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
module org_allbinary_game_ag_layer_pickup_health_HealPickedUpLayerInterfaceFactory;

import jall;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;
static import org_allbinary_game_layer_pickup_IconLayerFactory;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory;
static import org_allbinary_game_layer_pickup_PickupProcessorInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_ag_layer_pickup_health_HealLayerCircularStaticPool;
static import org_allbinary_game_ag_layer_pickup_health_HealLayerFactory;
static import org_allbinary_game_ag_layer_pickup_health_HealthResources;

class HealPickedUpLayerInterfaceFactory : org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory.PickedUpLayerInterfaceFactory, org_allbinary_game_layer_pickup_PickupProcessorInterface.PickupProcessorInterface
{
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias CountedPickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory;
    alias IconLayerFactory = org_allbinary_game_layer_pickup_IconLayerFactory.IconLayerFactory;
    alias PickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory.PickedUpLayerInterfaceFactory;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    alias PickedUpLayerTypeFactory = org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory.PickedUpLayerTypeFactory;
    alias PickupProcessorInterface = org_allbinary_game_layer_pickup_PickupProcessorInterface.PickupProcessorInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias HealLayerCircularStaticPool = org_allbinary_game_ag_layer_pickup_health_HealLayerCircularStaticPool.HealLayerCircularStaticPool;
    alias HealLayerFactory = org_allbinary_game_ag_layer_pickup_health_HealLayerFactory.HealLayerFactory;
    alias HealthResources = org_allbinary_game_ag_layer_pickup_health_HealthResources.HealthResources;
    private HealLayerCircularStaticPool pool;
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
private void jfields_HealPickedUpLayerInterfaceFactory()
{
    this.pool = new HealLayerCircularStaticPool(new HealLayerFactory(), 1);
}
    

    static void init_()
    {
        HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = new HealPickedUpLayerInterfaceFactory();
    }
    

    this()
    {
        super(PickedUpLayerTypeFactory.getInstance().HEAL, IconLayerFactory.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(HealthResources.getInstance().RESOURCE).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(HealthResources.getInstance().RESOURCE).getInstance(0));
        this.jfields_HealPickedUpLayerInterfaceFactory();
    }
    

    int getTotal()
    {
        return 1;
    }
    

    static PickedUpLayerInterfaceFactoryInterface getInstance()
    {
        return HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface;
    }
    

    void process(AllBinaryLayer sourceLayerInterface)
    {
        this.pool.visit(sourceLayerInterface);
    }
}

