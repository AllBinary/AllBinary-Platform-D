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
module org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory;
static import org_allbinary_game_layer_pickup_IconLayer;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryPool;
static import org_allbinary_game_layer_pickup_PickedUpLayerType;

class CountedPickedUpLayerInterfaceFactory : org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory.PickedUpLayerInterfaceFactory, org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryInterface.CountedPickedUpLayerInterfaceFactoryInterface
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias PickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactory.PickedUpLayerInterfaceFactory;
    alias CountedPickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryInterface.CountedPickedUpLayerInterfaceFactoryInterface;
    alias PickedUpLayerTypeFactory = org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory.PickedUpLayerTypeFactory;
    alias IconLayer = org_allbinary_game_layer_pickup_IconLayer.IconLayer;
    alias CountedPickedUpLayerInterfaceFactoryPool = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactoryPool.CountedPickedUpLayerInterfaceFactoryPool;
    alias PickedUpLayerType = org_allbinary_game_layer_pickup_PickedUpLayerType.PickedUpLayerType;
    private int id;
    private static __gshared CountedPickedUpLayerInterfaceFactory jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY;
    static ref CountedPickedUpLayerInterfaceFactory NULL_COUNTED_PICKUP_LAYER_FACTORY() { jclinit(); return jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY = new CountedPickedUpLayerInterfaceFactory(PickedUpLayerTypeFactory.getInstance().NONE, IconLayer.NULL_ICON_LAYER, NullAnimationFactory.getFactoryInstance().getInstance(0));
}
    

    this(PickedUpLayerType pickeUpLayerType, IconLayer iconLayer, Animation animationInterface)
    {
        super(pickeUpLayerType, iconLayer, animationInterface);
        BasicArrayList list = CountedPickedUpLayerInterfaceFactoryPool.getInstance().getList();
        this.id = list.size();
        list.add(this);
    }
    

    AllBinaryLayer getNextInstance(ABHashtable hashtable, int x, int y, int z)
    {
        throw jthrowable(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED));
    }
    

    int getTotal()
    {
        return -1;
    }
    

    int getId()
    {
        return this.id;
    }
}

