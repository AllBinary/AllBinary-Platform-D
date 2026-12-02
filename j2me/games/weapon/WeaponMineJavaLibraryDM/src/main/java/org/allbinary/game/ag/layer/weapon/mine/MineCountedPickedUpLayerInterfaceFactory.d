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
module org_allbinary_game_ag_layer_weapon_mine_MineCountedPickedUpLayerInterfaceFactory;

import jall;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_combat_weapon_WeaponProperties;
static import org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory;
static import org_allbinary_game_layer_pickup_IconLayerFactory;
static import org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface;
static import org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory;
static import org_allbinary_game_layer_weapon_WeaponLayerCircularPool;
static import org_allbinary_game_score_ScoreableInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_ag_layer_weapon_mine_MineLayerCircularStaticPool;
static import org_allbinary_game_ag_layer_weapon_mine_MineWeaponResources;

class MineCountedPickedUpLayerInterfaceFactory : org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory
{
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias WeaponProperties = org_allbinary_game_combat_weapon_WeaponProperties.WeaponProperties;
    alias CountedPickedUpLayerInterfaceFactory = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory;
    alias IconLayerFactory = org_allbinary_game_layer_pickup_IconLayerFactory.IconLayerFactory;
    alias PickedUpLayerInterfaceFactoryInterface = org_allbinary_game_layer_pickup_PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface;
    alias PickedUpLayerTypeFactory = org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory.PickedUpLayerTypeFactory;
    alias WeaponLayerCircularPool = org_allbinary_game_layer_weapon_WeaponLayerCircularPool.WeaponLayerCircularPool;
    alias ScoreableInterface = org_allbinary_game_score_ScoreableInterface.ScoreableInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias MineLayerCircularStaticPool = org_allbinary_game_ag_layer_weapon_mine_MineLayerCircularStaticPool.MineLayerCircularStaticPool;
    alias MineWeaponResources = org_allbinary_game_ag_layer_weapon_mine_MineWeaponResources.MineWeaponResources;
    private WeaponLayerCircularPool weaponLayerCircularStaticPool;
    private WeaponProperties weaponProperties;
    private SmallIntegerSingletonFactory smallIntegerSingletonFactory;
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
private void jfields_MineCountedPickedUpLayerInterfaceFactory()
{
    this.weaponLayerCircularStaticPool = MineLayerCircularStaticPool.getInstance();
    this.weaponProperties = new WeaponProperties(-1L, -1L, 0, 8000, cast(short) (10));
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory, "getTotal") && __traits(getOverloads, org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory, "getTotal").length > 0) alias getTotal = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory.getTotal;
    static if (__traits(hasMember, org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory, "getNextInstance") && __traits(getOverloads, org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory, "getNextInstance").length > 0) alias getNextInstance = org_allbinary_game_layer_pickup_CountedPickedUpLayerInterfaceFactory.CountedPickedUpLayerInterfaceFactory.getNextInstance;
    

    static void init_()
    {
        MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = new MineCountedPickedUpLayerInterfaceFactory();
    }
    

    this()
    {
        super(PickedUpLayerTypeFactory.getInstance().MINE, IconLayerFactory.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(MineWeaponResources.getInstance().DROP_ICON_RESOURCE).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(MineWeaponResources.getInstance().DROP_RESOURCE).getInstance(0));
        this.jfields_MineCountedPickedUpLayerInterfaceFactory();
    }
    

    static PickedUpLayerInterfaceFactoryInterface getInstance()
    {
        return MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface;
    }
    

    override int getTotal()
    {
        return 3;
    }
    

    override AllBinaryLayer getNextInstance(ABHashtable hashtable, int x, int y, int z)
    {
        AllBinaryLayer sourceLayerInterface = jcast!(AllBinaryLayer)(hashtable.get(this.smallIntegerSingletonFactory.getAt(0)));
        Integer angle = jcast!(Integer)(hashtable.get(this.smallIntegerSingletonFactory.getAt(1)));
        ScoreableInterface scoreableInterface = jcast!(ScoreableInterface)(sourceLayerInterface);
        return this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(sourceLayerInterface, x, y, z, cast(int) (angle.intValue()), 0, this.weaponProperties, scoreableInterface);
    }
}

